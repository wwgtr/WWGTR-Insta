/* JNI glue between Venista (venista.app.asr.Native) and tinyasr's C API. Built in CI against the
 * tinyasr checkout and shipped as an asset; see .github/workflows/build_custom_patcher.yml. */
#define _GNU_SOURCE
#include <jni.h>
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "tinyasr.h"

static char g_err[512];

static const char *utf(JNIEnv *e, jstring s) { return s == NULL ? NULL : (*e)->GetStringUTFChars(e, s, NULL); }
static void rel(JNIEnv *e, jstring s, const char *c) { if (c != NULL) (*e)->ReleaseStringUTFChars(e, s, c); }

/* pins the calling thread to the big cores, returns how many there are (0: unknown) */
static int pin_to_big_cores(void) {
    int cap[CPU_SETSIZE], n = 0, max = 0, big = 0;
    for (; n < CPU_SETSIZE; n++) {
        char path[64];
        snprintf(path, sizeof path, "/sys/devices/system/cpu/cpu%d/cpu_capacity", n);
        FILE *f = fopen(path, "r");
        if (f == NULL) break;
        if (fscanf(f, "%d", &cap[n]) != 1) cap[n] = 0;
        fclose(f);
        if (cap[n] > max) max = cap[n];
    }
    cpu_set_t set;
    CPU_ZERO(&set);
    for (int i = 0; i < n; i++) if (max > 0 && cap[i] * 10 >= max * 9) { CPU_SET(i, &set); big++; }
    if (big > 0) sched_setaffinity(0, sizeof set, &set);
    return big;
}

static jbyteArray bytes(JNIEnv *e, const char *s) {
    if (s == NULL) return NULL;
    jsize n = (jsize) strlen(s);
    jbyteArray a = (*e)->NewByteArray(e, n);
    if (a != NULL) (*e)->SetByteArrayRegion(e, a, 0, n, (const jbyte *) s);
    return a;
}

JNIEXPORT jstring JNICALL Java_venista_app_asr_Native_error(JNIEnv *e, jclass c) {
    return (*e)->NewStringUTF(e, g_err);
}

JNIEXPORT jlong JNICALL Java_venista_app_asr_Native_load(JNIEnv *e, jclass c, jstring asr, jstring vad) {
    const char *a = utf(e, asr), *v = utf(e, vad);
    g_err[0] = 0;
    tinyasr_models *m = tinyasr_load_file(a, v, g_err, sizeof g_err);
    rel(e, asr, a);
    rel(e, vad, v);
    return (jlong) (intptr_t) m;
}

/* call on the thread that will run the sessions */
JNIEXPORT void JNICALL Java_venista_app_asr_Native_tune(JNIEnv *e, jclass c, jlong m) {
    int big = pin_to_big_cores();
    tinyasr_set_threads((tinyasr_models *) (intptr_t) m, big > 1 ? (uint32_t) (big > 4 ? 4 : big) : 1);
}

JNIEXPORT jstring JNICALL Java_venista_app_asr_Native_lang(JNIEnv *e, jclass c, jlong m, jint i) {
    const char *l = tinyasr_lang((tinyasr_models *) (intptr_t) m, (uint32_t) i);
    return l == NULL ? NULL : (*e)->NewStringUTF(e, l);
}

JNIEXPORT void JNICALL Java_venista_app_asr_Native_free(JNIEnv *e, jclass c, jlong m) {
    tinyasr_free((tinyasr_models *) (intptr_t) m);
}

JNIEXPORT jlong JNICALL Java_venista_app_asr_Native_sessionNew(JNIEnv *e, jclass c, jlong m, jstring lang, jint beam) {
    const char *l = utf(e, lang);
    g_err[0] = 0;
    tinyasr_session *s = tinyasr_session_new((tinyasr_models *) (intptr_t) m, l, NULL, (uint32_t) (beam < 0 ? 0 : beam), 0, g_err, sizeof g_err);
    rel(e, lang, l);
    return (jlong) (intptr_t) s;
}

JNIEXPORT jbyteArray JNICALL Java_venista_app_asr_Native_push(JNIEnv *e, jclass c, jlong s, jfloatArray pcm, jint n) {
    jfloat *p = (*e)->GetFloatArrayElements(e, pcm, NULL);
    if (p == NULL) return NULL;
    const char *out = tinyasr_session_push((tinyasr_session *) (intptr_t) s, p, (size_t) n);
    jbyteArray r = bytes(e, out);
    (*e)->ReleaseFloatArrayElements(e, pcm, p, JNI_ABORT);
    return r;
}

JNIEXPORT jbyteArray JNICALL Java_venista_app_asr_Native_finish(JNIEnv *e, jclass c, jlong s) {
    return bytes(e, tinyasr_session_finish((tinyasr_session *) (intptr_t) s));
}

JNIEXPORT void JNICALL Java_venista_app_asr_Native_sessionFree(JNIEnv *e, jclass c, jlong s) {
    tinyasr_session_free((tinyasr_session *) (intptr_t) s);
}
