import 'dart:io';

import 'package:chat_app/app/data/constants/app_colors.dart';
import 'package:chat_app/app/data/models/chat_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../data/services/video_thumbnail_util.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message});
  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    switch (message.type) {
      case MessageType.text:
        return Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                padding: EdgeInsets.all(10.spMax),
                constraints: BoxConstraints(maxWidth: 1.sw * 0.5),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: TextBubble(message: message),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  DateFormat(
                    'hh:mm aa',
                  ).format(message.timeStamp).toLowerCase(),
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 5.w),
                Icon(Icons.check, size: 16.sp, color: AppColors.white),
                SizedBox(width: 15.w),
              ],
            ),
          ],
        );
      case MessageType.image:
        return Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                padding: EdgeInsets.all(5.spMax),
                constraints: BoxConstraints(maxWidth: 1.sw * 0.5),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ImageBubble(message: message),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  DateFormat(
                    'hh:mm aa',
                  ).format(message.timeStamp).toLowerCase(),
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 5.w),
                Icon(Icons.check, size: 16.sp, color: AppColors.white),
                SizedBox(width: 15.w),
              ],
            ),
          ],
        );
      case MessageType.video:
        return Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                padding: EdgeInsets.all(5.spMax),
                constraints: BoxConstraints(maxWidth: 1.sw * 0.5),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: VideoBubble(message: message),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  DateFormat(
                    'hh:mm aa',
                  ).format(message.timeStamp).toLowerCase(),
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 5.w),
                Icon(Icons.check, size: 16.sp, color: AppColors.white),
                SizedBox(width: 15.w),
              ],
            ),
          ],
        );
      case MessageType.file:
        return Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                padding: EdgeInsets.all(5.spMax),
                constraints: BoxConstraints(maxWidth: 1.sw * 0.8),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: FileBubble(message: message),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  DateFormat(
                    'hh:mm aa',
                  ).format(message.timeStamp).toLowerCase(),
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 5.w),
                Icon(Icons.check, size: 16.sp, color: AppColors.white),
                SizedBox(width: 15.w),
              ],
            ),
          ],
        );
    }
  }
}

class TextBubble extends StatelessWidget {
  const TextBubble({super.key, required this.message});
  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return Text(
      message.content,
      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
        fontSize: 16.sp,
        color: AppColors.white,
      ),
    );
  }
}

class ImageBubble extends StatelessWidget {
  const ImageBubble({super.key, required this.message});
  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: Image.file(
        File(message.content),
        width: 1.sw * 0.5,
        height: 150.h,
        fit: BoxFit.cover,
      ),
    );
  }
}

class VideoBubble extends StatelessWidget {
  final ChatMessage message;

  const VideoBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: VideoThumbnailUtil.generate(message.content),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return _placeholder();
        }
        return Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                File(snapshot.data!),
                height: 160.h,
                width: 1.sw * 0.5,
                fit: BoxFit.cover,
              ),
            ),
            Icon(Icons.play_circle_fill, size: 48.sp, color: AppColors.black),
          ],
        );
      },
    );
  }

  Widget _placeholder() {
    return Container(
      height: 160.h,
      width: 1.sw * 0.5,
      color: Colors.black12,
      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }
}

class FileBubble extends StatelessWidget {
  final ChatMessage message;

  const FileBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Padding(
        padding: EdgeInsets.all(10.spMax),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon(
            //   _fileIcon(message.content),
            //   size: 32.sp,
            //   color: Colors.blueGrey,
            // ),
            Image.asset(
              _fileIcon(message.content),
              height: 40.h,
              width: 30.w,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                message.content,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(decoration: TextDecoration.underline),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _fileIcon(String name) {
    final ext = name.split('.').last.toLowerCase();

    switch (ext) {
      case 'pdf':
        return 'assets/icons/pdf_icon.png';
      case 'doc':
      case 'docx':
        return 'assets/icons/doc_icon.png';
      case 'xls':
      case 'xlsx':
        return 'assets/icons/xlxs_icon.png';
      default:
        return 'assets/icons/pdf_icon.png';
    }
  }
}
