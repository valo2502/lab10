import 'package:flutter/material.dart';
import 'second_screen.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  final TextEditingController _controller = TextEditingController();
  double _fontSize = 20;

  @override
  Widget build(BuildContext context) {
    const robotUrl =
        "https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090";

    Widget buildDialogContent(String message) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.network(
            robotUrl,
            height: 100,
          ),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffcbb1fa),
        title: const Text(
          "Text previewer",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(
                width: double.infinity,
                child: TextFormField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: "Enter text",
                    helperText: "Enter some text",
                    border: OutlineInputBorder(),
                    contentPadding:
                    EdgeInsets.symmetric(vertical: 15, horizontal: 12),
                  ),
                  textAlign: TextAlign.left,
                  textAlignVertical: TextAlignVertical.center,
                ),
              ),

              const SizedBox(height: 35),

              Row(
                children: [
                  const Text(
                    "Font size:",
                    style: TextStyle(fontWeight: FontWeight.normal),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _fontSize.toInt().toString(),
                    style: const TextStyle(fontWeight: FontWeight.normal),
                  ),
                  Expanded(
                    child: Slider(
                      value: _fontSize,
                      min: 10,
                      max: 100,
                      activeColor: const Color(0xff5b4881),
                      inactiveColor:
                      const Color(0xff5b4881).withOpacity(0.3),
                      onChanged: (value) {
                        setState(() {
                          _fontSize = value;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Screen2(
                          text: _controller.text,
                          fontSize: _fontSize,
                        ),
                      ),
                    );

                    if (!context.mounted) return;

                    void showRobotDialog(String message) {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          content: buildDialogContent(message),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("OK"),
                            ),
                          ],
                        ),
                      );
                    }

                    if (result == "ok") {
                      showRobotDialog("Cool!");
                    } else if (result == "cancel") {
                      showRobotDialog("Let’s try something else");
                    } else {
                      showRobotDialog("Don't know what to say");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff5b4881),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(150, 48),
                  ),
                  child: const Text("Preview"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
