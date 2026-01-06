import 'package:chat_app/app/data/models/chat_message.dart';
import 'package:hive/hive.dart';

class LocalStorage {
  static const String hiveBoxName = 'chat_messages';

  static Future<void> init() async {
    await Hive.openBox<ChatMessage>(hiveBoxName);
  }

  static Box<ChatMessage> get box => Hive.box<ChatMessage>(hiveBoxName);

  static List<ChatMessage> allMessages() => box.values.toList();

  static Future<void> addMessage(ChatMessage message) async {
    await box.add(message);
  }

  static Future<void> clearChat() async {
    await box.clear();
  }
}
