/*
 * Call Recording patch for Instafel forks.
 *
 * Instagram bundles WebRTC with its original, un-obfuscated class names. Its audio threads are
 * the two places every call passes through: WebRtcAudioTrack$AudioTrackThread hands the other
 * person's voice to the speaker, WebRtcAudioRecord$AudioRecordThread reads your microphone.
 * This patch adds one call to instafel.app.call.CallRecorder at each of those spots. The
 * recorder itself lives in the Instafel app module and only records while its switch is on.
 */

package instafel.patcher.core.patches

import instafel.patcher.core.utils.Log
import instafel.patcher.core.utils.patch.InstafelPatch
import instafel.patcher.core.utils.patch.InstafelTask
import instafel.patcher.core.utils.patch.PInfos
import java.io.File

@PInfos.PatchInfo(
    name = "Call Recording",
    shortname = "call_recording",
    desc = "Adds a call recording switch to the Instafel menu that records both sides of calls",
    isSingle = true
)
class CallRecordingTap : InstafelPatch() {

    private val playoutHook =
        "invoke-static {%s, %s, %s}, Linstafel/app/call/CallRecorder;->onPlayout(Landroid/media/AudioTrack;Ljava/nio/ByteBuffer;I)V"
    private val micHook =
        "invoke-static {%s, %s, %s}, Linstafel/app/call/CallRecorder;->onMic(Landroid/media/AudioRecord;Ljava/nio/ByteBuffer;I)V"

    private val playoutCall = Regex(
        """^\s*invoke-virtual\s+\{([vp]\d+),\s*([vp]\d+),\s*([vp]\d+),\s*([vp]\d+)\},\s*Landroid/media/AudioTrack;->write\(Ljava/nio/ByteBuffer;II\)I\s*$"""
    )
    private val micCall = Regex(
        """^\s*invoke-virtual\s+\{(v\d+),\s*(v\d+),\s*(v\d+)\},\s*Landroid/media/AudioRecord;->read\(Ljava/nio/ByteBuffer;I\)I\s*$"""
    )
    private val moveResult = Regex("""^\s*move-result\s+(v\d+)\s*$""")

    private fun low(reg: String) = (reg.drop(1).toIntOrNull() ?: 99) <= (if (reg.startsWith("p")) 8 else 15)

    override fun initializeTasks() = mutableListOf(

        @PInfos.TaskInfo("Hook the speaker (other person) audio thread")
        object : InstafelTask() {
            override fun execute() {
                var hooked = 0
                // Instagram calls play the other person through its own "audio enhancement" player
                // (playbackPlay) as well as through WebRTC's AudioTrack thread; hook both.
                val playoutFiles = smaliUtils.getSmaliFilesByName("WebRtcAudioTrack\$AudioTrackThread") +
                    smaliUtils.getSmaliFilesByName("AndroidAudioEnhancementHybrid")
                for (file in playoutFiles) {
                    val content = smaliUtils.getSmaliFileContent(file.absolutePath).toMutableList()
                    if (content.any { it.contains("CallRecorder;->onPlayout") }) { hooked++; continue }
                    var changed = false
                    var i = 0
                    while (i < content.size) {
                        val m = playoutCall.matchEntire(content[i])
                        if (m != null) {
                            val (track, buffer, size) = m.destructured.let { Triple(it.component1(), it.component2(), it.component3()) }
                            if (low(track) && low(buffer) && low(size)) {
                                content.add(i, "    " + playoutHook.format(track, buffer, size) + "\n")
                                changed = true
                                i++
                            }
                        }
                        i++
                    }
                    if (changed) {
                        smaliUtils.writeContentIntoFile(file.absolutePath, content)
                        hooked++
                        Log.info("Playout hook added in ${file.name}")
                    }
                }
                finish(hooked, "speaker")
            }
        },

        @PInfos.TaskInfo("Hook the microphone audio thread")
        object : InstafelTask() {
            override fun execute() {
                var hooked = 0
                for (file in smaliUtils.getSmaliFilesByName("WebRtcAudioRecord\$AudioRecordThread")) {
                    val content = smaliUtils.getSmaliFileContent(file.absolutePath).toMutableList()
                    if (content.any { it.contains("CallRecorder;->onMic") }) { hooked++; continue }
                    var changed = false
                    var i = 0
                    while (i < content.size) {
                        val m = micCall.matchEntire(content[i])
                        if (m != null) {
                            val record = m.groupValues[1]
                            val buffer = m.groupValues[2]
                            // the byte count comes from the move-result that follows the read
                            val next = (i + 1 until minOf(i + 4, content.size)).firstOrNull { content[it].isNotBlank() }
                            val result = next?.let { moveResult.matchEntire(content[it])?.groupValues?.get(1) }
                            if (next != null && result != null && result != record && result != buffer &&
                                low(record) && low(buffer) && low(result)
                            ) {
                                content.add(next + 1, "\n    " + micHook.format(record, buffer, result))
                                changed = true
                                i = next + 1
                            }
                        }
                        i++
                    }
                    if (changed) {
                        smaliUtils.writeContentIntoFile(file.absolutePath, content)
                        hooked++
                        Log.info("Microphone hook added in ${file.name}")
                    }
                }
                finish(hooked, "microphone")
            }
        }
    )

    private fun InstafelTask.finish(hooked: Int, what: String) {
        // Not fatal: the rest of the patches still apply, and the log shows what was missing.
        if (hooked == 0) {
            Log.warning("No $what audio thread hook could be added, call recording will not work.")
            success("Skipped ($what thread not found).")
        } else {
            success("Hooked $hooked $what class(es).")
        }
    }
}
