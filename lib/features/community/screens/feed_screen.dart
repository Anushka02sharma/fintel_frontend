import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/glass_card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final List<Map<String, dynamic>> _posts = [
    {
      'id': '1',
      'user': 'TradeMaster99',
      'content': 'Just closed my first successful paper trade on RELIANCE! Used the AI Coach advice to set a proper stop-loss. Learning a lot.',
      'likes': 14,
      'isLiked': false,
      'time': '2h ago'
    },
    {
      'id': '2',
      'user': 'NewbieInvestor',
      'content': 'Lost 5% today because I chased a momentum stock. Stability Credits saved my account balance though! Anyone have tips on controlling FOMO?',
      'likes': 32,
      'isLiked': true,
      'time': '5h ago'
    },
    {
      'id': '3',
      'user': 'Alex Thompson',
      'content': 'Reached Level 4 after consistent trading this week. The Win Ratio chart is starting to look much healthier.',
      'likes': 8,
      'isLiked': false,
      'time': '1d ago'
    }
  ];

  final _postController = TextEditingController();

  void _addPost() {
    if (_postController.text.trim().isEmpty) return;
    setState(() {
      _posts.insert(0, {
        'id': DateTime.now().toString(),
        'user': 'Alex Thompson', // Current user
        'content': _postController.text,
        'likes': 0,
        'isLiked': false,
        'time': 'Just now',
      });
      _postController.clear();
    });
    Navigator.pop(context); // Close dialog
  }

  void _showCreatePostDialog() {
    showDialog(
      context: context,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Create Post', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                TextField(
                  controller: _postController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Share your trades, logic, or questions...',
                    filled: true,
                    fillColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: _addPost,
                      child: const Text('Post', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _toggleLike(int index) {
    setState(() {
      final post = _posts[index];
      if (post['isLiked']) {
        post['likes'] = (post['likes'] as int) - 1;
        post['isLiked'] = false;
      } else {
        post['likes'] = (post['likes'] as int) + 1;
        post['isLiked'] = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Feed', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _posts.length,
        itemBuilder: (context, index) {
          final post = _posts[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: GlassCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.secondaryTeal.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            post['user'].substring(0, 1).toUpperCase(),
                            style: const TextStyle(color: AppColors.secondaryTeal, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(post['user'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            Text(post['time'], style: TextStyle(fontSize: 12, color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    post['content'],
                    style: const TextStyle(height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      InkWell(
                        onTap: () => _toggleLike(index),
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Icon(
                                post['isLiked'] ? Icons.favorite : Icons.favorite_border,
                                color: post['isLiked'] ? AppColors.errorCoral : (isDark ? Colors.white54 : Colors.black54),
                                size: 20,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '${post['likes']}',
                                style: TextStyle(
                                  color: post['isLiked'] ? AppColors.errorCoral : (isDark ? Colors.white54 : Colors.black54),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreatePostDialog,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }
}
