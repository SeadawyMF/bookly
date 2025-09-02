import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/core/widget/Custom_Buttom.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class BookAction extends StatelessWidget {
  const BookAction({super.key, required this.modelBook});
final BookModel modelBook;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:8 ),
      child: Row(
        children: [
          Expanded(
            child: CustomButtom(
              text: modelBook.volumeInfo.previewLink == null ? "Not Available" : "Free",
              backgroundColor: Colors.white,
              textColor: Colors.black,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
          ),
          Expanded(
            child: CustomButtom(
              onPressed: (){
                launchUrlString(modelBook.volumeInfo.previewLink!);
              },
              text: modelBook.volumeInfo.previewLink == null ? "Not Available" : "Preview",
              backgroundColor: Color(0xffEF8262),
              textColor: Colors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}