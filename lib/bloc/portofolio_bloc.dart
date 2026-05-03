import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/portofolio_repository.dart';
import 'portofolio_event.dart';
import 'portofolio_state.dart';

class PortofolioBloc extends Bloc<PortofolioEvent, PortofolioState> {
  final PortofolioRepository repository;

  PortofolioBloc(this.repository) : super(PortofolioInitial()) {
    on<PortofolioFetchRequested>((event, emit) async {
      emit(PortofolioLoading());
      try {
        final data = await repository.fetchPortfolio();
        emit(PortofolioLoaded(data));
      } catch (e) {
        emit(PortofolioError(e.toString()));
      }
    });
  }
}