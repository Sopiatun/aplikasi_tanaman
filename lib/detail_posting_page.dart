import 'package:flutter/material.dart';

class DetailPostingPage extends StatefulWidget {
  final String name;
  final String time;
  final String content;
  final String image;
  final int likes;
  final int comments;

  const DetailPostingPage({
    super.key,
    required this.name,
    required this.time,
    required this.content,
    required this.image,
    required this.likes,
    required this.comments,
  });

  @override
  State<DetailPostingPage> createState() => _DetailPostingPageState();
}

class _DetailPostingPageState extends State<DetailPostingPage> {
  final TextEditingController commentController = TextEditingController();

  List<Map<String, String>> commentList = [
    {"user": "Pengguna 1", "text": "Keren banget! 🌿"},
    {"user": "Pengguna 2", "text": "Cantik sekali! Umurnya berapa?"},
    {"user": "Pengguna 3", "text": "Punyaku susah tumbuh, ada tips?"},
  ];

  void sendComment() {
    if (commentController.text.trim().isEmpty) return;

    setState(() {
      commentList.insert(0, {
        "user": "Kamu",
        "text": commentController.text.trim(),
      });
    });

    commentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xff1e9f6e),
        title: const Text(
          "Postingan",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Colors.green,
                              child: Icon(Icons.person, color: Colors.white),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(widget.name,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)),
                                Text(
                                  widget.time,
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600]),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),
                        Text(widget.content,
                            style: const TextStyle(fontSize: 15)),
                        const SizedBox(height: 12),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(widget.image, height: 200),
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Icon(Icons.favorite,
                                color: Colors.red.shade400, size: 22),
                            const SizedBox(width: 4),
                            Text(widget.likes.toString()),

                            const SizedBox(width: 16),
                            const Icon(Icons.comment,
                                color: Colors.grey, size: 22),
                            const SizedBox(width: 4),
                            Text(commentList.length.toString()),

                            const Spacer(),
                            const Icon(Icons.share, color: Colors.grey),
                          ],
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ====== Title Komentar =======
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Komentar",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ),

                  // ====== LIST KOMENTAR ======
                  for (var c in commentList)
                    ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Colors.deepPurple,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                      title: Text(c["user"]!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      subtitle: Text(c["text"]!),
                    ),
                ],
              ),
            ),
          ),

          // ====== Input komentar ======
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: commentController,
                    decoration: InputDecoration(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 12),
                      hintText: "Tulis komentar...",
                      filled: true,
                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: sendComment,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color(0xff1e9f6e),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(10),
                    child: const Icon(Icons.send,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
