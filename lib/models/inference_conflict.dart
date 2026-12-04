/// Çözüm sonrası tutarlılık denetiminde yakalanan bir çelişki.
///
/// Motor hedefi zaten bilinen bir formülü atlamadan önce yeniden hesaplar;
/// sonuç mevcut değerden anlamlı ölçüde farklıysa bu, girdilerin fiziksel
/// olarak tutarsız olduğu (veya yanlış bağlamda formül çalıştığı) anlamına
/// gelir. Motor mevcut değeri korur, çelişkiyi raporlar.
class InferenceConflict {
  /// Çelişen değeri üreten formülün ID'si
  final String formulaId;

  /// Üzerinde anlaşmazlık olan büyüklüğün ID'si
  final String targetQuantityId;

  /// Çözümde kayıtlı (korunan) değer
  final double existingValue;

  /// Formülün mevcut bilinenlerden hesapladığı alternatif değer
  final double alternativeValue;

  const InferenceConflict({
    required this.formulaId,
    required this.targetQuantityId,
    required this.existingValue,
    required this.alternativeValue,
  });

  @override
  String toString() =>
      'InferenceConflict($formulaId -> $targetQuantityId: '
      '$existingValue vs $alternativeValue)';
}
