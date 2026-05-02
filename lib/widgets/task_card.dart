import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context, listen: false);

    // --- Modern Color Palette ---
    const Color primaryColor = Color(0xffE11D48);
    final Map<String, Color> categoryColors = {
      "Work": const Color(0xffFF9F43),
      "Personal": const Color(0xff28C76F),
      "Shopping": const Color(0xffEA5455),
      "General": const Color(0xff4B4B4B),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: task.isDone
                ? Colors.black.withOpacity(0.02)
                : primaryColor.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Left Category Indicator
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 5,
              child: Container(
                color: task.isDone
                    ? Colors.grey.shade300
                    : categoryColors[task.category] ?? primaryColor,
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 14, 18),
              child: Column(
                children: [
                  Row(
                    children: [
                      // --- Animated Custom Checkbox ---
                      GestureDetector(
                        onTap: () => provider.toggleTask(task.id),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: task.isDone ? const Color(0xff28C76F) : Colors.transparent,
                            border: Border.all(
                              color: task.isDone ? Colors.transparent : Colors.grey.shade300,
                              width: 2,
                            ),
                          ),
                          child: task.isDone
                              ? const Icon(Icons.check, color: Colors.white, size: 18)
                              : null,
                        ),
                      ),
                      const SizedBox(width: 15),

                      // --- Task Content ---
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              task.title,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                decoration: task.isDone ? TextDecoration.lineThrough : null,
                                color: task.isDone ? Colors.grey : const Color(0xff2D3436),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              task.category,
                              style: TextStyle(
                                fontSize: 12,
                                color: categoryColors[task.category] ?? Colors.grey,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // --- Quick Actions ---
                      _actionBtn(
                        icon: Icons.edit_note_rounded,
                        color: Colors.blue.shade600,
                        onTap: () => _showEditSheet(context, task, provider),
                      ),
                      const SizedBox(width: 8),
                      _actionBtn(
                        icon: Icons.delete_outline_rounded,
                        color: Colors.red.shade400,
                        onTap: () => provider.deleteTask(task.id),
                      ),
                    ],
                  ),

                  const Divider(height: 25, thickness: 0.5),

                  // --- Metadata Row (Date & Status) ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey.shade400),
                          const SizedBox(width: 6),
                          Text(
                            DateFormat('MMM dd, yyyy').format(task.date),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade500,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: task.isDone ? Colors.green.withOpacity(0.1) : primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          task.isDone ? "DONE" : "PENDING",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: task.isDone ? Colors.green : primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- UI Helper: Small Action Buttons ---
  Widget _actionBtn({required IconData icon, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }

  // --- Premium Edit Bottom Sheet ---
  // --- Premium Edit Bottom Sheet (Upgraded) ---
  void _showEditSheet(BuildContext context, Task task, TaskProvider provider) {
    final TextEditingController editController = TextEditingController(text: task.title);
    String tempCategory = task.category;
    DateTime tempDate = task.date; // Date store karne ke liye variable

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // Background transparent for custom design
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
          ),
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              left: 25, right: 25, top: 15
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle Bar
              Center(child: Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(10)))),
              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Modify Focus", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xff4C0519))),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded, color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 20),

              // Description Input
              const Text("Description", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Colors.grey, letterSpacing: 1)),
              const SizedBox(height: 10),
              TextField(
                controller: editController,
                maxLines: 2,
                style: const TextStyle(fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xffFFF1F2).withOpacity(0.5),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.all(15),
                ),
              ),

              const SizedBox(height: 25),

              // Date Update Row
              const Text("Timeline", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Colors.grey, letterSpacing: 1)),
              const SizedBox(height: 10),
              InkWell(
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: tempDate,
                    firstDate: DateTime.now().subtract(const Duration(days: 365)),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (picked != null) setModalState(() => tempDate = picked);
                },
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xffF5F6FA),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today_rounded, size: 20, color: Color(0xffE11D48)),
                      const SizedBox(width: 15),
                      Text(DateFormat('EEEE, MMM dd').format(tempDate), style: const TextStyle(fontWeight: FontWeight.w700)),
                      const Spacer(),
                      const Text("Change", style: TextStyle(color: Color(0xffE11D48), fontWeight: FontWeight.bold, fontSize: 12)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Category Selection
              const Text("Category", style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Colors.grey, letterSpacing: 1)),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ["Work", "Personal", "Shopping", "General"].map((cat) {
                    bool isSelected = tempCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(cat),
                        selected: isSelected,
                        onSelected: (s) => setModalState(() => tempCategory = cat),
                        selectedColor: const Color(0xffE11D48),
                        labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.w600),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 40),

              // Update Button
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffE11D48),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 10,
                    shadowColor: const Color(0xffE11D48).withOpacity(0.4),
                  ),
                  onPressed: () {
                    if (editController.text.isNotEmpty) {
                      // Provider update with Date
                      provider.editTask(
                        task.id,
                        editController.text,
                        newCategory: tempCategory,
                        newDate: tempDate, // Ensure your provider accepts this
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Commit Changes", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1)),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}