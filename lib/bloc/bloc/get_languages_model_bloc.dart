

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Repositary/Api/GetLanguagesModel/Get_Languages_Model.dart';
import '../../Repositary/Api/GetLanguagesModelapi/Get_Languages_Model_api.dart';

part 'get_languages_model_event.dart';
part 'get_languages_model_state.dart';

class GetLanguagesModelBloc
    extends Bloc<GetLanguagesModelEvent, GetLanguagesModelState> {

  GetLanguagesModelApi getLanguagesModelApi = GetLanguagesModelApi();

  GetLanguagesModelBloc() : super(GetLanguagesModelInitial()) {

    on<FetchGetLanguagesEvent>((event, emit) async {

      emit(GetLanguagesModelLoading());

      try {
        final result = await getLanguagesModelApi.get();

        emit(GetLanguagesModelLoaded(getLanguagesModel: result));

      } catch (e, stacktrace) {
        debugPrint("ERROR: $e");
        debugPrint("STACK: $stacktrace");

        emit(GetLanguagesModelError(e.toString()));
      }
    });
  }
}
















