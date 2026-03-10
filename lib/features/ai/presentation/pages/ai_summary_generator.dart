import 'package:flutter/material.dart';
import 'package:smart_note/core/di/service_locator.dart';
import 'package:smart_note/core/services/gemini_ai_service.dart';

class AiSummaryGenerator extends StatefulWidget {
  const AiSummaryGenerator({super.key});

  @override
  State<AiSummaryGenerator> createState() => _AiSummaryGeneratorState();
}

class _AiSummaryGeneratorState extends State<AiSummaryGenerator> {
  final TextEditingController _inputController = TextEditingController();

  String _summary = '';
  bool _loading = false;

  Future<void> _generateSummary() async {
    final text = _inputController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      _loading = true;
      _summary = '';
    });

    try {
      final result = await sl<GeminiAIService>().generateSummary(text);

      setState(() {
        _summary = result;
      });
    } catch (e) {
      setState(() {
        _summary = "Error: $e";
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    _inputController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Summary Generator")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            /// Input box
            Expanded(
              child: TextField(
                controller: _inputController,
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  hintText: "Write a long note here...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _generateSummary,
                child: _loading
                    ? const CircularProgressIndicator()
                    : const Text("Generate Summary"),
              ),
            ),

            const SizedBox(height: 16),

            /// Result box
            if (_summary.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Text(_summary),
              ),
          ],
        ),
      ),
    );
  }
}
