import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase/feature/chats/cubit/message_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  Future<void> sendMessage({
    required String receiverId,
    required String message,
  }) async {
    var currentUserId = FirebaseAuth.instance.currentUser!.uid;

    MessageModel messageModel = MessageModel(
      senderId: currentUserId,
      receiverId: receiverId,
      message: message,
      dateTime: DateTime.now().toString(),
    );

    List<String> ids = [currentUserId, receiverId];
    ids.sort();
    String chatRoomId = ids.join("_");

    await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatRoomId)
        .collection('messages')
        .add(messageModel.toMap());
  }

  void getMessages({required String receiverId}) {
    var currentUserId = FirebaseAuth.instance.currentUser!.uid;
    List<String> ids = [currentUserId, receiverId];
    ids.sort();
    String chatRoomId = ids.join("_");

    FirebaseFirestore.instance
        .collection('chats')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('dateTime', descending: false)
        .snapshots()
        .listen((event) {
          List<MessageModel> messagesList = event.docs
              .map((e) => MessageModel.fromJson(e.data()))
              .toList();
          emit(ChatSuccess(messages: messagesList));
        });
  }
}
