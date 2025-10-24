import 'package:extra_class/color_class.dart';
import 'package:flutter/material.dart';

class CustomCurriculumPart extends StatelessWidget {
  CustomCurriculumPart({super.key});

  final List<Map<String, dynamic>> data = [
    // first sem
    {
      "semesterString": "Semester 1 - Foundation Start",
      "color": Color(0xffE6FCE8),
      "firstSemesterData": [
        {"text": "• Alphabets A-Z with Actions & Sounds"},
        {"text": "• Basic Sight Words (100 common words)"},
        {"text": "• Basic Grammar - Noun/Verb introduction"},
        {"text": "• Simple Word Formation (CVC words)"},
        {"text": "• Number Names & Colors in English"},
      ],
    },

    // second sem
    {
      "semesterString": "Semester 2 - Foundation Complete",
      "color": Color(0xffDFEAFD),
      "firstSemesterData": [
        {"text": "• Sentence Building & Structure"},
        {"text": "• Simple Present Tense usage"},
        {"text": "• Picture Description skills"},
        {"text": "• Reading Short Stories aloud"},
        {"text": "• Question Formation (What/Who/Where)"},
      ],
    },

    // 3rd sem
    {
      "semesterString": "Semester 3 - Skill Building Start",
      "color": Color(0xffF0E8FE),
      "firstSemesterData": [
        {"text": "• Complex Sentence Formation"},
        {"text": "• Past & Future Tense mastery"},
        {"text": "• Reading Comprehension practice"},
        {"text": "• Vocabulary Building (300 new words)"},
        {"text": "• Grammar Rules & Practice"},
      ],
    },
    // 4 sem
    {
      "semesterString": "Semester 4 - Skill Building Complete",
      "color": Color(0xffF8E4E4),
      "firstSemesterData": [
        {"text": "• Listening & Speaking improvement"},
        {"text": "• Story Narration techniques"},
        {"text": "• Creative Writing Projects"},
        {"text": "• Group Discussions participation"},
        {"text": "• Reading Fluency development"},
      ],
    },

    //  5 sem
    {
      "semesterString": "Semester 5 - Advanced Start",
      "color": Color(0xffDFEAFD),
      "firstSemesterData": [
        {"text": "• Advanced Grammar Concepts"},
        {"text": "• Essay Writing Techniques"},
        {"text": "• Advanced Vocabulary (500+ words)"},
        {"text": "• Debate & Discussion Skills"},
        {"text": "• Research & Presentation basics"},
      ],
    },
    // 6 sem
    {
      "semesterString": "Semester 6 - Mastery Complete",
      "color": Color(0xffE6FCE8),
      "firstSemesterData": [
        {"text": "• Public Speaking Mastery"},
        {"text": "• Drama & Role Play performance"},
        {"text": "• Interview Skills development"},
        {"text": "• Final Project Presentation"},
        {"text": "• English Proficiency Certification"},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
        itemCount: data.length,
          physics:  BouncingScrollPhysics(),

        shrinkWrap: true,
        itemBuilder: (context, index) {

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(

                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.green, width: 2),
                  color:  data[index]["color"],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      data[index]["semesterString"] ?? "Ashu",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 10),

                    ListView.builder(

                      itemCount: 5 ,
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),

                      itemBuilder: (context, subindex) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: Column(
                            children: [
                              Container(
                                height: 40,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color(0xffF5FEF6),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(
                                    data[index]["firstSemesterData"][subindex]["text"] ?? "Ashu",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          );
        },

    );
  }
}

