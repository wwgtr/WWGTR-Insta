/*
 * (c) 2026 Muhammed Ali Bulut, All rights reserved.
 *
 * See LICENSE file in repository root for copy file of license. For copyright
 * notices, technical issues, feedback, or any other related to this code file or
 * project, please contact me via mamii@mamii.dev or other ways.
 */

/* Thanks to piko patches */

package instafel.patcher.core.patches

import instafel.patcher.core.utils.Log
import instafel.patcher.core.utils.patch.InstafelPatch
import instafel.patcher.core.utils.patch.InstafelTask
import instafel.patcher.core.utils.patch.PInfos
import java.io.File
import javax.xml.parsers.DocumentBuilderFactory
import javax.xml.transform.OutputKeys
import javax.xml.transform.TransformerFactory
import javax.xml.transform.dom.DOMSource
import javax.xml.transform.stream.StreamResult

/**
 * Recolours Instagram's dark-theme surfaces to one of several curated palettes. The palette is
 * chosen by the VENISTA_THEME environment variable at build time (default "amoled" = pure black,
 * i.e. the original behaviour). Each palette is a background colour plus a slightly lighter
 * surface colour, so cards and sheets keep a touch of depth instead of going flat.
 *
 * It only rewrites colour values that the AMOLED patch already proved safe to rewrite (the dark
 * primary/secondary/elevated backgrounds and the two Prism base-colour fields); it never touches
 * the accent colour or any image, so there is no risk of an unreadable UI.
 */
@PInfos.PatchInfo(
    name = "Theme",
    shortname = "amoled_theme",
    desc = "Recolours Instagram dark surfaces to a chosen palette (VENISTA_THEME; default AMOLED black).",
    isSingle = true
)
class AmoledThemePatch : InstafelPatch() {

    // name -> (background rrggbb, surface rrggbb). All dark, all my own palettes.
    private val palettes = linkedMapOf(
        "amoled"   to Pair("000000", "000000"), // pure black (default, original behaviour)
        "carbon"   to Pair("0d0d0f", "17171a"), // neutral near-black with soft grey cards
        "midnight" to Pair("0a0e1a", "121829"), // deep navy blue
        "forest"   to Pair("0a140e", "12241a"), // dark pine green
        "plum"     to Pair("130a18", "211130"), // dark violet / plum
        "ocean"    to Pair("06121a", "0e2230"), // dark teal
        "mocha"    to Pair("140d0a", "241812"), // warm dark brown
        "wine"     to Pair("160a0e", "2a121a")  // dark burgundy
    )

    private fun chosen(): Triple<String, String, String> {
        val key = (System.getenv("VENISTA_THEME") ?: "amoled").trim().lowercase()
        val p = palettes[key] ?: palettes["amoled"]!!
        if (palettes[key] == null) Log.info("VENISTA_THEME '$key' unknown; falling back to amoled")
        Log.info("Theme: $key  bg=#${p.first}  surface=#${p.second}")
        return Triple(if (palettes[key] == null) "amoled" else key, p.first, p.second)
    }

    // style items require a resource REFERENCE (aapt rejects a raw hex there), so the palette is
    // defined as real colour resources (venista_bg / venista_surface) and everything points at them.
    private val bgRef = "@color/venista_bg"
    private val surfaceRef = "@color/venista_surface"
    private fun smali(hex: String) = "0xff${hex.lowercase()}L"

    override fun initializeTasks() = mutableListOf(

        @PInfos.TaskInfo("Define theme colour resources")
        object : InstafelTask() {
            override fun execute() {
                val (_, bg, surface) = chosen()
                val file = baseColorsFile()
                if (file == null) {
                    Log.info("res/values/colors.xml not found; cannot define theme colours")
                    return
                }
                val doc = loadXML(file)
                ensureColor(doc, "venista_bg", "#FF${bg.uppercase()}")
                ensureColor(doc, "venista_surface", "#FF${surface.uppercase()}")
                saveXML(doc, file)
                success("Theme colours defined (#$bg / #$surface)")
            }
        },

        @PInfos.TaskInfo("Patch night mode colors")
        object : InstafelTask() {
            override fun execute() {
                val value = surfaceRef
                val files = scanForColors("values-night")

                if (files.isEmpty()) {
                    Log.info("values-night/colors.xml not found")
                    return
                }

                files.forEach { file ->
                    val doc = loadXML(file)
                    val colors = doc.getElementsByTagName("color")

                    setColor(colors, "igds_secondary_background", value)
                    setColor(colors, "igds_elevated_background", value)
                    setColor(colors, "igds_elevated_highlight_background", value)

                    saveXML(doc, file)
                    Log.info("Night patched: ${file.absolutePath}")
                }

                success("Night theme applied")
            }
        },

        @PInfos.TaskInfo("Patch dark root backgrounds")
        object : InstafelTask() {
            override fun execute() {
                val value = bgRef
                val files = scanForStyles()

                if (files.isEmpty()) {
                    Log.info("res/values/styles.xml not found")
                    return
                }

                val targets = listOf(
                    Triple("EffectDarkMode", "backgroundDrawable", value),
                    Triple("EffectDarkMode", "igds_color_primary_background", value),
                    Triple("IgdsPrismSemanticColorsExperimentDark", "igds_color_primary_background", value),
                    Triple("IgdsPrismGrayOverridesDark", "igds_color_primary_background", value),
                    Triple("IgdsPrismGrayOverridesDark", "igds_color_clips_tab_bar_background", value)
                )

                var patched = 0
                files.forEach { file ->
                    val doc = loadXML(file)
                    var fileChanged = false

                    targets.forEach { target ->
                        if (setStyleItem(doc, target.first, target.second, target.third)) {
                            patched++
                            fileChanged = true
                        }
                    }

                    if (fileChanged) {
                        saveXML(doc, file)
                        Log.info("Dark root styles patched: ${file.absolutePath}")
                    }
                }

                if (patched > 0) {
                    success("Patched $patched dark root background entries")
                } else {
                    Log.info("Dark root background entries already patched or not found")
                }
            }
        },

        @PInfos.TaskInfo("Patch Prism Compose colors")
        object : InstafelTask() {
            override fun execute() {
                val (_, bg, _) = chosen()
                val longValue = smali(bg)
                val projectDir = getProjectDir()
                val targets = listOf(
                    "BasePrismColors.smali" to "BLACK",
                    "BasePrismColorsV2.smali" to "GRAY_1600"
                )

                var patched = 0
                targets.forEach { (fileName, fieldName) ->
                    val file = projectDir.walkTopDown()
                        .firstOrNull { it.isFile && it.name == fileName }

                    if (file == null) {
                        Log.info("$fileName not found")
                    } else if (patchPrismField(file, fieldName, longValue)) {
                        patched++
                    } else {
                        Log.info("$fileName $fieldName not changed")
                    }
                }

                if (patched > 0) {
                    success("Prism theme fields patched")
                } else {
                    Log.info("Prism theme fields already patched or not found")
                }
            }
        }
    )

    private fun getProjectDir(): File {
        val field = smaliUtils.javaClass.getDeclaredField("projectDir")
        field.isAccessible = true
        val path = field.get(smaliUtils) as String
        return File(path)
    }

    private fun scanForColors(folder: String): List<File> {
        val result = mutableListOf<File>()
        val baseDir = getProjectDir()

        baseDir.walkTopDown().forEach { file ->
            val path = file.absolutePath.replace("\\", "/")

            if (file.isFile &&
                file.name == "colors.xml" &&
                path.contains("/res/") &&
                path.contains("/$folder")
            ) {
                result.add(file)
            }
        }

        Log.info("Found ${result.size} colors.xml in $folder")
        return result
    }

    // The default res/values/colors.xml (not values-night, values-v21, etc.) so the colours
    // resolve in every configuration.
    private fun baseColorsFile(): File? {
        val baseDir = getProjectDir()
        return baseDir.walkTopDown().firstOrNull { file ->
            val path = file.absolutePath.replace("\\", "/")
            file.isFile && file.name == "colors.xml" && path.contains("/res/values/colors.xml")
        }
    }

    // Add the colour if missing, otherwise update it in place.
    private fun ensureColor(doc: org.w3c.dom.Document, name: String, value: String) {
        val colors = doc.getElementsByTagName("color")
        for (i in 0 until colors.length) {
            val el = colors.item(i) as org.w3c.dom.Element
            if (el.getAttribute("name") == name) {
                el.textContent = value
                Log.info("color $name updated -> $value")
                return
            }
        }
        val resources = doc.getElementsByTagName("resources").item(0)
        val el = doc.createElement("color")
        el.setAttribute("name", name)
        el.textContent = value
        resources.appendChild(el)
        Log.info("color $name created -> $value")
    }

    private fun scanForStyles(): List<File> {
        val result = mutableListOf<File>()
        val baseDir = getProjectDir()

        baseDir.walkTopDown().forEach { file ->
            val path = file.absolutePath.replace("\\", "/")

            if (file.isFile &&
                file.name == "styles.xml" &&
                path.contains("/res/values")
            ) {
                result.add(file)
            }
        }

        Log.info("Found ${result.size} styles.xml files")
        return result
    }

    private fun loadXML(file: File) =
        DocumentBuilderFactory.newInstance()
            .newDocumentBuilder()
            .parse(file)

    private fun saveXML(doc: org.w3c.dom.Document, file: File) {
        val transformer = TransformerFactory.newInstance().newTransformer()
        transformer.setOutputProperty(OutputKeys.INDENT, "yes")
        transformer.transform(DOMSource(doc), StreamResult(file))
    }

    private fun setColor(nodes: org.w3c.dom.NodeList, name: String, value: String) {
        for (i in 0 until nodes.length) {
            val el = nodes.item(i) as org.w3c.dom.Element
            if (el.getAttribute("name") == name) {
                val old = el.textContent.trim()
                el.textContent = value
                Log.info("[$name] $old -> $value")
                return
            }
        }
        Log.info("$name not found")
    }

    private fun setStyleItem(
        doc: org.w3c.dom.Document,
        styleName: String,
        itemName: String,
        value: String
    ): Boolean {
        val styles = doc.getElementsByTagName("style")

        for (i in 0 until styles.length) {
            val style = styles.item(i) as org.w3c.dom.Element
            if (style.getAttribute("name") != styleName) continue

            val items = style.getElementsByTagName("item")
            for (j in 0 until items.length) {
                val item = items.item(j) as org.w3c.dom.Element
                if (item.getAttribute("name") != itemName) continue

                val old = item.textContent.trim()
                if (old == value) {
                    Log.info("[$styleName.$itemName] already $value")
                    return false
                }

                item.textContent = value
                Log.info("[$styleName.$itemName] $old -> $value")
                return true
            }

            Log.info("$styleName.$itemName not found")
            return false
        }

        Log.info("$styleName style not found")
        return false
    }

    private fun patchPrismField(file: File, fieldName: String, longValue: String): Boolean {
        val lines = file.readLines().toMutableList()
        val fieldSuffix = "->$fieldName:J"
        var storeFound = false

        for (i in lines.indices) {
            val line = lines[i].trim()
            if (!line.startsWith("sput-wide") || !line.contains(fieldSuffix)) continue
            storeFound = true

            for (j in i - 1 downTo maxOf(0, i - 20)) {
                val previous = lines[j].trim()

                if (previous.startsWith("const-wide")) {
                    val register = previous.substringAfter(' ').substringBefore(',').trim()
                    if (register.isEmpty()) break

                    val oldValue = previous.substringAfter(',', "").trim()
                    if (oldValue.equals(longValue, ignoreCase = true)) {
                        Log.info("$fieldName is already $longValue")
                        return false
                    }

                    val indent = lines[j].takeWhile { it == ' ' || it == '\t' }
                    lines[j] = "${indent}const-wide $register, $longValue"
                    file.writeText(lines.joinToString("\n", postfix = "\n"))
                    Log.info("Patched $fieldName: $oldValue -> $longValue")
                    return true
                }

                if (previous.startsWith("sput-wide") || previous.startsWith(".method")) {
                    break
                }
            }
        }

        if (!storeFound) {
            Log.info("$fieldName store not found in ${file.name}")
        }
        return false
    }
}
