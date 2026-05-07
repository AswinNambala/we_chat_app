import 'package:flutter/material.dart';

class WarningDialogBox extends StatefulWidget {
  const WarningDialogBox(
      {super.key,
      required this.title,
      required this.contentText,
      required this.buttonText,
      required this.onPressfunction});
  final String title;
  final String contentText;
  final String buttonText;
  final VoidCallback onPressfunction;

  @override
  State<WarningDialogBox> createState() => _DeleteWarningState();
}

class _DeleteWarningState extends State<WarningDialogBox> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.black.withOpacity(0.4),
        child: Center(
          child: Container(
            height: 300,
            width: 350,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15), color: Colors.white),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Align(
                  alignment: Alignment.topCenter,
                  child: Icon(
                    Icons.warning_amber,
                    color: Colors.red,
                    size: 60,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  widget.title,
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.bodyMedium!.color),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    widget.contentText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 18,
                        color: Theme.of(context).textTheme.bodyMedium!.color),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          fixedSize: const Size(150, 60),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                              color:
                                  Theme.of(context).textTheme.bodyMedium!.color,
                              fontSize: 25),
                        )),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent[700],
                          fixedSize: const Size(150, 60),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: widget.onPressfunction,
                        child: Text(
                          widget.buttonText,
                          style: TextStyle(
                              fontSize: 25,
                              color: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .color),
                        )),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}