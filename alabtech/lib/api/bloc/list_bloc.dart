import '../models/list_model.dart';
import '../networking/base_response.dart';
import '../repository/list_repository.dart';

class ListBloc {
  ListRepository? listRepository;

  ListBloc() {
    listRepository = ListRepository();
  }

  Future<BaseResponse?> postList() async {
    BaseResponse? baseResponse = await listRepository!.postList();
    try {
      if (baseResponse.data != null) {
        baseResponse.data = ListModel.fromJson(baseResponse.data);
      }
      return baseResponse;
    }
    catch (e) {
      throw Exception(e);
    }
  }
}