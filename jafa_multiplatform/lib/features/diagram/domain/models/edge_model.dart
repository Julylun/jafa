class EdgeModel {
  final String id;
  final int fromNodeId;
  final int toNodeId;
  final bool isSelected;
  final String type; //style: solid - dashed - dotted 

  EdgeModel({
      required this.id,
      required this.fromNodeId,
      required this.toNodeId,
      required this.isSelected,
      required this.type
  });
}