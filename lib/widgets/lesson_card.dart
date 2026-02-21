import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LessonCard extends StatelessWidget {
  final int lessonID;
  const LessonCard({super.key, required this.lessonID});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 132.h,
      decoration: BoxDecoration(
        color: Color(0xFF1E2329),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 80.w,
                    height: 80.h,
                    decoration: BoxDecoration(
                      color: Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Container(
                      child: Icon(
                        [
                          Icons.bolt,
                          Icons.science,
                          Icons.calculate,
                          Icons.biotech,
                          Icons.menu_book,
                        ][lessonID % 5],
                        color: Color(0xFF4B91E2),
                        size: 45.r,
                      ),
                    ),
                  ),
                  SizedBox(width: 24.w),
                  Text(
                    [
                      "Fizik",
                      "Kimya",
                      "Matematik",
                      "Biyoloji",
                      "Edebiyat",
                    ][lessonID % 5],
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: Color(0xFF6B7280),
                size: 30.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
