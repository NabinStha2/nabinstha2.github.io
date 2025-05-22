part of 'contact_bloc.dart';

abstract class ContactEvent extends Equatable {}

class SubmitContactEvent extends ContactEvent {
  final String? name;
  final String? email;
  final String? subject;
  final String? message;
  SubmitContactEvent({
    this.name,
    this.email,
    this.subject,
    this.message,
  });

  @override
  List<Object?> get props => [
        name,
        email,
        subject,
        message,
      ];
}
