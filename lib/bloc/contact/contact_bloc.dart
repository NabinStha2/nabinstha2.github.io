import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:stream_transform/stream_transform.dart';

import '../../app/errors/failures.dart';

part 'contact_event.dart';
part 'contact_state.dart';

const throttleDuration = Duration(milliseconds: 200);

EventTransformer<E> throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  ContactBloc() : super(const ContactState()) {
    on<SubmitContactEvent>(
      _getDrawingDesigns,
      transformer: throttleDroppable(throttleDuration),
    );
  }

  Future<void> _getDrawingDesigns(
      SubmitContactEvent event, Emitter<ContactState> emit) async {
    try {
      emit(
        state.copyWith(
          status: ContactStatus.loading,
          message: "Submitting Contact...",
        ),
      );

      // final response =
      //     await _getDrawingDesignsUseCase.call(event.commonRequestModel);

      // response.fold(
      //   (failure) => emit(
      //     state.copyWith(
      //       status: ContactStatus.failure,
      //       message: failure.message,
      //     ),
      //   ),
      //   (result) => emit(
      //     state.copyWith(
      //       message: "Drawing design fetched successfully",
      //       status: ContactStatus.success,
      //     ),
      //   ),
      // );
    } on ApiFailure catch (e) {
      emit(
        state.copyWith(
          message: e.message,
          status: ContactStatus.failure,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          message: e.toString(),
          status: ContactStatus.failure,
        ),
      );
    }
  }
}
