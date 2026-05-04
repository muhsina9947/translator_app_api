
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../GetLanguagesModel/Get_Languages_Model.dart';
import '../api_client.dart';

class GetLanguagesModelApi {
  final ApiClient apiClient = ApiClient();

  final String getlanguagesmodelapi = "/language/translate/v2/languages";

  Future<GetLanguagesModel> get() async {
    Response response = await apiClient.invokeAPI(
      getlanguagesmodelapi,
      'GET',
      {},
    );

    if (kDebugMode) {
      print(response.body);
    }
    return getLanguagesModelFromJson(response.body);
  }
}

 



