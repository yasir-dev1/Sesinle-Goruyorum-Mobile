import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class LayoutView extends StatelessWidget {
  final String title;
  final Widget child;
  const LayoutView({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121820),
      appBar: AppBar(
        backgroundColor: Color(0xFF121820),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          title,
          style: TextStyle(fontSize: 40.sp, fontWeight: FontWeight.bold),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(12.h),
          child: SizedBox.shrink(),
        ),
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.grey,
        elevation: 4,
      ),
      body: child,
      bottomNavigationBar: SizedBox(
        width: double.infinity,
        height: 116.h,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 3.h,
              color: Colors.grey[700],
            ),
            SizedBox(height: 16.h),
            Center(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                width: double.infinity,
                height: 80.h,
                decoration: BoxDecoration(
                  color: Color(0xFF1D3047),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: Color(0xFF4B91E2), width: 2.w),
                ),
                child: Center(
                  child: Text(
                    "Geri Dön",
                    style: TextStyle(
                      fontSize: 28.sp,
                      color: Color(0xFF4B91E2),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
