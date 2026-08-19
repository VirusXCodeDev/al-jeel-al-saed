import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_error.dart';
import 'package:app/features/chat/data/models/chat_room_model.dart';
import 'package:app/features/chat/data/repositories/chat_repository.dart';
import 'room_list_state.dart';

class RoomListCubit extends Cubit<RoomListState> {
  final ChatRepository _repo;
  final String courseId;

  RoomListCubit(this._repo, {required this.courseId})
      : super(RoomListInitial());

  Future<void> loadRooms() async {
    emit(RoomListLoading());
    try {
      final rooms = await _repo.getCourseRooms(courseId);
      ChatRoomModel? courseRoom;
      ChatRoomModel? personalRoom;
      for (final r in rooms) {
        if (r.type == ChatRoomType.course) courseRoom = r;
        if (r.type == ChatRoomType.personal) personalRoom = r;
      }
      emit(RoomListLoaded(courseRoom: courseRoom, personalRoom: personalRoom));
    } catch (e) {
      emit(RoomListError(ApiError.messageFrom(e)));
    }
  }
}
