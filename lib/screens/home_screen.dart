import 'package:flutter/material.dart';
import 'package:quizmore_app/data/data.dart';
import 'package:quizmore_app/screens/category_set_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.orange,
              Colors.yellow.shade200,
            ],
          ),
        ),
        child: SafeArea( // Tambah SafeArea supaya tak kena status bar/notch
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                // --- HEADER SECTION ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Test Your Skills",
                        style: TextStyle(
                          fontSize: 32, // Besarkan sikit
                          fontWeight: FontWeight.w800, // Lebih tebal (Extra Bold)
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Prepare yourself for any test",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // --- CATEGORY GRID ---
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: Data.categories.length,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.8, // Adjust sikit supaya kotak nampak cun sikit
                    mainAxisSpacing: 18,
                    crossAxisSpacing: 18,
                  ),
                  itemBuilder: (context, index) {
                    final category = Data.categories[index];
                    return GestureDetector( // Guna GestureDetector/InkWell
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CategorySetScreen(category: category),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25), // Bulat sikit
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 15,
                              offset: const Offset(0, 8), // Shadow ke bawah
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Wrap Image dengan Container & Padding
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(15, 20, 15, 10),
                                child: Image.asset(
                                  category.image,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: Text(
                                category.name,
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w700, // Font tebal macam QuizScreen
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}