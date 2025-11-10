// Delivery
enum StopStatus { pending, pendingSoft, delivered }

class DeliveryStop {
  final int index;
  final String title;
  final String itemsInfo;
  final StopStatus status;
  final String trailingLabel;

  const DeliveryStop({
    required this.index,
    required this.title,
    required this.itemsInfo,
    required this.status,
    required this.trailingLabel,
  });
}