import 'package:flutter/material.dart';
import 'package:katpeper/core/constant/MyAppImages.dart';
import 'package:katpeper/features/posts/model/posts_model.dart';

class MyPostWidget extends StatelessWidget {
  const MyPostWidget({required this.post, super.key});
  final PostsModel post;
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
              child: Image.asset(post.image),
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
                    post.section,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4E4B66),
                    ),
                  ),
                  Text(
                    post.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,

                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),

                  // MyChannleWidgets(
                  //   channalName: post.channleName,
                  //   image: post.channleImage,
                  //   createdAt: post.createdAt,
                  // ),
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
  const MyChannleWidgets({
    required this.channalName,
    required this.image,
    required this.createdAt,
    super.key,
  });
  final String channalName;
  final String image;
  final String createdAt;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(shape: BoxShape.circle),

          child: Image.asset(image, height: 30),
        ),
        Container(width: 4),
        Text(
          channalName,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        Container(width: 8),
        Image.asset(MyAppImages.hour, height: 14),
        Container(width: 4),
        Text(
          createdAt,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
