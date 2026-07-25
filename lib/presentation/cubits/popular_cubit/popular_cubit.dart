import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter_g01/data/requests/popular_request.dart';
import 'package:flutter_g01/domain/models/popular_response_model.dart';
import 'package:meta/meta.dart';

part 'popular_state.dart';

class PopularCubit extends Cubit<PopularState> {
  PopularCubit() : super(PopularInitial());
  ApiService apiService =ApiService();
  Future<void> getPopularPeople() async {
    try {
      emit(PopularLoading());
      final response = await apiService.getPopularPeople();
      log(response.toString());
      emit(PopularSuccess(response));
    } on ApiException catch (e) {
      emit(PopularError(e.message));
    } catch (e) {

      emit(PopularError(e.toString()));
    }
  }
}