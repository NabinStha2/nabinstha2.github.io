part of 'contact_bloc.dart';

enum ContactStatus {
  initial,
  loading,
  success,
  failure,
}

class ContactState extends Equatable {
  final String? message;
  final ContactStatus status;

  const ContactState({
    this.message,
    this.status = ContactStatus.initial,
  });

  ContactState copyWith({
    String? message,
    ContactStatus? status,
  }) =>
      ContactState(
        message: message ?? this.message,
        status: status ?? this.status,
      );

  @override
  List<Object?> get props => [
        message,
        status,
      ];
}
