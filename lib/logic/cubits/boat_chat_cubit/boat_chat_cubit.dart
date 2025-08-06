import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technician/utils/export_files.dart';
part 'boat_chat_state.dart';

class BoatChatCubit extends Cubit<BoatChatState> {
  BoatChatCubit() : super(BoatChatInitial());

  final TextEditingController messageController = TextEditingController();
  FocusNode messageFocus = FocusNode();


  //-----send message --------
  List<Map<String, String>> messages = [
    {'type': 'agent', 'text': "Hello! I’m your AI assistant. You can ask a question or choose one below.."},
    {'type': 'agent', 'text': "How do I register my vessel?"},
    {'type': 'agent', 'text': "What’s included in the 14-Day Pass?"},
    {'type': 'agent', 'text': "Can I undo an SOS alert?"},
    {'type': 'user', 'text': "Hello to all and all."},
  ];

  void sendMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    messages.add({'type': 'user', 'text': trimmed});
    emit(BoatChatUpdated(messages: List.from(messages)));
  }



  //---------CLOSE-----------
  @override
  Future<void> close() {
    messageController.dispose();
    messageFocus.dispose();
    return super.close();
  }


}
