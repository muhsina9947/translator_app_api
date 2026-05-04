

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Repositary/Api/GetTranslateModel/Get_Translate_Model.dart';
import '../../../Repositary/Api/GetTranslateModelApi/Get_Translate_Model_Api.dart';

part 'get_translate_model_event.dart';
part 'get_translate_model_state.dart';

class GetTranslateModelBloc
    extends Bloc<GetTranslateModelEvent, GetTranslateModelState> {
  GetTranslateModelApi getTranslateModelApi = GetTranslateModelApi();

  GetTranslateModelBloc() : super(GetTranslateModelInitial()) {
    on<FetchGetTranslateEvent>((event, emit) async {
      emit(GetTranslateModelLoading());

      try {
        final result = await getTranslateModelApi.get(
          text: event.text,
          from: event.from,
          to: event.to,
        );

        print("RESULT: ${result.result}");

        emit(GetTranslateModelLoaded(getTranslateModel: result));
      } catch (e) {
        print("ERROR: $e");
        emit(GetTranslateModelError(e.toString()));
      }
    });
  }
}
