part of 'popular_cubit.dart';

@immutable
abstract class PopularState {}

class PopularInitial extends PopularState {}

class PopularLoading extends PopularState {}

class PopularSuccess extends PopularState {
  final List<PopularResponseModel> response;
  PopularSuccess(this.response);
}

class PopularError extends PopularState {
  final String message;
  PopularError(this.message);
}