import 'package:flutter/material.dart';
import 'package:katpeper/core/constant/MyAppImages.dart';
import 'package:katpeper/features/posts/view/My_posts_widgets.dart';

class PostsViewPage extends StatefulWidget {
  const PostsViewPage({super.key});

  @override
  State<PostsViewPage> createState() => _PostsViewPageState();
}

class _PostsViewPageState extends State<PostsViewPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Image.asset(MyAppImages.logo, height: 30)),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(children: [MyPostWidget()]),
      ),
    );
  }
}
