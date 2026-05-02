import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/task_provider.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _titleController = TextEditingController(); // Ye ab description/title dono ka kaam karega
  String selectedCategory = "General";
  DateTime selectedDate = DateTime.now();

  final List<Map<String, dynamic>> categories = [
    {"name": "Work", "icon": Icons.work_outline},
    {"name": "Personal", "icon": Icons.person_outline},
    {"name": "Shopping", "icon": Icons.shopping_bag_outlined},
    {"name": "General", "icon": Icons.layers_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    // Luxury Rose Palette
    const Color primaryColor = Color(0xffE11D48);
    const Color scaffoldBg = Color(0xffFFF1F2); // Pale Rose Background

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xff4C0519), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Create Task",
          style: TextStyle(color: Color(0xff4C0519), fontWeight: FontWeight.w900, fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // --- Task Input Section ---
              _sectionLabel("Task Description"),
              Container(
                margin: const EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: primaryColor.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))
                  ],
                ),
                child: TextField(
                  controller: _titleController,
                  maxLines: 3,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xff4C0519)),
                  decoration: InputDecoration(
                    hintText: "What are you planning to do?",
                    hintStyle: TextStyle(color: Colors.grey.shade400, fontWeight: FontWeight.w400),
                    contentPadding: const EdgeInsets.all(20),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // --- Category Selection ---
              _sectionLabel("Assign Category"),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: categories.map((cat) {
                  bool isSelected = cat['name'] == selectedCategory;
                  return InkWell(
                    onTap: () => setState(() => selectedCategory = cat['name']),
                    borderRadius: BorderRadius.circular(15),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: isSelected
                            ? [BoxShadow(color: primaryColor.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))]
                            : [],
                        border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade200),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(cat['icon'], size: 18, color: isSelected ? Colors.white : Colors.black87),
                          const SizedBox(width: 8),
                          Text(
                            cat['name'],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),

              // --- Timeline Card ---
              _sectionLabel("Timeline"),
              const SizedBox(height: 12),
              InkWell(
                onTap: _pickDate,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.calendar_month_rounded, color: primaryColor),
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Deadline", style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500)),
                          Text(
                            DateFormat('EEEE, MMM dd').format(selectedDate),
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xff4C0519)),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.chevron_right, color: Colors.grey),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // --- Save Button ---
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: _saveTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Launch Blueprint",
                    style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 0.5),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Text(
      label,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xff881337), letterSpacing: 1.2),
    );
  }

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: ThemeData.light().copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xffE11D48)),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  void _saveTask() {
    if (_titleController.text.isNotEmpty) {
      // ✨ Yahan teeno (3) arguments pass karne hain:
      Provider.of<TaskProvider>(context, listen: false).addTask(
        _titleController.text, // 1. Title/Description
        selectedCategory,      // 2. Category
        selectedDate,          // 3. Date (Jo error solve karega)
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please describe your task first"),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}