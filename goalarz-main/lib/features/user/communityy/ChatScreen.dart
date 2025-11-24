import 'package:flutter/material.dart';
import 'package:goalarz/features/user/navigation/main_navigation_screen.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController = TextEditingController();
  bool showSendIcon = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const MainNavigationScreen(
                  initialIndex: 0,
                ),
              ),
                  (route) => false,
            );
          },
        ),
        title: const Text(
          "Match Kora",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildMessage(isSender: false, text: "Are you still travelling?"),
                _buildMessage(isSender: true, text: "Yes, I’m at Istanbul.."),
                _buildMessage(isSender: false, text: "OoOo, That’s so Cool!"),
                _buildMessage(isSender: false, text: "Raining??"),
                _buildVoiceMessage(isSender: true),
                const SizedBox(height: 16),
                _buildDateSeparator("Thursday 24, 2022"),
                _buildMessage(isSender: false, text: "Hi, Did you listen?"),
                _buildVoiceMessage(isSender: false),
                _buildMessage(isSender: false, text: "Ok!"),
                _buildVoiceMessage(isSender: true),
              ],
            ),
          ),

          // ==============================
          // 🔹 شريط الكتابة بالأسفل
          // ==============================
          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Color(0xffE0E0E0), width: 1),
                ),
              ),
              child: Row(
                children: [
                  // 📝 Text Field
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      onChanged: (value) {
                        setState(() {
                          showSendIcon = value.trim().isNotEmpty;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Eh el a5bar a reggala?",
                        hintStyle: const TextStyle(
                          color: Colors.black54,
                          fontSize: 15,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        filled: true,
                        fillColor: const Color(0xffFAFAFA),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: const BorderSide(color: Color(0xffE0E0E0)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: const BorderSide(color: Color(0xffE0E0E0)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: const BorderSide(color: Color(0xff03BC3E)),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // 🎤 / 📩 زر الإرسال
                  GestureDetector(
                    onTap: () {
                      if (showSendIcon) {
                        FocusScope.of(context).unfocus();
                        messageController.clear();
                        setState(() => showSendIcon = false);
                      }
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xff03BC3E),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Icon(
                        showSendIcon ? Icons.send : Icons.mic,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==============================
  // 🧩 Widgets صغيرة للمحادثة
  // ==============================
  Widget _buildMessage({required bool isSender, required String text}) {
    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSender ? const Color(0xffD9F8E5) : const Color(0xffF2F2F2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.black, fontSize: 15),
        ),
      ),
    );
  }

  Widget _buildVoiceMessage({required bool isSender}) {
    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isSender ? const Color(0xffD9F8E5) : const Color(0xffF2F2F2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 90,
              height: 24,
              color: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(10, (index) {
                  final height = (index % 2 == 0) ? 16.0 : 8.0;
                  return Container(
                    width: 4,
                    height: height,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.play_arrow, color: Color(0xff03BC3E)),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSeparator(String date) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Center(
        child: Text(
          date,
          style: const TextStyle(color: Colors.black54, fontSize: 12),
        ),
      ),
    );
  }
}
