import 'package:flutter/material.dart';
import '../models/message.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [
    Message(text: 'Chào, bạn khỏe không?', isMe: false),
    Message(text: 'Tôi khỏe, cảm ơn! Còn bạn?', isMe: true),
    Message(text: 'Tôi cũng ổn. Giao diện chat này đẹp đấy!', isMe: false),
    Message(text: 'Cảm ơn! Nó dùng Flutter đấy.', isMe: true),
  ];

  final TextEditingController _textController = TextEditingController();

  void _handleSubmitted(String text) {
    _textController.clear();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(Message(text: text, isMe: true));
    });
  }

  Widget _buildTextComposer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        children: <Widget>[
          Flexible(
            child: TextField(
              controller: _textController,
              onSubmitted: _handleSubmitted,
              decoration: const InputDecoration.collapsed(hintText: 'Gửi tin nhắn...'),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4.0),
            child: IconButton(
              icon: const Icon(Icons.send),
              onPressed: () => _handleSubmitted(_textController.text),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(Message message) {
    final Alignment alignment = message.isMe ? Alignment.centerRight : Alignment.centerLeft;
    final Color color = message.isMe ? Colors.blue : const Color(0xFFE0E0E0);
    final Color textColor = message.isMe ? Colors.white : Colors.black87;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
      child: Column(
        crossAxisAlignment: message.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (!message.isMe)
                const CircleAvatar(
                  backgroundColor: Colors.grey,
                  child: Text('B'),
                ),
              const SizedBox(width: 8.0),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16.0),
                      topRight: const Radius.circular(16.0),
                      bottomLeft: Radius.circular(message.isMe ? 16.0 : 0.0),
                      bottomRight: Radius.circular(message.isMe ? 0.0 : 16.0),
                    ),
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(color: textColor, fontSize: 16.0),
                  ),
                ),
              ),
              if (message.isMe)
                const CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Text('T'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat UI Clone'),
      ),
      body: Column(
        children: <Widget>[
          Flexible(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              reverse: true,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[_messages.length - 1 - index];
                return _buildMessage(message);
              },
            ),
          ),
          const Divider(height: 1.0),
          Container(
            decoration: BoxDecoration(color: Theme.of(context).cardColor),
            child: _buildTextComposer(),
          ),
        ],
      ),
    );
  }
}