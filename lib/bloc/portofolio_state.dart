import '../models/portofolio_model.dart';

abstract class PortofolioState {}

class PortofolioInitial extends PortofolioState {}

class PortofolioLoading extends PortofolioState {}

class PortofolioLoaded extends PortofolioState {
  final PortofolioData data;
  PortofolioLoaded(this.data);
}

class PortofolioError extends PortofolioState {
  final String message;
  PortofolioError(this.message);
}