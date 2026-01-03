import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoTile extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  final Function(bool?)? onChanged;
  final Function(BuildContext)? onPressed; // Added 'final' for best practice

  // FIX: Removed "String s, bool bool" from here.
  // Now it only asks for the named parameters.
  const TodoTile({
    super.key,
    required this.taskName,
    required this.taskCompleted,
    required this.onChanged,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25.0, right: 25, top: 25),
      child: Slidable(
        //to see to start form the end or form the begning
        endActionPane: ActionPane(
          motion: StretchMotion(),

          children: [
            SlidableAction(
              borderRadius: BorderRadius.circular(12),
              onPressed: onPressed,
              icon: Icons.delete,
              backgroundColor: Colors.red.shade300,
            ),
          ],
        ),

        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.yellow,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Checkbox(
                value: taskCompleted,
                onChanged: onChanged,
                activeColor: Colors.black, // Optional: Makes checkmark distinct
              ),
              Text(
                taskName,
                style: TextStyle(
                  decoration: taskCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),

              // Spacer(),
              // IconButton(onPressed: onPressed, icon: Icon(Icons.delete)),
            ],
          ),
        ),
      ),
    );
  }
}
