import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiAIService {
  late final GenerativeModel model;

  GeminiAIService() {
    final apiKey = dotenv.env['GEMINI_API_KEY']!;

    model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: apiKey);
  }

  Future<String> generateSummary(String text) async {
    final prompt =
        """
Summarize the following note in 2 concise sentences:

$text
""";

    final response = await model.generateContent([Content.text(prompt)]);

    return response.text ?? "Unable to generate summary";
  }
}
