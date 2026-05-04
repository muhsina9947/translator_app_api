part of 'get_translate_model_bloc.dart';

@immutable
sealed class GetTranslateModelState {}

final class GetTranslateModelInitial extends GetTranslateModelState {}
final class GetTranslateModelLoading extends  GetTranslateModelState {}
class  GetTranslateModelLoaded  extends  GetTranslateModelState {
  final   GetTranslateModel getTranslateModel;
  
   GetTranslateModelLoaded  ({
    required this. getTranslateModel,
   });

}

final class GetTranslateModelError extends  GetTranslateModelState {
  final String message;
  GetTranslateModelError (this.message);

}













