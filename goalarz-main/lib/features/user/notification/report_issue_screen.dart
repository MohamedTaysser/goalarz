import 'package:flutter/material.dart';
import 'package:goalarz/features/user/notification/report_submitted.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),

              const Center(
                child: Text(
                  'Got an issue with Goalarz? Please let us know so that we can help maintain our app’s performance all the way.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Delight',
                    fontSize: 16,
                    color: Colors.black,
                    height: 1.25,
                  ),
                ),
              ),

              const SizedBox(height: 48),

              // Report Title Field
              _buildInputSection(
                label: 'Report Title:',
                controller: _titleController,
                hint: 'Enter title',
                singleLine: true,
              ),

              const SizedBox(height: 26),

              // Issue Description Field
              _buildInputSection(
                label: 'Issue Description:',
                controller: _descriptionController,
                hint: 'Describe the issue in detail',
                singleLine: false,
                minLines: 4,
              ),

              const SizedBox(height: 35),

              Column(
                children: [
                  _buildPrimaryButton(
                    text: 'Submit',
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ReportSubmitted(),));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Issue Reported!')),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildOutlineButton(
                    text: 'Back',
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildBackButton() {
    return Align(
      alignment: Alignment.centerLeft,
      child: IconButton(
        icon: Transform(
          alignment: Alignment.center,
          transform: Matrix4.rotationY(3.14159), // Flip horizontally
          child: const Icon(Icons.arrow_back_ios, size: 20),
        ),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  // MARK: - Input Section
  Widget _buildInputSection({
    required String label,
    required TextEditingController controller,
    required String hint,
    bool singleLine = true,
    int minLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Delight',
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0x40121212), width: 0.5),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: const Color(0x1FABABAB),
                blurRadius: 2,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            maxLines: singleLine ? 1 : null,
            minLines: minLines,
            style: const TextStyle(
              fontFamily: 'Delight',
              fontSize: 15,
              color: Color(0xFFABABAB),
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                fontFamily: 'Delight',
                fontSize: 15,
                color: Color(0xFFABABAB),
              ),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
      ],
    );
  }

  // MARK: - Primary Button (Submit)
  Widget _buildPrimaryButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF07F26D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: 0,
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Delight',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF121212),
          ),
        ),
      ),
    );
  }

  // MARK: - Outline Button (Back)
  Widget _buildOutlineButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0x40121212), width: 0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Delight',
            fontSize: 16,
            color: Color(0xFF121212),
          ),
        ),
      ),
    );
  }
}