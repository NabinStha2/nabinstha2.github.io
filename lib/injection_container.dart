import 'package:get_it/get_it.dart';
import 'package:my_portfolio/bloc/contact/contact_bloc.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  getIt.registerFactory(() => ContactBloc());
}
