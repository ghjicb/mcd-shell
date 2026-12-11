package com.ghjicb.mcd;

import java.util.Locale;

public final class GameLang {

    private GameLang() {
        super();
    }

    public static String code() {
        return map(Locale.getDefault());
    }

    public static String map(Locale locale) {
        String str;
        String str2;
        if (locale == null) {
            return "en-US";
        } else {
            str = locale.getLanguage();
            str2 = locale.getCountry();
            if (str == null) {
                str = "";
            }
            if (str2 == null) {
                str2 = "";
            }
            String str3 = str.toLowerCase(Locale.ROOT);
            String str4 = str2.toUpperCase(Locale.ROOT);
            if (str3.equals("zh")) {
                if (!str4.equals("TW") && !str4.equals("HK") && !str4.equals("MO")) {
                    return "zh-Hans";
                } else {
                    return "zh-Hant";
                }
            } else {
                if (str3.equals("en")) {
                    if (str4.equals("GB")) {
                        return "en-GB";
                    } else {
                        return "en-US";
                    }
                } else {
                    if (str3.equals("ja")) {
                        return "ja";
                    } else {
                        if (str3.equals("ko")) {
                            return "ko";
                        } else {
                            if (str3.equals("fr")) {
                                return "fr";
                            } else {
                                if (str3.equals("de")) {
                                    return "de";
                                } else {
                                    if (str3.equals("it")) {
                                        return "it";
                                    } else {
                                        if (str3.equals("ru")) {
                                            return "ru";
                                        } else {
                                            if (str3.equals("pt")) {
                                                return "pt";
                                            } else {
                                                if (str3.equals("es")) {
                                                    if (!str4.equals("419") && !str4.equals("MX") && !str4.equals("AR") && !str4.equals("CO") && !str4.equals("CL") && !str4.equals("PE") && !str4.equals("VE") && !str4.equals("UY") && !str4.equals("PY") && !str4.equals("EC") && !str4.equals("BO") && !str4.equals("CR") && !str4.equals("CU") && !str4.equals("DO") && !str4.equals("GT") && !str4.equals("HN") && !str4.equals("NI") && !str4.equals("PA") && !str4.equals("PR") && !str4.equals("SV")) {
                                                        return "es";
                                                    } else {
                                                        return "es-419";
                                                    }
                                                } else {
                                                    return "en-US";
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
