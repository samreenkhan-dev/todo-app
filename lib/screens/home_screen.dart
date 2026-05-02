import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_card.dart';
import 'create_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = "";

  @override
  void initState() {
    super.initState();

    // Status Bar transparent setup
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));

    // Initial data fetch
    Future.microtask(() =>
        Provider.of<TaskProvider>(context, listen: false).fetchTasks()
    );
  }

  @override
  Widget build(BuildContext context) {
    // Luxury Rose Palette
    const Color primaryColor = Color(0xffE11D48);
    const Color gradientEnd = Color(0xffFB7185);
    const Color backgroundColor = Color(0xffFFF1F2);
    const Color textColor = Color(0xff4C0519);

    final provider = Provider.of<TaskProvider>(context);

    // Filter logic
    final filteredTasks = provider.tasks
        .where((task) =>
        task.title.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: backgroundColor,
      // ✨ Keyboard khulne par UI ko fix rakhne ke liye
      resizeToAvoidBottomInset: false,

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CreateTaskScreen()),
            ).then((value) => provider.fetchTasks()), // Refresh after return
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [primaryColor, gradientEnd],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.add_rounded, color: Colors.white, size: 26),
                  SizedBox(width: 10),
                  Text(
                    "Launch Task",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // --- Premium Header ---
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 25, 25, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "My Blueprint",
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          color: textColor,
                          letterSpacing: -1,
                        ),
                      ),
                      Text(
                        "Plan. Execute. Conquer.",
                        style: TextStyle(
                          fontSize: 14,
                          color: primaryColor.withOpacity(0.6),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  _buildIconButton(Icons.tune_rounded, primaryColor),
                ],
              ),
            ),

            // --- Premium Search Bar ---
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 20, 25, 25),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.05),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => searchQuery = value),
                  style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xff4C0519)),
                  decoration: InputDecoration(
                    hintText: "Search your goals...",
                    hintStyle: TextStyle(color: Colors.grey.shade400, fontWeight: FontWeight.w400),
                    prefixIcon: const Icon(Icons.search_rounded, color: primaryColor),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Text(
                "Active Pipeline",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xff881337),
                  letterSpacing: 0.5,
                ),
              ),
            ),

            // --- Dynamic Content Area ---
            Expanded(
              child: provider.isLoading
                  ? const Center(child: CircularProgressIndicator(color: primaryColor))
                  : filteredTasks.isEmpty
                  ? _buildEmptyState(primaryColor)
                  : ListView.separated(
                padding: const EdgeInsets.fromLTRB(25, 10, 25, 140),
                itemCount: filteredTasks.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return TaskCard(task: filteredTasks[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildIconButton(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
        ],
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Widget _buildEmptyState(Color primaryColor) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.auto_awesome_motion_outlined,
              size: 80,
              color: primaryColor.withOpacity(0.2),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            "Workspace is clear!",
            style: TextStyle(
              color: Color(0xff4C0519),
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Add a task to start your journey.",
            style: TextStyle(color: Colors.grey, fontSize: 15),
          ),
          const SizedBox(height: 50), // Spacing for FAB
        ],
      ),
    );
  }
}