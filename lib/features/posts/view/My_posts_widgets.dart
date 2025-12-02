import 'package:flutter/material.dart';
import 'package:katpeper/core/constant/MyAppImages.dart';

class MyPostWidget extends StatelessWidget {
  const MyPostWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          // this is Image Container
          Expanded(
            flex: 1,
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              child: Image.asset(MyAppImages.newsImage),
            ),
          ),
          // *====* end Image *===*
          // this is Post Details
          Container(width: 8),
          Expanded(
            flex: 3,
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Europe",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4E4B66),
                    ),
                  ),
                  Text(
                    "Ukraine's President Zelensky to BBC: Blood money being paid",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,

                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),

                  MyChannleWidgets(),
                ],
              ),
            ),
          ),
          // *====* end Post Details *===*
        ],
      ),
    );
  }
}

class MyChannleWidgets extends StatelessWidget {
  const MyChannleWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(shape: BoxShape.circle),

          child: Image.asset(MyAppImages.ellipse, height: 30),
        ),
        Container(width: 4),
        Text(
          "BBC News",
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        Container(width: 8),
        Image.asset(MyAppImages.hour, height: 14),
        Container(width: 4),
        Text(
          "14m ago",
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
