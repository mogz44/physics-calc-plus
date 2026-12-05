/// Sayı + birim sembolü gibi her zaman soldan sağa okunması gereken metinleri
/// sağdan sola (RTL) bir paragraf içinde sıralarının bozulmaması için izole eder.
/// LTR dillerde görsel bir fark yaratmaz.
String ltrIsolate(String text) => '\u2066$text\u2069';
