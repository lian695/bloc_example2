part of 'counter_bloc.dart';

class CounterState extends Equatable {
  bool isLoading = false;
  int count = 0;
  String errorMsg = '';
  CounterState(this.count, this.errorMsg, this.isLoading);

  CounterState copyWith({int? count, String? errorMsg, bool? isLoading}) {
    return CounterState(
      count ?? this.count,
      errorMsg ?? this.errorMsg,
      isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [count, errorMsg, isLoading];
}
