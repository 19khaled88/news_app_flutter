import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:new_app/controller/news_details_controller.dart';

import 'package:new_app/modal/comment_model.dart';

Widget buildComment(CommentModel comment, NewsDetailsController controller) {
  return ListTile(
    isThreeLine: true,
    leading: CircleAvatar(
      backgroundImage: comment.userImageUrl.isNotEmpty
          ? NetworkImage(comment.userImageUrl)
          : null,
      // fallback icon if image url is empty
      child: comment.userImageUrl.isEmpty ? Icon(Icons.person) : null,
    ),
    title: Text(
      comment.userName,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
    ),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        Text(comment.comment, style: const TextStyle(color: Colors.black87)),
        const SizedBox(height: 4),
        // row for timestamp and reply button
        Row(
          children: [
            Text(
              "${comment.createdAt.hour}:${comment.createdAt.minute.toString().padLeft(2, '0')}",
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
            const SizedBox(width: 16),

            // reply button
            GestureDetector(
              onTap: () {
                controller.setReply(comment.id, comment.userName);
              },
              child: const Text(
                'Reply',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
                ),
              ),
            ),
          ],
        ),

        // The view replies Button
        if (comment.hasChildren)
          Obx(() {
            final isExpanded = controller.expandedThreads[comment.id] ?? false;

            return TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(50, 30),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: () {
                 controller.toggleReplies(comment.id);
              },
              child: Text(
                isExpanded ? 'Hide Replies' : 'View Replies',
                style: const TextStyle(fontSize: 12, color: Colors.blue),
              ),
            );
          }),

        // The reply List
        Obx(() {
          final isExpanded = controller.expandedThreads[comment.id] ?? false;
          // Look up the replies for specific comment ID
          final replies = controller.repliesMap[comment.id];

          if (!isExpanded || replies == null) {
            return const SizedBox(); // Not loaded yet
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: replies.length,
            itemBuilder: (context, index) {
              final reply = replies[index];

              return Padding(
                padding: EdgeInsets.only(left: 40.0),
                child: ListTile(
                  dense: true,
                  title: Text(
                    reply.userName,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    reply.comment,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              );
            },
          );
        }),
      ],
    ),
  );
}
