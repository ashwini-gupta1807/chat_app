import 'package:chat_app/app/data/constants/app_colors.dart';
import 'package:chat_app/app/modules/home/views/widgets/chat_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.grey.withAlpha(80),
        extendBody: true,
        appBar: AppBar(
          toolbarHeight: 60.h,
          forceMaterialTransparency: true,
          backgroundColor: Colors.grey.withAlpha(80),
          leadingWidth: 20.w,
          leading: Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Icon(
              Icons.arrow_back_ios,
              size: 20.sp,
              color: AppColors.white,
            ),
          ),
          centerTitle: false,
          title: Row(
            children: [
              CircleAvatar(
                radius: 20.r,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person_3, color: AppColors.white),
              ),
              SizedBox(width: 8.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Gagan Singh",
                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                      fontSize: 16.sp,
                      color: AppColors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    "Local Time 4:52 PM",
                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                      fontSize: 11.sp,
                      color: AppColors.white,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  Text(
                    "Last seen on 6 Jan, 2026",
                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                      fontSize: 13.sp,
                      color: AppColors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            Row(
              children: [
                Icon(Icons.call_outlined, color: AppColors.white),
                SizedBox(width: 10.w),
                Icon(Icons.videocam_outlined, color: AppColors.white),
                SizedBox(width: 10.w),
                GestureDetector(
                  onTap: () {
                    controller.clearChat();
                  },
                  child: Icon(Icons.more_vert, color: AppColors.white),
                ),
                SizedBox(width: 10.w),
              ],
            ),
          ],
        ),
        body: SafeArea(
          child: Container(
            height: 1.sh,
            width: 1.sw,
            decoration: BoxDecoration(
              color: AppColors.black,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25.r),
                topRight: Radius.circular(25.r),
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Obx(
                    () => controller.messageList.isEmpty
                        ? Center(
                            child: Text(
                              "No messages yet!",
                              style: Theme.of(context).textTheme.headlineMedium!
                                  .copyWith(
                                    fontSize: 18.sp,
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          )
                        : ListView.builder(
                            controller: controller.scrollController,
                            shrinkWrap: true,
                            itemCount: controller.messageList.length,
                            itemBuilder: (context, index) {
                              final message = controller.messageList[index];
                              return ChatBubble(message: message);
                            },
                          ),
                  ),
                ),
                SizedBox(height: 10.h),
                Padding(
                  padding: EdgeInsets.only(bottom: 15.h),
                  child: SizedBox(
                    width: 1.sw,
                    height: 40.w,
                    child: Center(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              controller.pickFile();
                            },
                            child: Icon(
                              Icons.attach_file_sharp,
                              size: 24.sp,
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(width: 5.w),
                          Expanded(
                            child: TextField(
                              controller: controller.messageController,
                              textInputAction: TextInputAction.newline,
                              style: Theme.of(context).textTheme.headlineMedium!
                                  .copyWith(
                                    color: Colors.white,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w300,
                                  ),
                              textCapitalization: TextCapitalization.sentences,
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                fillColor: Colors.grey.withAlpha(60),
                                hintText: 'Type here..',
                                hintStyle: Theme.of(context)
                                    .textTheme
                                    .headlineMedium!
                                    .copyWith(
                                      color: Colors.white.withAlpha(100),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.r),
                                  borderSide: BorderSide.none,
                                ),
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    controller.pickVideo();
                                  },
                                  child: Icon(
                                    Icons.video_camera_back_outlined,
                                    size: 24.sp,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isNotEmpty) {
                                  controller.showSendButton(true);
                                } else {
                                  controller.showSendButton(false);
                                }
                              },
                              // onSubmitted: (value) {
                              //   controller.sendText(text: value.trim());
                              //   controller.messageController.clear();
                              // },
                            ),
                          ),
                          SizedBox(width: 10.w),
                          GestureDetector(
                            onTap: () {
                              controller.pickImage();
                            },
                            child: Icon(
                              Icons.photo_camera,
                              size: 24.sp,
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Obx(
                            () => controller.showSendButton.value == false
                                ? Icon(
                                    Icons.mic,
                                    size: 24.sp,
                                    color: Colors.grey,
                                  )
                                : GestureDetector(
                                    onTap: () {
                                      controller.sendText(
                                        text: controller.messageController.text
                                            .trim(),
                                      );
                                      controller.messageController.clear();
                                    },
                                    child: Icon(
                                      Icons.send,
                                      size: 24.sp,
                                      color: AppColors.primary,
                                    ),
                                  ),
                          ),
                          SizedBox(width: 5.w),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
