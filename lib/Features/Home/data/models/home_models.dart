import 'package:Bookly/Features/Home/data/models/book_volume.dart';

// تصدير النماذج المستخدمة
export 'package:Bookly/Features/Home/data/models/book_volume.dart';
export 'package:Bookly/Features/Home/data/models/access_info.dart';

// نموذج BookModel هو نفسه BookVolume لكن بتسمية مختلفة
// هذا يساعد في حل مشكلة التوافق
typedef BookModel = BookVolume;
