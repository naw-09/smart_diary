import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:smart_diary/providers/post_provider.dart';
import 'package:smart_diary/screens/add_edit_post_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  const HomeScreen({super.key, required this.toggleTheme});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<int> selectedPosts = [];
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final postProvider = Provider.of<PostProvider>(context);
    final posts = searchQuery.isEmpty
        ? postProvider.posts
        : postProvider.searchPosts(searchQuery);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ShareNest'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.toggleTheme,
          ),
          if (selectedPosts.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                postProvider.deleteMultiple(selectedPosts);
                setState(() => selectedPosts = []);
              },
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search posts...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => searchQuery = val),
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          final isSelected = selectedPosts.contains(post.id);

          return GestureDetector(
            onLongPress: () {
              setState(() {
                if (isSelected) {
                  selectedPosts.remove(post.id);
                } else {
                  selectedPosts.add(post.id!);
                }
              });
            },
            child: Card(
              color: isSelected ? Colors.blue.withValues(blue: 0.2) : null,
              child: ListTile(
                title: Text(post.content),
                subtitle: post.imagePath != null
                    ? Image.file(
                        File(post.imagePath!),
                        height: 100,
                        fit: BoxFit.cover,
                      )
                    : null,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.share),
                      onPressed: () {
                        if (post.imagePath != null) {
                          SharePlus.instance.share(
                            ShareParams(
                              uri: Uri.parse(post.imagePath!),
                              text: post.content,
                            ),
                          );
                          //   [
                          //   XFile(post.imagePath!),
                          // ], text: post.content);
                        } else {
                          SharePlus.instance.share(
                            ShareParams(
                              // uri: Uri.parse(post.imagePath!),
                              text: post.content,
                            ),
                          );
                        }
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditPostScreen(post: post),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => postProvider.deletePost(post.id!),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditPostScreen()),
        ),
      ),
    );
  }
}
