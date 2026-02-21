import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smobile/views/layout_view.dart';
import 'package:smobile/widgets/lesson_card.dart';

class LessonSelect extends LayoutView {
  LessonSelect({super.key}) : super(title: "Ders Seç", child: _LessonSelect());
}

class _LessonSelect extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
          child: LessonCard(lessonID: index),
        ),
      ),
    );
  }
}
