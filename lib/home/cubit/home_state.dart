part of 'home_cubit.dart';

enum HomeTab {
  todos,
  stats,
}

/// {@template home_state}
/// HomeState class
/// {@endtemplate}
class HomeState extends Equatable {
  /// {@macro home_state}
  const HomeState({this.tab = HomeTab.todos});

  final HomeTab tab;

  @override
  List<Object> get props => [tab];
}
