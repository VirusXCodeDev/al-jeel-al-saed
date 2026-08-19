import 'package:app/features/chat/data/models/chat_room_model.dart';

sealed class RoomListState {}

class RoomListInitial extends RoomListState {}

class RoomListLoading extends RoomListState {}

class RoomListLoaded extends RoomListState {
  final ChatRoomModel? courseRoom;
  final ChatRoomModel? personalRoom;

  RoomListLoaded({this.courseRoom, this.personalRoom});
}

class RoomListError extends RoomListState {
  final String message;
  RoomListError(this.message);
}
