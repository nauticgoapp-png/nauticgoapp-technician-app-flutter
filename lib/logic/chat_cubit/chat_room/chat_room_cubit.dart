import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
 
part 'chat_room_state.dart';

class ChatRoomCubit extends Cubit<ChatRoomState> {
  ChatRoomCubit() : super(ChatRoomInitial());

  // roomModule({String? roomSid}){
  //   ClientService.chatRoomModule(roomId: roomSid??'').then((dataValue){
  //     emit(ChatRoomOk(dataValue));
  //   }).onError((dataIssue, module){emit(ChatRoomIssue());});
  // }

}
