import 'dart:io';

import 'package:chat_app/app/data/models/chat_message.dart';
import 'package:chat_app/app/data/services/local_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class HomeController extends GetxController {
  final scrollController = ScrollController();
  var messageController = TextEditingController();
  var messageList = <ChatMessage>[].obs;

  var showSendButton = false.obs;

  @override
  void onInit() {
    loadMessages();
    super.onInit();
  }

  void loadMessages() {
    messageList.value = LocalStorage.allMessages();
  }

  void sendText({required String text}) async {
    final message = ChatMessage(
      id: Uuid().v4(),
      content: text,
      type: MessageType.text,
      timeStamp: DateTime.now().toLocal(),
    );

    await LocalStorage.addMessage(message);
    messageList.add(message);
  }

  void sendMedia({required String path, required MessageType type}) async {
    final message = ChatMessage(
      id: Uuid().v4(),
      content: path,
      type: type,
      timeStamp: DateTime.now().toLocal(),
    );

    await LocalStorage.addMessage(message);
    messageList.add(message);
  }

  void clearChat() async {
    await LocalStorage.clearChat();
    messageList.clear();
  }

  Future<void> pickFile() async {
    final pickedFile = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'xlsx'],
    );

    if (pickedFile != null) {
      sendMedia(path: pickedFile.files.single.path!, type: MessageType.file);
    }
  }

  Future<void> pickImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      final path = await saveToLocal(pickedImage);
      sendMedia(path: path, type: MessageType.image);
    }
  }

  Future<void> pickVideo() async {
    final pickedVideo = await ImagePicker().pickVideo(
      source: ImageSource.gallery,
    );

    if (pickedVideo != null) {
      final path = await saveToLocal(pickedVideo);
      sendMedia(path: path, type: MessageType.video);
    }
  }

  Future<String> saveToLocal(XFile file) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = "${dir.path}/${Uuid().v4()}_${file.name}";
    return File(file.path).copy(path).then((value) => value.path);
  }
}
