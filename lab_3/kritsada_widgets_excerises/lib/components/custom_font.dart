import 'package:material_ui/material_ui.dart';

class CustomFont extends StatelessWidget {
  final String? text;
  final FontWeight fontWeight;
  final double fontSize;
  final String? fontFamily;
  const CustomFont(
    this.text, {
    super.key,
    this.fontWeight = FontWeight.normal,
    this.fontSize = 24,
    this.fontFamily,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        color:Colors.pink[200]
      ),
      child: Text(
        text ?? "",
        style: TextStyle(fontWeight: fontWeight, fontSize: fontSize,fontFamily: fontFamily ?? "Sarabun"),
      ),
    );
  }
}
