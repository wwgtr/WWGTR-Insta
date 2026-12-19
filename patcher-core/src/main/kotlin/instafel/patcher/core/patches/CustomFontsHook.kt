/*
 * Custom Fonts patch for Instafel forks.
 *
 * Instagram asks one font repository (and a few hundred Typeface.create calls) for every typeface
 * it draws text with, including text drawn straight onto a canvas. This patch passes each typeface
 * that comes out of those places through venista.app.font.FontManager.map(), which returns the
 * user's font in the same weight and slant, or the original typeface when none is chosen.
 */

package instafel.patcher.core.patches

import instafel.patcher.core.utils.Log
import instafel.patcher.core.utils.SearchUtils
import instafel.patcher.core.utils.modals.FileSearchResult
import instafel.patcher.core.utils.patch.InstafelPatch
import instafel.patcher.core.utils.patch.InstafelTask
import instafel.patcher.core.utils.patch.PInfos
import kotlinx.coroutines.runBlocking

@PInfos.PatchInfo(
    name = "Custom Fonts",
    shortname = "custom_fonts",
    desc = "Lets the app font and emoji be replaced from the Instafel menu, including canvas-drawn text",
    isSingle = true
)
class CustomFontsHook : InstafelPatch() {

    private val mapCall =
        "invoke-static/range {%s .. %s}, Lvenista/app/font/FontManager;->map(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;"
    private val createCall = Regex(
        """^\s*invoke-static(?:/range)?\s+\{[^}]*\},\s*Landroid/graphics/Typeface;->(?:create|defaultFromStyle)\([^)]*\)Landroid/graphics/Typeface;\s*$"""
    )
    private val setCall = Regex(
        """^\s*invoke-(?:virtual|direct|interface)\s+\{([^}]*)\},\s*L[^;]+;->setTypeface\(Landroid/graphics/Typeface;(?:I)?\)\S+\s*$"""
    )
    private val moveResult = Regex("""^\s*move-result-object\s+([vp]\d+)\s*$""")

    override fun initializeTasks() = mutableListOf(

        @PInfos.TaskInfo("Route Instagram's font repository through FontManager")
        object : InstafelTask() {
            override fun execute() {
                // The font repository keeps a stable, un-obfuscated class name across Instagram
                // versions, so find it directly by path first (robust); fall back to the old string
                // search only if that ever stops matching.
                val byName = smaliUtils
                    .getSmaliFilesByName("com/instagram/common/util/typeface/TypefaceRepository.smali")
                    .filter { it.absolutePath.endsWith("com/instagram/common/util/typeface/TypefaceRepository.smali") }
                val file = if (byName.size == 1) {
                    byName.first()
                } else {
                    val result = runBlocking {
                        SearchUtils.getFileContainsAllCords(
                            smaliUtils,
                            listOf(
                                listOf("TypefaceRepository"),
                                listOf("Failed to load font from file: ")
                            )
                        )
                    }
                    when (result) {
                        is FileSearchResult.Success -> result.file
                        is FileSearchResult.NotFound ->
                            if (result.matchedFiles.size == 1) result.matchedFiles.first()
                            else { failure("Font repository not found or ambiguous (byName=${byName.size}, search=${result.matchedFiles.size})."); return }
                    }
                }
                val content = smaliUtils.getSmaliFileContent(file.absolutePath).toMutableList()
                // The lookup is the public final method that takes the font descriptor and returns a Typeface.
                val header = Regex("""^\.method\s+public\s+final\s+\w+\(L[^;]+;\)Landroid/graphics/Typeface;\s*$""")
                var patchedReturns = 0
                var i = 0
                var inLookup = false
                var lookups = 0
                while (i < content.size) {
                    val t = content[i].trim()
                    if (header.matches(t)) { inLookup = true; lookups++ }
                    else if (t == ".end method") inLookup = false
                    if (inLookup && t.startsWith("return-object ")) {
                        if (i > 0 && content[i - 1].contains("FontManager;->map")) { i++; continue }
                        val reg = t.removePrefix("return-object ").trim()
                        content.add(i, "    " + mapCall.format(reg, reg) + "\n\n    move-result-object $reg\n")
                        i += 1
                        patchedReturns++
                    }
                    i++
                }
                if (patchedReturns == 0) { failure("No typeface lookup returns found in ${file.name}."); return }
                smaliUtils.writeContentIntoFile(file.absolutePath, content)
                Log.info("Font repository ${file.name}: $lookups lookup(s), $patchedReturns return(s)")
                success("Font repository now returns the chosen font.")
            }
        },

        @PInfos.TaskInfo("Route every Typeface.create through FontManager")
        object : InstafelTask() {
            override fun execute() {
                var sites = 0
                var files = 0
                for (file in smaliUtils.getSmaliFilesByName("/")) {
                    val path = file.absolutePath
                    if (!path.endsWith(".smali") || path.contains("/venista/")) continue
                    val raw = file.readText()
                    if (!raw.contains("Landroid/graphics/Typeface;->create(") &&
                        !raw.contains("Landroid/graphics/Typeface;->defaultFromStyle(")) continue
                    val src = raw.lines().toMutableList()
                    val out = ArrayList<String>(src.size + 16)
                    var changed = false
                    var i = 0
                    while (i < src.size) {
                        val line = src[i]
                        if (line.trim().startsWith(".method")) {
                            var j = i
                            while (j < src.size && !src[j].trim().startsWith(".end method")) j++
                            val end = minOf(j, src.size - 1)
                            val method = ArrayList(src.subList(i, end + 1))
                            // A method that also handles Drawables reuses the same registers for
                            // Typeface and Drawable; mapping a Typeface there makes the verifier see
                            // "Typeface but expected Drawable" and rejects the class. Skip those.
                            if (method.joinToString("\n").contains("Landroid/graphics/drawable/")) {
                                out.addAll(method)
                            } else {
                                val n = routeCreatesInMethod(method)
                                if (n > 0) { changed = true; sites += n }
                                out.addAll(method)
                            }
                            i = end + 1
                        } else {
                            out.add(line); i++
                        }
                    }
                    if (changed) {
                        smaliUtils.writeContentIntoFile(path, out)
                        files++
                    }
                }
                if (sites == 0) { failure("No Typeface.create call sites were found."); return }
                success("Routed $sites typeface site(s) in $files file(s).")
            }
        },

        @PInfos.TaskInfo("Leave EmojiCompat off while the user's emoji font is installed")
        object : InstafelTask() {
            override fun execute() {
                val file = smaliUtils.getSmaliFilesByName("androidx/emoji2/text/EmojiCompatInitializer.smali").firstOrNull()
                    ?: run { success("EmojiCompat not in this build, nothing to do."); return }
                val content = smaliUtils.getSmaliFileContent(file.absolutePath).toMutableList()
                var n = 0
                var i = 0
                while (i < content.size) {
                    val t = content[i].trim()
                    if (t.startsWith(".method") && !t.contains(" static ") && Regex(""" \w+\(Landroid/content/Context;\)L[^;]+;$""").containsMatchIn(t)) {
                        val localsAt = (i + 1 until minOf(i + 6, content.size)).firstOrNull { content[it].trim().startsWith(".locals") }
                        if (localsAt != null) {
                            val locals = content[localsAt].trim().split(" ").last().toIntOrNull() ?: 0
                            if (locals < 1) content[localsAt] = "    .locals 1"
                            content.add(localsAt + 1, """
    invoke-static {}, Lvenista/app/font/FontManager;->emojiReplaced()Z

    move-result v0

    if-eqz v0, :ifl_emoji_keep_$n

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v0

    :ifl_emoji_keep_$n
""")
                            n++
                            i = localsAt + 2
                            continue
                        }
                    }
                    i++
                }
                if (n > 0) smaliUtils.writeContentIntoFile(file.absolutePath, content)

                // Instagram can still set EmojiCompat up on its own, so its process() calls (which
                // swap every emoji in Compose text, like the comment emoji bar, for the phone's
                // emoji) hand the text back untouched while the user's emoji font is installed.
                val initText = file.readText()
                val compat = Regex("""sput-object\s+[vp]\d+,\s+(L[^;]+;)->\w+:\1""").find(initText)?.groupValues?.get(1)
                var guarded = 0
                if (compat != null) {
                    val cf = smaliUtils.getSmaliFilesByName(compat.removePrefix("L").removeSuffix(";") + ".smali").firstOrNull()
                    if (cf != null) {
                        val lines = smaliUtils.getSmaliFileContent(cf.absolutePath).toMutableList()
                        var j = 0
                        while (j < lines.size) {
                            val t = lines[j].trim()
                            if (t.startsWith(".method") && !t.contains(" static ") && !t.contains(" abstract ")
                                && Regex("""\(Ljava/lang/CharSequence;I*\)Ljava/lang/CharSequence;$""").containsMatchIn(t)) {
                                val la = (j + 1 until minOf(j + 6, lines.size)).firstOrNull { lines[it].trim().startsWith(".locals") }
                                if (la != null) {
                                    val locals = lines[la].trim().split(" ").last().toIntOrNull() ?: 0
                                    if (locals < 1) lines[la] = "    .locals 1"
                                    lines.add(la + 1, """
    invoke-static {}, Lvenista/app/font/FontManager;->emojiReplaced()Z

    move-result v0

    if-eqz v0, :ifl_emoji_process_$guarded

    return-object p1

    :ifl_emoji_process_$guarded
""")
                                    guarded++
                                    j = la + 2
                                    continue
                                }
                            }
                            j++
                        }
                        if (guarded > 0) smaliUtils.writeContentIntoFile(cf.absolutePath, lines)
                    }
                }
                success("EmojiCompat initializer guarded ($n method(s)), process() guarded in $compat ($guarded method(s))")
            }
        },

        @PInfos.TaskInfo("Route every Paint/TextView setTypeface through FontManager")
        object : InstafelTask() {
            override fun execute() {
                var sites = 0
                var files = 0
                for (file in smaliUtils.getSmaliFilesByName("/")) {
                    val path = file.absolutePath
                    if (!path.endsWith(".smali") || path.contains("/venista/")) continue
                    val raw = file.readText()
                    if (!raw.contains("->setTypeface(Landroid/graphics/Typeface;")) continue
                    val src = raw.lines().toMutableList()
                    val out = ArrayList<String>(src.size + 16)
                    var changed = false
                    var i = 0
                    while (i < src.size) {
                        val line = src[i]
                        if (line.trim().startsWith(".method")) {
                            var j = i
                            while (j < src.size && !src[j].trim().startsWith(".end method")) j++
                            val end = minOf(j, src.size - 1)
                            val method = ArrayList(src.subList(i, end + 1))
                            // same Typeface/Drawable register-collision guard as the create sweep
                            if (method.joinToString("\n").contains("Landroid/graphics/drawable/")) {
                                out.addAll(method)
                            } else {
                                val n = routeSetTypefaceInMethod(method)
                                if (n > 0) { changed = true; sites += n }
                                out.addAll(method)
                            }
                            i = end + 1
                        } else {
                            out.add(line); i++
                        }
                    }
                    if (changed) {
                        smaliUtils.writeContentIntoFile(path, out)
                        files++
                    }
                }
                Log.info("setTypeface: routed $sites site(s) in $files file(s)")
                success("Routed $sites setTypeface site(s).")
            }
        }
    )

    /**
     * Within a single method's lines, insert a FontManager.map() after each Typeface.create result.
     * Operates on the method in isolation so index shifts from insertion stay local. Returns the
     * number of sites routed.
     */
    private fun routeCreatesInMethod(method: MutableList<String>): Int {
        var sites = 0
        var i = 0
        while (i < method.size) {
            if (createCall.matches(method[i])) {
                val next = (i + 1 until minOf(i + 4, method.size)).firstOrNull { method[it].isNotBlank() }
                val reg = next?.let { moveResult.matchEntire(method[it])?.groupValues?.get(1) }
                if (next != null && reg != null) {
                    if (next + 1 < method.size && method[next + 1].contains("FontManager;->map")) { i = next + 1; continue }
                    // R8 reuses one physical register for unrelated reference types within a method.
                    // Overwriting reg with our Typeface result makes the verifier merge that Typeface
                    // into a later use that expects another type (String, Drawable, ...) and reject the
                    // whole class with a VerifyError. Only route when reg is never a foreign object type
                    // elsewhere in this method.
                    if (regGetsForeignObject(method, reg)) { i = next + 1; continue }
                    method.add(next + 1, "\n    " + mapCall.format(reg, reg) + "\n\n    move-result-object $reg")
                    sites++
                    i = next + 1
                }
            }
            i++
        }
        return sites
    }

    /** Within one method, insert FontManager.map() before each setTypeface call's typeface arg. */
    private fun routeSetTypefaceInMethod(method: MutableList<String>): Int {
        var sites = 0
        var i = 0
        while (i < method.size) {
            val m = setCall.matchEntire(method[i])
            if (m != null) {
                if (i > 0 && method[i - 1].contains("FontManager;->map")) { i++; continue }
                val regs = m.groupValues[1].split(",").map { it.trim() }
                if (regs.size >= 2 && !regs[1].contains("..") && regs[1].isNotEmpty()) {
                    val reg = regs[1]
                    // same register-reuse verifier guard as the create sweep
                    if (regGetsForeignObject(method, reg)) { i++; continue }
                    method.add(i, "    " + mapCall.format(reg, reg) + "\n\n    move-result-object $reg\n")
                    sites++
                    i++
                }
            }
            i++
        }
        return sites
    }

    /**
     * True when, anywhere in this method, [reg] is assigned a reference whose type is something other
     * than Typeface (a String from const-string, a field/array/cast of another class, a non-Typeface
     * call result, ...). If so, writing our Typeface into the same register would collide with that
     * other type at a control-flow merge and the dalvik verifier would reject the class. Conservative:
     * on any uncertainty it reports a collision so the site is skipped rather than risk a VerifyError.
     */
    private fun regGetsForeignObject(method: List<String>, reg: String): Boolean {
        val r = Regex.escape(reg)
        val tf = "Landroid/graphics/Typeface;"
        for (idx in method.indices) {
            val t = method[idx].trim()
            if (Regex("""^const-string(?:/jumbo)?\s+$r\s*,""").containsMatchIn(t)) return true
            if (Regex("""^const-class\s+$r\s*,""").containsMatchIn(t)) return true
            if (Regex("""^aget-object\s+$r\s*,""").containsMatchIn(t)) return true
            Regex("""^new-instance\s+$r\s*,\s*(L[^;]+;)""").find(t)?.let {
                if (it.groupValues[1] != tf) return true
            }
            Regex("""^(?:iget-object|sget-object)\s+$r\s*,.*:(\[*L[^;]+;)\s*$""").find(t)?.let {
                if (it.groupValues[1] != tf) return true
            }
            Regex("""^check-cast\s+$r\s*,\s*(\[*L[^;]+;)""").find(t)?.let {
                if (it.groupValues[1] != tf) return true
            }
            // move-result-object reg fed by a call whose return type is not Typeface
            if (Regex("""^move-result-object\s+$r\s*$""").matches(t)) {
                val prev = (idx - 1 downTo maxOf(0, idx - 4))
                    .map { method[it].trim() }.firstOrNull { it.isNotBlank() }
                if (prev != null && prev.startsWith("invoke")) {
                    val ret = Regex("""\)(\[*L[^;]+;)\s*$""").find(prev)?.groupValues?.get(1)
                    if (ret != null && ret != tf) return true
                }
            }
        }
        return false
    }
}
