import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

void main() => runApp(MaterialApp(home: QuranHifzAI()));

class QuranHifzAI extends StatefulWidget {
  @override
  _QuranHifzAIState createState() => _QuranHifzAIState();
}

class _QuranHifzAIState extends State<QuranHifzAI> {
  stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  String _textInput = "اضغط على الميكروفون وابدأ التسميع...";
  String _targetVerse = "قل هو الله أحد"; // مثال لآية للتصحيح

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(onResult: (val) => setState(() {
          _textInput = val.recognizedWords;
          if (_textInput.contains(_targetVerse)) {
            _textInput += " ✅ (قراءة صحيحة!)";
          }
        }));
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("مصحح الحفظ بالذكاء الاصطناعي"), backgroundColor: Colors.green),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("الآية المطلوبة: $_targetVerse", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 30),
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(_textInput, style: TextStyle(fontSize: 18, color: Colors.blueGrey), textAlign: TextAlign.center),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _listen,
        child: Icon(_isListening ? Icons.mic : Icons.mic_none),
        backgroundColor: Colors.green,
      ),
    );
  }
}
