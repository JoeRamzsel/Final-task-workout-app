import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';


class UserState extends Equatable {
final UserEntity? user;
final bool isLoading;
final String? error;


const UserState({
this.user,
this.isLoading = false,
this.error,
});


UserState copyWith({
UserEntity? user,
bool? isLoading,
String? error,
}) {
return UserState(
user: user ?? this.user,
isLoading: isLoading ?? this.isLoading,
error: error,
);
}


@override
List<Object?> get props => [user, isLoading, error];
}