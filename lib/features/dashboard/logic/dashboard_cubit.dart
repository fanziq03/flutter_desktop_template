import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:desktop_template/features/dashboard/data/repositories/dashboard_repository.dart';
import 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final DashboardRepository _repository;

  DashboardCubit({DashboardRepository? repository})
      : _repository = repository ?? DashboardRepository(),
        super(const DashboardState()) {
    loadData();
  }

  void loadData() {
    emit(state.copyWith(
      summaryData: _repository.getSummaryData(),
      weeklyStats: _repository.getWeeklyStats(),
      recentActivity: _repository.getRecentActivity(),
    ));
  }
}
