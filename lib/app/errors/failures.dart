import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;
  final int? customCode;
  const Failure(this.message, {this.statusCode, this.customCode});

  @override
  List<Object?> get props => [message, statusCode, customCode];
}

class ApiFailure extends Failure {
  const ApiFailure(super.message, {super.statusCode, super.customCode});
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}
