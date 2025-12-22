import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';





Widget customDropdown(
    String label,
    List<String> items,
    ValueChanged<String?> onChanged, {
      String? value,
    }) {
  return Padding(
    padding: EdgeInsets.only(bottom: 10.h),
    child: DropdownButtonFormField<String>(
      style: GoogleFonts.inter(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
      value: value,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.inter(fontSize: 14.sp),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          // borderSide: const BorderSide(color: Colors.blue),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
      ),
      items:
      items
          .map(
            (item) => DropdownMenuItem(
          value: item,
          child: Text(
            item,
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      )
          .toList(),
      onChanged: onChanged,
    ),
  );
}



void showSnackBarMsg(BuildContext context, String text, Color color) {
  if (context.mounted) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          backgroundColor: color,
          content: Text(
            text,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
  }
}

Future<bool> myalert(BuildContext context, String message) async {
  bool result =
      await showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.0),
          ),
          content: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(
                  CupertinoIcons.exclamationmark_circle,
                  color: Colors.orange,
                  size: 40,
                ),
                const SizedBox(height: 20),
                Text(
                  message,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pop(false);
                        },
                        child: Container(
                          height: 40.h,
                          decoration: BoxDecoration(
                            color: Colors.black12,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Cancel",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pop(true);
                        },
                        child: Container(
                          height: 40.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                        //    color: Pallette.primarycolor,
                          ),
                          child: Center(
                            child: Text(
                              "Yes",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ) ??
          false;
  return result;
}

// String formatDate(String date) {
//   DateTime dateTime = DateTime.parse(date);
//   String format = DateFormat("dd-MM-yyyy").format(dateTime);
//   return format;
// }
//
// String formatYearToDate(DateTime date) {
//   String format = DateFormat("yyyy-MM-dd").format(date);
//   return format;
// }
//
// Future<File> compressImage(File file) async {
//   final dir = await getTemporaryDirectory();
//   final targetPath = path.join(
//     dir.path,
//     '${DateTime.now().millisecondsSinceEpoch}_${path.basename(file.path)}',
//   );
//
//   final compressedFile = await FlutterImageCompress.compressAndGetFile(
//     file.path,
//     targetPath,
//     quality: 50,
//     minWidth: 1024,
//     minHeight: 1024,
//   );
//
//   if (compressedFile == null) throw Exception("Compression failed");
//   return File(compressedFile.path);
// }
