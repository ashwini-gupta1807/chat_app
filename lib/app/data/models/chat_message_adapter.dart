import 'package:hive/hive.dart';

import 'chat_message.dart';

class ChatMessageAdapter extends TypeAdapter<ChatMessage> {
  @override
  final int typeId = 0;

  @override
  ChatMessage read(BinaryReader reader) {
    return ChatMessage(
      id: reader.readString(),
      content: reader.readString(),
      type: MessageType.values[reader.readInt()],
      timeStamp: DateTime.parse(reader.readString()),
    );
  }

  @override
  void write(BinaryWriter writer, ChatMessage obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.content);
    writer.writeInt(obj.type.index);
    writer.writeString(obj.timeStamp.toIso8601String());
  }
}
