package venista.app.asr;

/** The languages tinyasr can dictate, the model file each one lives in, and Arabic's dialects. */
public final class AsrLangs {
    private AsrLangs() {}

    public static final class Lang {
        public final String code, ar, en, model;
        Lang(String code, String ar, String en, String model) { this.code = code; this.ar = ar; this.en = en; this.model = model; }
    }

    public static final Lang[] ALL = {
            new Lang("ar", "العربية", "Arabic", "ar"),
            new Lang("en", "الإنكليزية", "English", "en-es-it-pt"),
            new Lang("ku-Sorani", "الكردية (سوراني)", "Kurdish (Sorani)", "ku"),
            new Lang("ku-Kurmanji", "الكردية (كرمانجي)", "Kurdish (Kurmanji)", "ku"),
            new Lang("fa", "الفارسية", "Persian", "fa"),
            new Lang("tr", "التركية", "Turkish", "tr-az"),
            new Lang("az", "الأذرية", "Azerbaijani", "tr-az"),
            new Lang("ur", "الأردية", "Urdu", "hi-mr-ur"),
            new Lang("hi", "الهندية", "Hindi", "hi-mr-ur"),
            new Lang("fr", "الفرنسية", "French", "fr-de"),
            new Lang("de", "الألمانية", "German", "fr-de"),
            new Lang("es", "الإسبانية", "Spanish", "en-es-it-pt"),
            new Lang("it", "الإيطالية", "Italian", "en-es-it-pt"),
            new Lang("pt", "البرتغالية", "Portuguese", "en-es-it-pt"),
            new Lang("ru", "الروسية", "Russian", "en-ru-uk"),
            new Lang("uk", "الأوكرانية", "Ukrainian", "en-ru-uk"),
            new Lang("he", "العبرية", "Hebrew", "he"),
            new Lang("id", "الإندونيسية", "Indonesian", "id-ms"),
            new Lang("ms", "الماليزية", "Malay", "id-ms"),
    };

    /** {code, Arabic name, English name}. The code goes to the recognizer as it is. */
    public static final String[][] DIALECTS = {
            {"ar-IQ", "العراقية", "Iraqi"},
            {"ar-Gulf", "الخليجية", "Gulf"},
            {"ar-Levantine", "الشامية", "Levantine"},
            {"ar-EG", "المصرية", "Egyptian"},
            {"ar-MA", "المغربية", "Moroccan"},
            {"ar-DZ", "الجزائرية", "Algerian"},
            {"ar-TN", "التونسية", "Tunisian"},
            {"ar-LY", "الليبية", "Libyan"},
            {"ar-SD", "السودانية", "Sudanese"},
            {"ar-YE", "اليمنية", "Yemeni"},
            {"ar-MR", "الموريتانية", "Mauritanian"},
            {"ar", "الفصحى", "Modern Standard"},
    };

    public static Lang find(String code) {
        for (Lang l : ALL) if (l.code.equals(code)) return l;
        return ALL[0];
    }

    public static String dialectName(String code, boolean arabic) {
        for (String[] d : DIALECTS) if (d[0].equals(code)) return arabic ? d[1] : d[2];
        return code;
    }
}
