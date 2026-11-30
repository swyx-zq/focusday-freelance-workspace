import 'package:flutter/material.dart';

class TaskDraft {
  const TaskDraft({required this.title, required this.category, required this.minutes});

  final String title;
  final String category;
  final int minutes;
}

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  String _title = '';
  String _category = 'Development';
  int _minutes = 25;
  static const _categories = ['Development', 'Product', 'Planning', 'Wellbeing'];

  void _save() {
    if (_title.trim().isEmpty) return;
    Navigator.of(context).pop(TaskDraft(title: _title, category: _category, minutes: _minutes));
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
        decoration: const BoxDecoration(
          color: Color(0xFFF9FAFD),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Container(width: 38, height: 4, decoration: BoxDecoration(color: const Color(0xFFDADDE6), borderRadius: BorderRadius.circular(4)))),
                const SizedBox(height: 22),
                const Text('Create a task', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: Color(0xFF25283A))),
                const SizedBox(height: 6),
                const Text('Keep it small, make it doable.', style: TextStyle(fontSize: 13, color: Color(0xFF8A8E9D))),
                const SizedBox(height: 20),
                TextField(
                  autofocus: true,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: 'What would you like to finish?',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFE6E8EF))),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFE6E8EF))),
                  ),
                  onChanged: (value) => setState(() => _title = value),
                  onSubmitted: (_) => _save(),
                ),
                const SizedBox(height: 18),
                const Text('CATEGORY', style: TextStyle(fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w800, color: Color(0xFF969AA8))),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _categories.map((category) {
                    final selected = _category == category;
                    return ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      onSelected: (_) => setState(() => _category = category),
                      selectedColor: const Color(0xFFEAE8FF),
                      labelStyle: TextStyle(fontSize: 12, color: selected ? const Color(0xFF5144BD) : const Color(0xFF6D7180), fontWeight: FontWeight.w600),
                      side: BorderSide(color: selected ? const Color(0xFFD6D1FF) : const Color(0xFFE6E8EF)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    const Expanded(child: Text('Focus time', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF464A5A)))),
                    IconButton(onPressed: _minutes > 5 ? () => setState(() => _minutes -= 5) : null, icon: const Icon(Icons.remove_circle_outline_rounded)),
                    Text('$_minutes min', style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF5144BD))),
                    IconButton(onPressed: _minutes < 120 ? () => setState(() => _minutes += 5) : null, icon: const Icon(Icons.add_circle_outline_rounded)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                    onPressed: _save,
                    style: FilledButton.styleFrom(backgroundColor: const Color(0xFF6558D3), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                    child: const Text('Add to my day', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
