/*
 * Employee Mode patch for Instafel forks.
 *
 * Instagram keeps a local "is employee" flag that unlocks its internal menus and tools. Wherever
 * the app reads that flag with a default of false, the default now comes from a switch in the
 * Instafel menu (on unless switched off). Servers still decide what an account may do.
 */

package instafel.patcher.core.patches

import instafel.patcher.core.utils.Log
import instafel.patcher.core.utils.patch.InstafelPatch
import instafel.patcher.core.utils.patch.InstafelTask
import instafel.patcher.core.utils.patch.PInfos

@PInfos.PatchInfo(
    name = "Employee Mode",
    shortname = "employee_mode",
    desc = "Makes Instagram's local employee flag follow a switch in the Instafel menu",
    isSingle = true
)
class EmployeeMode : InstafelPatch() {

    private val keyLine = Regex("""^\s*const-string(?:/jumbo)?\s+[vp]\d+,\s*"(?:is_employee|IS_EMPLOYEE|IsEmployee)"\s*$""")
    private val zeroConst = Regex("""^\s*const/4\s+([vp]\d+),\s*0x0\s*$""")

    override fun initializeTasks() = mutableListOf<InstafelTask>(

        @PInfos.TaskInfo("Make the employee flag default follow the Instafel switch")
        object : InstafelTask() {
            override fun execute() {
                var changedSites = 0
                for (file in smaliUtils.getSmaliFilesByName("/")) {
                    val path = file.absolutePath
                    if (!path.endsWith(".smali") || path.contains("/instafel/")) continue
                    val raw = file.readText()
                    if (!raw.contains("is_employee") && !raw.contains("IS_EMPLOYEE") && !raw.contains("IsEmployee")) continue
                    if (raw.contains("Features;->employee")) continue
                    val content = raw.lines().toMutableList()
                    var changed = false
                    for (i in content.indices) {
                        if (!keyLine.matches(content[i])) continue
                        // the default value is the next "const/4 vX, 0x0" before the getBoolean / constructor call
                        var j = i + 1
                        while (j < minOf(i + 5, content.size)) {
                            val m = zeroConst.matchEntire(content[j])
                            if (m != null) {
                                val reg = m.groupValues[1]
                                val after = (j + 1 until minOf(j + 4, content.size)).any {
                                    content[it].contains("getBoolean") || content[it].contains("invoke-direct")
                                }
                                if (after) {
                                    content[j] = "    invoke-static {}, Linstafel/app/features/Features;->employee()Z\n\n    move-result $reg"
                                    changed = true
                                    changedSites++
                                }
                                break
                            }
                            if (content[j].contains("invoke-")) break
                            j++
                        }
                    }
                    if (changed) {
                        smaliUtils.writeContentIntoFile(path, content)
                        Log.info("Employee flag default switched in ${file.name}")
                    }
                }
                if (changedSites == 0) { failure("No employee flag reads found."); return }
                success("Changed $changedSites employee flag default(s).")
            }
        }
    )
}
