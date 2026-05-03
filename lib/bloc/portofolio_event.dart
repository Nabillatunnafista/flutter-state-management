// lib/bloc/portfolio_event.dart

abstract class PortofolioEvent {}

/// Event untuk memicu pengambilan data dari API
class PortofolioFetchRequested extends PortofolioEvent {}