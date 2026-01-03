import 'package:flutter/material.dart';
import 'package:to_do_project/util/button.dart';

class CreateNewTaskBox extends StatelessWidget {
  const CreateNewTaskBox({
    super.key,
    required this.ctrTaskName,
    required this.onSave,
    required this.onCancle,
  });

  final TextEditingController ctrTaskName;
  final VoidCallback onSave;
  final VoidCallback onCancle;
  //  final TextEditingController ctrTaskName = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      content: SizedBox(
        height: 110,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: ctrTaskName,
              decoration: InputDecoration(
                hint: Text("Wrtie the name of the new task"),
                border: OutlineInputBorder(),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [
                Button(name: "Save", onPressed: onSave),
                const SizedBox(width: 8),
                Button(name: "Cancle", onPressed: onCancle),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
