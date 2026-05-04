

import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

import '../GetTranslateModel/Get_Translate_Model.dart';
import '../api_client.dart';

class GetTranslateModelApi {
  final ApiClient apiClient = ApiClient();

  final String getTranslatemodelapi = "/language/translate/v2";

  Future<GetTranslateModel> get({
    required String text,
    required String from,
    required String to,
  }) async {
    final body = {"q": text, "source": from, "target": to};

    Response response = await apiClient.invokeAPI(
      getTranslatemodelapi,
      "POST",
      body,
    );

    if (kDebugMode) {
      print("SENT TEXT: $text");
      print("FROM: $from → TO: $to");
      print("STATUS: ${response.statusCode}");
      print("RESPONSE: ${response.body}");
    }

    if (response.statusCode == 200) {
      return getTranslateModelFromJson(response.body);
    } else {
      throw Exception("Translation failed");
    }
  }
}
