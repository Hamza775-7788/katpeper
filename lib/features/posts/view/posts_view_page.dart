import 'package:flutter/material.dart';
import 'package:katpeper/core/constant/MyAppImages.dart';
import 'package:katpeper/features/posts/model/posts_model.dart';

import 'package:katpeper/features/posts/view/My_posts_widgets.dart';

class PostsViewPage extends StatefulWidget {
  const PostsViewPage({super.key});

  @override
  State<PostsViewPage> createState() => _PostsViewPageState();
}

class _PostsViewPageState extends State<PostsViewPage> {
  List fromDatabase = [
    {
      "id": 1,
      "title": "tititeeeee",
      "description": "dfsdfsf",
      "image": "sdfsfsdf",
      "priority": 1,
      "author_id": 1,
      "created_at": "2025-12-06T13:39:01.000000Z",
      "updated_at": "2025-12-06T13:39:01.000000Z",
    },
    {
      "id": 2,
      "title": "dfsfd",
      "description": "fsdfdf",
      "image": "fsdfddf",
      "priority": 1,
      "author_id": 1,
      "created_at": "2025-12-06T13:39:01.000000Z",
      "updated_at": "2025-04-17T20:00:01.000000Z",
    },
    {
      "id": 2,
      "title": "dfsfd",
      "description": "fsdfdf",
      "image": "fsdfddf",
      "priority": 1,
      "author_id": 1,
      "created_at": "2025-12-06T13:39:01.000000Z",
      "updated_at": "2025-04-17T20:00:01.000000Z",
    },
    {
      "id": 2,
      "title": "dfsfd",
      "description": "fsdfdf",
      "image": "fsdfddf",
      "priority": 1,
      "author_id": 1,
      "created_at": "2025-12-06T13:39:01.000000Z",
      "updated_at": "2025-04-17T20:00:01.000000Z",
    },
    {
      "id": 2,
      "title": "dfsfd",
      "description": "fsdfdf",
      "image": "fsdfddf",
      "priority": 1,
      "author_id": 1,
      "created_at": "2025-12-06T13:39:01.000000Z",
      "updated_at": "2025-04-17T20:00:01.000000Z",
    },
  ];
  List<PostsModel> data = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Image.asset(MyAppImages.logo, height: 30)),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView.builder(
          itemCount: fromDatabase.length,
          itemBuilder: (context, index) {
            return MyPostWidget(post: PostsModel.fromJson(fromDatabase[index]));
          },
        ),
      ),
    );
  }
}
