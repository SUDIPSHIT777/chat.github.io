import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatWallpaperPage extends StatefulWidget {
  const ChatWallpaperPage({super.key});

  @override
  State<ChatWallpaperPage> createState() => _ChatWallpaperPageState();
}

class _ChatWallpaperPageState extends State<ChatWallpaperPage> {
  final List<String> wallpapers = [
    "assets/bg1.jpg",
    "assets/background.jpg",
    "assets/bg2.png",
  ];

  Future<void> _setWallpaper(String path) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("chat_bg", path);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Wallpaper applied")));
    Navigator.pop(context); // go back to settings
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Wallpaper'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: Color(0xFF1E293B),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: wallpapers.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => _setWallpaper(wallpapers[index]),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(wallpapers[index], fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}
