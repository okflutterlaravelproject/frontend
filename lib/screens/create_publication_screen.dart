import 'package:flutter/material.dart';
import '../services/services/api_service.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});
  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final api = ApiService();
  List posts = [];
  final searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadPosts();
  }

  loadPosts() async {
    posts = await api.getPosts(search: searchCtrl.text);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Publications"),
        actions: [
          IconButton(
            onPressed: loadPosts,
            icon: Icon(Icons.refresh),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              controller: searchCtrl,
              decoration: InputDecoration(
                labelText: "Recherche",
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: loadPosts,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (_, i) {
                final p = posts[i];
                return Card(
                  child: ListTile(
                    title: Text(p["title"]),
                    subtitle: Text(p["content"] ?? ""),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
