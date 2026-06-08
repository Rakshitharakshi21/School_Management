import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/spec_overlay.dart';

class Message {
  final String text;
  final bool isSender;
  final String time;

  Message({required this.text, required this.isSender, required this.time});
}

class AITutorScreen extends StatefulWidget {
  const AITutorScreen({super.key});

  @override
  State<AITutorScreen> createState() => _AITutorScreenState();
}

class _AITutorScreenState extends State<AITutorScreen> {
  final List<Message> _messages = [
    Message(
      text: 'Hello! I am your Edusphere AI Tutor. I can help you understand complex topics, solve mathematics problems, explain science concepts, or practice languages. What are we studying today?',
      isSender: false,
      time: '12:00 PM',
    ),
  ];

  final _textController = TextEditingController();
  final _scrollController = ScrollController();

  void _sendMessage() {
    if (_textController.text.trim().isEmpty) return;

    final userMessage = Message(
      text: _textController.text,
      isSender: true,
      time: '12:02 PM',
    );

    setState(() {
      _messages.add(userMessage);
    });

    String responseText = 'That\'s an interesting query! Let me break that down for you...';
    final userText = _textController.text.toLowerCase();

    if (userText.contains('math') || userText.contains('calculus') || userText.contains('derivative')) {
      responseText = 'In Calculus, the derivative measures the rate at which a function value changes with respect to its input value. For example, if f(x) = x², then its derivative f\'(x) = 2x, which gives the slope of the tangent line at any point x.';
    } else if (userText.contains('physics') || userText.contains('induction') || userText.contains('faraday')) {
      responseText = 'Faraday\'s Law of Induction states that a change in magnetic flux through a loop of wire induces an electromotive force (EMF) in the wire. Mathematically, EMF = -dΦ/dt. The negative sign represents Lenz\'s Law (opposing the change).';
    } else if (userText.contains('chemistry') || userText.contains('bond')) {
      responseText = 'Chemical bonding is the attractive force that holds atoms together in molecules or compounds. Covalent bonds share electrons, Ionic bonds transfer electrons, and Metallic bonds involve a sea of delocalized electrons.';
    } else {
      responseText = 'I am scanning the Edusphere Knowledge Database for your request. To help you better, you can ask me questions like:\n1. "Explain the derivative in calculus"\n2. "What is Faraday\'s Law of induction?"\n3. "Describe the types of chemical bonding"';
    }

    _textController.clear();
    
    // Simulate thinking delay
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          _messages.add(Message(
            text: responseText,
            isSender: false,
            time: '12:02 PM',
          ));
        });
        // Auto scroll to bottom
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 100,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SpecOverlay(
      imageName: 'edusphere_ai_tutor.png',
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Edusphere AI Tutor', style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                setState(() {
                  _messages.clear();
                  _messages.add(Message(
                    text: 'Hello! I am your Edusphere AI Tutor. I can help you understand complex topics, solve mathematics problems, explain science concepts, or practice languages. What are we studying today?',
                    isSender: false,
                    time: '12:00 PM',
                  ));
                });
              },
            ),
          ],
        ),
        drawer: const DrawerMenu(currentRoute: '/ai_tutor'),
        body: Column(
          children: [
            // Chat Message List
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16.0),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  return Align(
                    alignment: msg.isSender ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: msg.isSender
                            ? EdusphereTheme.primary
                            : EdusphereTheme.border.withOpacity(0.4),
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: Radius.circular(msg.isSender ? 16 : 4),
                          bottomRight: Radius.circular(msg.isSender ? 4 : 16),
                        ),
                      ),
                      child: Text(
                        msg.text,
                        style: TextStyle(
                          color: msg.isSender ? Colors.white : EdusphereTheme.textPrimary,
                          fontSize: 14.5,
                          height: 1.4,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Message Input bar
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: EdusphereTheme.border)),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _textController,
                        decoration: InputDecoration(
                          hintText: 'Ask your AI Tutor a question...',
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(color: EdusphereTheme.border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(color: EdusphereTheme.border),
                          ),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CircleAvatar(
                      backgroundColor: EdusphereTheme.primary,
                      radius: 22,
                      child: IconButton(
                        icon: const Icon(Icons.send, color: Colors.white, size: 18),
                        onPressed: _sendMessage,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
