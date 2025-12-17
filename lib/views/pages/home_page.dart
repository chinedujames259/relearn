import 'package:flutter/material.dart';
import 'package:relearn/data/constant.dart';
import 'package:relearn/views/pages/course_page.dart';
import 'package:relearn/widget/hero_widget.dart';
import '../../widget/container_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> list = [
      KValue.keyConcepts,
      KValue.basicLayout,
      KValue.cleanUi,
      KValue.fixBugs,
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10.0),
            HeroWidget(title: "Flutter Demo", nextPage: CoursePage()),
            SizedBox(height: 5.0),
            ...List.generate(list.length, (index) {
              return ContainerWidget(
                title: list.elementAt(index),
                description: 'The description of foundation',
              );
            }),
          ],
        ),
      ),
    );
  }
}
