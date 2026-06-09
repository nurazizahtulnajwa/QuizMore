import 'package:flutter/material.dart';

import 'package:quizmore_app/model/model.dart';
import 'package:quizmore_app/screens/quiz_screen.dart';

class CategorySetScreen extends StatelessWidget {
  final Category category;

  const CategorySetScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        height: double.infinity,
        width: MediaQuery.of(context).size.width,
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
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                  height: 35
              ),
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 12),//anjak tepi sikit tak de lah rapat tulisan tu kat screen
                  child: Row(
                    //mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child:Icon(Icons.arrow_back_ios,
                          color: Colors.white, size:20),
                        ),
                      ),
                      SizedBox(
                        width: 15
                      ),
                      Text(
                        "${category.name} Quiz",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
              ),
              SizedBox(height: 10),

              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: category.quizSets.length ,
                  itemBuilder: (context, index){
                  final quizSet = category.quizSets[index];
                  return Padding(
                      padding: EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                builder: (context) =>
                                    QuizScreen(quizSet: quizSet),
                              ));
                          },
                          child: Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.5),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 10,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Icon Bulat Kecik untuk Image
                                Container(
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Image.asset(
                                    category.image,
                                    height: 35,
                                    width: 35,
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: Text(
                                    quizSet.name,
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w600, // Matching font
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                  );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}