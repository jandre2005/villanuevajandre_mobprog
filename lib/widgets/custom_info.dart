import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:villanuevajandre_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imagePath,
  });

  final String name;
  final String post;
  final String description;
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: ScreenUtil().setWidth(22),
            backgroundColor: Colors.grey.shade200,
            child: ClipOval(
              child: SizedBox.expand(
                child: _imageOrFallback(
                  imagePath,
                  fallback: const Center(
                    child: Icon(Icons.person, color: Colors.grey),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: ScreenUtil().setSp(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Post: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}

Widget _imageOrFallback(String? path, {required Widget fallback}) {
  if (path == null || path.trim().isEmpty) {
    return fallback;
  }

  final uri = Uri.tryParse(path);
  final ImageProvider<Object> provider =
      uri != null && (uri.scheme == 'http' || uri.scheme == 'https')
      ? NetworkImage(path)
      : AssetImage(path);

  return Image(
    image: provider,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) => fallback,
  );
}
