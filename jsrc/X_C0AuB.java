package X;

import com.instagram.common.session.UserSession;
import com.instagram.model.direct.DirectThreadKey;
import dalvik.annotation.optimization.NeverInline;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

public abstract class C0AuB {
    public static C03630N8r A00(0QYb r1) {
        return (C03630N8r) 03me.A03(r1, 163888);
    }

    public static final void A01(0psy r6, UserSession userSession, String str, int i) {
        01KH.A0Z(str);
        01KH.A0R(r6);
        0FLr A0Q = AnonymousClass0222.A0Q();
        if (i <= 0) {
            boolean A1P = 0020.A1P(i);
            05fo A01 = 05fo.A0U.A01(userSession);
            C0JVI c0jvi = new C0JVI(A0Q);
            c0jvi.A01 = str;
            c0jvi.A02 = A1P;
            A01.A0I(c0jvi);
            A00(userSession).A00(r6, AnonymousClass0222.A0X(str), A1P);
            return;
        }
        05fo A012 = 05fo.A0U.A01(userSession);
        C0JVI c0jvi2 = new C0JVI(A0Q);
        c0jvi2.A01 = str;
        c0jvi2.A02 = true;
        c0jvi2.A00 = Integer.valueOf(i);
        A012.A0I(c0jvi2);
        C03630N8r A00 = A00(userSession);
        04Iw A0X = AnonymousClass0222.A0X(str);
        long j = i;
        06ui A09 = 0020.A09(A00.A00.A9O("direct_thread_mute_button"), 343);
        if (0020.A1U(A09)) {
            A09.A10("mute_duration", Long.valueOf(j));
            A09.A2I(A0X.A00);
            A09.A2U(06Tw.A00(A0X));
            AnonymousClass0233.A16(A09, r6);
            A09.A14();
        }
    }

    public static final void A02(0psy r6, UserSession userSession, String str, int i) {
        01KH.A0R(r6);
        0FLr A0Q = AnonymousClass0222.A0Q();
        if (i <= 0) {
            boolean A1P = 0020.A1P(i);
            05fo A01 = 05fo.A0U.A01(userSession);
            C0JVV c0jvv = new C0JVV(A0Q);
            c0jvv.A01 = str;
            c0jvv.A02 = A1P;
            A01.A0I(c0jvv);
            A00(userSession).A01(r6, AnonymousClass0222.A0X(str), A1P);
            return;
        }
        05fo A012 = 05fo.A0U.A01(userSession);
        C0JVV c0jvv2 = new C0JVV(A0Q);
        c0jvv2.A01 = str;
        c0jvv2.A02 = true;
        c0jvv2.A00 = Integer.valueOf(i);
        A012.A0I(c0jvv2);
        C03630N8r A00 = A00(userSession);
        04Iw A0X = AnonymousClass0222.A0X(str);
        long j = i;
        06ui A09 = 0020.A09(A00.A00.A9O("direct_thread_video_call_mute_button"), 354);
        if (0020.A1U(A09)) {
            A09.A10("mute_duration", Long.valueOf(j));
            A09.A2I(A0X.A00);
            A09.A2U(06Tw.A00(A0X));
            AnonymousClass0233.A16(A09, r6);
            A09.A14();
        }
    }

    public static final void A03(0psy r2, UserSession userSession, String str, boolean z) {
        01KH.A0Z(str);
        01KH.A0R(r2);
        C0JVI c0jvi = new C0JVI(AnonymousClass0222.A0Q());
        c0jvi.A01 = str;
        c0jvi.A02 = z;
        AnonymousClass0233.A1N(userSession, c0jvi);
        A00(userSession).A00(r2, AnonymousClass0222.A0X(str), z);
    }

    public static final void A04(0psy r3, UserSession userSession, String str, boolean z) {
        01KH.A0Y(userSession);
        01KH.A0R(r3);
        05sc r0 = new 05sc(AnonymousClass0222.A0Q());
        r0.A00 = str;
        r0.A01 = z;
        AnonymousClass0233.A1N(userSession, r0);
        06ui A09 = 0020.A09(A00(userSession).A00.A9O("direct_thread_mute_reactions_button"), 345);
        if (0020.A1U(A09)) {
            A09.A0y("to_mute", Boolean.valueOf(z));
            A09.A2I(str);
            AnonymousClass0233.A16(A09, r3);
            A09.A14();
        }
    }

    public static final void A05(0psy r3, UserSession userSession, String str, boolean z) {
        01KH.A0R(r3);
        05fo A01 = 05fo.A0U.A01(userSession);
        C0JVV c0jvv = new C0JVV(AnonymousClass0222.A0Q());
        c0jvv.A01 = str;
        c0jvv.A02 = z;
        A01.A0I(c0jvv);
        A00(userSession).A01(r3, AnonymousClass0222.A0X(str), z);
    }

    public static final void A06(0psy r4, UserSession userSession, String str, boolean z, boolean z2) {
        01aH A9O;
        int i;
        01KH.A0Z(str);
        01KH.A0S(r4);
        C0JVF c0jvf = new C0JVF(AnonymousClass0222.A0Q());
        c0jvf.A00 = str;
        c0jvf.A01 = z;
        AnonymousClass0233.A1N(userSession, c0jvf);
        C03630N8r A00 = A00(userSession);
        04Iw A0X = AnonymousClass0222.A0X(str);
        01aF r1 = A00.A00;
        if (z2) {
            A9O = r1.A9O("direct_thread_mute_mentions_and_replies_button");
            i = 344;
        } else {
            A9O = r1.A9O("direct_thread_mentions_mute_button");
            i = 342;
        }
        06ui A09 = 0020.A09(A9O, i);
        if (0020.A1U(A09)) {
            A09.A0y("to_mute", Boolean.valueOf(z));
            A09.A2I(A0X.A00);
            AnonymousClass0233.A16(A09, r4);
            A09.A14();
        }
    }

    public static final void A07(0psy r2, UserSession userSession, List list, boolean z) {
        01KH.A0Y(userSession);
        01KH.A0R(r2);
        Iterator it = list.iterator();
        while (it.hasNext()) {
            String str = ((DirectThreadKey) it.next()).A00;
            if (str == null) {
                throw 000H.A0U();
            }
            A03(r2, userSession, str, z);
        }
    }

    public static final void A08(0psy r2, UserSession userSession, List list, boolean z) {
        01KH.A0Y(userSession);
        01KH.A0R(r2);
        Iterator it = list.iterator();
        while (it.hasNext()) {
            String str = ((DirectThreadKey) it.next()).A00;
            if (str == null) {
                throw 000H.A0U();
            }
            A05(r2, userSession, str, z);
        }
    }

    public static final void A09(UserSession userSession, 05rE r8, String str, int i, boolean z) {
        Integer num;
        01KH.A0Y(userSession);
        01KH.A0Q(str);
        Integer num2 = null;
        0FLr A04 = 0ICg.A04((C0Q5h) null, (String) null);
        if (z) {
            num = Integer.valueOf(02bY.A09(userSession, r8) ? 604800 : 0020.A04(01xv.A01(userSession), 36595891616024971L));
            num2 = 86400;
        } else {
            num = null;
        }
        AnonymousClass0233.A1N(userSession, new 05zi(userSession, A04, num, num2, str, i, z));
    }

    public static final void A0A(UserSession userSession, 05rX r8, String str, String str2, String str3) {
        000H.A16(userSession, str, str2);
        01KH.A0R(str3);
        05fp r5 = 05fo.A0U;
        05fo A01 = r5.A01(userSession);
        0FLr A04 = 0ICg.A04((C0Q5h) null, (String) null);
        05pY r4 = new 05pY(str, str2, (String) null, A04.A04);
        r4.A01 = r8;
        String A0f = 000H.A0f("mark_thread_seen-", ((07QA) r4).A04);
        synchronized (A01) {
            05fo.A04(A01, (0qro) null, (String) null, A0f);
        }
        C00040Atf c00040Atf = new C00040Atf(A04);
        c00040Atf.A00 = r4;
        c00040Atf.A01 = str3;
        HashSet hashSet = new HashSet(Collections.unmodifiableSet(((0A41) c00040Atf).A0A));
        hashSet.add(000H.A0f("mark_thread_seen-", ((07QA) r4).A04));
        ((0A41) c00040Atf).A0A = hashSet;
        r5.A01(userSession).A0I(c00040Atf);
    }

    public static final void A0B(UserSession userSession, C0PRo c0PRo, String str) {
        01KH.A0Y(userSession);
        0FLr A0Q = AnonymousClass0222.A0Q();
        int i = c0PRo.A00;
        String str2 = c0PRo.A01;
        C0JVH c0jvh = new C0JVH(A0Q);
        c0jvh.A02 = str;
        c0jvh.A00 = i;
        c0jvh.A01 = str2;
        AnonymousClass0233.A1N(userSession, c0jvh);
    }

    @NeverInline
    public static final void A0C(UserSession userSession, 05rL r3, DirectThreadKey directThreadKey) {
        06a2 r0 = new 06a2(AnonymousClass0222.A0Q());
        r0.A01 = directThreadKey;
        r0.A00 = r3;
        AnonymousClass0233.A1N(userSession, r0);
    }

    public static final void A0D(UserSession userSession, 04Iw r7, String str, boolean z) {
        String str2;
        01KH.A0c(userSession, 0);
        0FLr A0Q = AnonymousClass0222.A0Q();
        String str3 = r7.A00;
        01KH.A0c(str3, 1);
        06bt r0 = new 06bt(A0Q);
        r0.A01 = str3;
        r0.A00 = z ? 1 : 0;
        AnonymousClass0233.A1N(userSession, r0);
        02on A00 = 02on.A00(new 02on());
        A00.A02 = true;
        boolean A1K = 000H.A1K(A00, 01xv.A02(userSession, false), 36314631387484303L);
        int source = A00.A00.A00.getSource();
        StringBuilder A0m = 000H.A0m(str);
        A0m.append(" isLockedChatONFromMC: ");
        A0m.append(A1K);
        String A0d = 0020.A0d(" src: ", A0m, source);
        06ui A002 = C04370QOp.A00(userSession);
        boolean A1U = 0020.A1U(A002);
        if (z) {
            if (!A1U) {
                return;
            } else {
                str2 = "toggle_thread_lock_on";
            }
        } else if (!A1U) {
            return;
        } else {
            str2 = "toggle_thread_lock_off";
        }
        AnonymousClass0293.A0a(A002, str2, A0d, str3);
    }

    public static final void A0E(UserSession userSession, DirectThreadKey directThreadKey) {
        06AD r0 = new 06AD(AnonymousClass0222.A0Q());
        r0.A00 = directThreadKey;
        AnonymousClass0233.A1N(userSession, r0);
    }

    public static final void A0F(UserSession userSession, DirectThreadKey directThreadKey, String str) {
        01KH.A0Y(userSession);
        0FLr A01 = 0ICg.A01(userSession, 082p.A00(userSession, directThreadKey), (String) null, (String) null);
        String str2 = directThreadKey.A00;
        if (str2 == null) {
            throw 000H.A0U();
        }
        C0JVW c0jvw = new C0JVW(A01);
        c0jvw.A01 = str2;
        c0jvw.A02 = str;
        c0jvw.A00 = null;
        AnonymousClass0233.A1N(userSession, c0jvw);
    }

    public static final void A0G(UserSession userSession, DirectThreadKey directThreadKey, boolean z) {
        01KH.A0Z(directThreadKey);
        C0JVE c0jve = new C0JVE(AnonymousClass0222.A0Q());
        c0jve.A00 = directThreadKey;
        c0jve.A01 = z;
        AnonymousClass0233.A1N(userSession, c0jve);
    }

    public static final void A0H(UserSession userSession, DirectThreadKey directThreadKey, boolean z) {
        01KH.A0Y(userSession);
        05zd r0 = new 05zd(AnonymousClass0222.A0Q());
        r0.A00 = directThreadKey;
        r0.A01 = z;
        AnonymousClass0233.A1N(userSession, r0);
    }

    public static final void A0I(UserSession userSession, Integer num, String str, int i, int i2) {
        01KH.A0Y(userSession);
        01KH.A0Q(str);
        AnonymousClass0233.A1N(userSession, new 05zi(userSession, AnonymousClass0222.A0Q(), Integer.valueOf(i2), num, str, i, 0020.A1R(i2)));
    }

    public static final void A0J(UserSession userSession, String str, int i, boolean z) {
        0h8y r3;
        07Qa r4;
        0FLr A0Q = AnonymousClass0222.A0Q();
        long A07 = z ? 0L : AnonymousClass0248.A07();
        boolean A1M = 000H.A1M(01xv.A02(userSession, false), 36333507768776365L);
        06AY r8 = new 06AY(A0Q);
        r8.A02 = str;
        r8.A01 = userSession;
        r8.A03 = z;
        r8.A00 = A07;
        r8.A04 = A1M;
        AnonymousClass0233.A1N(userSession, r8);
        if (!r8.A04) {
            005N A00 = 005L.A00(userSession);
            String str2 = r8.A02;
            if (str2 == null) {
                AnonymousClass0222.A13();
                throw 0003.createAndThrow();
            }
            05rN Dib = A00.Dib(str2);
            if (Dib != null) {
                05pK A0P = AnonymousClass0233.A0P(Dib, A00);
                synchronized (A0P) {
                    r4 = A0P.A30;
                }
                r4.A03(new 04Ls(!r8.A03, r8.A00));
                A00.H9T(0007.A0N);
                AnonymousClass0233.A1O(Dib, A00);
            }
        }
        C0M6q c0M6q = (C0M6q) 03me.A03(userSession, 163889);
        04Iw A0X = AnonymousClass0222.A0X(str);
        06ui A09 = 0020.A09(0033.A0N(c0M6q.A00, "direct_thread_pin_button"), 349);
        if (0020.A1U(A09)) {
            int i2 = 0;
            A09.A0y("is_e2ee", false);
            A09.A1y("click");
            A09.A24("long_press");
            A09.A2U(06Tw.A00(A0X));
            A09.A0y("is_pin_thread", Boolean.valueOf(!z));
            0h8y[] values = 0h8y.values();
            int length = values.length;
            while (true) {
                if (i2 >= length) {
                    r3 = null;
                    break;
                }
                r3 = values[i2];
                if (((int) r3.A00) == i) {
                    break;
                } else {
                    i2++;
                }
            }
            A09.A0w(r3, "thread_subtype");
            A09.A14();
        }
    }

    public static final void A0K(UserSession userSession, String str, String str2) {
        000H.A16(userSession, str, str2);
        05ui r0 = new 05ui(AnonymousClass0222.A0Q());
        r0.A00 = str;
        r0.A01 = str2;
        AnonymousClass0233.A1N(userSession, r0);
    }

    public static final void A0L(String str, UserSession userSession, boolean z) {
        01KH.A0Y(userSession);
        01KH.A0Z(str);
        05fo A01 = 05fo.A0U.A01(userSession);
        05st r0 = new 05st(AnonymousClass0222.A0Q());
        r0.A00 = str;
        r0.A01 = z;
        A01.A0I(r0);
    }
}
