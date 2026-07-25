import 'package:flutter/material.dart';

class HomeWidget extends StatefulWidget {
  String? name;
  String? description;
  String? price;
  Color? color;

  HomeWidget({
    super.key,
    required this.name,
    required this.description,
    required this.price,
    this.color,
  });

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  bool isTapped = false;
  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.all(8),
      height: 80,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              color: widget.color ?? Colors.red[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                "assets/icons/profile.png",
                height: 40,
                width: 40,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name??"",
                  maxLines: 1,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  widget.description??"",
                  maxLines: 2,
                  style: TextStyle(
                    fontWeight: FontWeight.w300,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Text(
            widget.price??"",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          SizedBox(width: 12),
          InkWell(
            onTap: () {
              setState(() {
                isTapped == true ? isTapped = false : isTapped = true;
              });
            },
            child: Container(
              height: 35,
              width: 80,
              decoration: BoxDecoration(
                color: isTapped ? Colors.red : Colors.blueAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  "Add",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
