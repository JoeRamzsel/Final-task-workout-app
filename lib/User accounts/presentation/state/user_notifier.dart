import 'package:flutter_riverpod/legacy.dart';
import '../../domain/usecases/log_in.dart';
import '../../domain/usecases/log_out.dart';
import '../../domain/usecases/sign_up.dart';
import '../../domain/usecases/get_current_user.dart';
import '../../domain/entities/user_entity.dart';
import 'user_state.dart';

class UserNotifier extends StateNotifier<UserState> {
  final LogIn loginUser;
  final SignUp signUpUser;
  final LogOut logoutUser;
  final GetCurrentUser getCurrentUser;

UserNotifier({
  required this.loginUser,
  required this.signUpUser,
  required this.logoutUser,
  required this.getCurrentUser,
}) : super(const UserState());


Future<void> login({required String email, required String password}) async {
state = state.copyWith(isLoading: true, error: null);


final result = await loginUser(email: email, password: password);


result.fold(
(failure) => state = state.copyWith(isLoading: false, error: failure.message),
(user) => state = state.copyWith(user: user, isLoading: false),
);
}

Future<void> register({
required String email,
required String password,
required String name,
required String role,
}) async {
state = state.copyWith(isLoading: true, error: null);


final result = await signUpUser(
email: email,
password: password,
role: UserRole.values.firstWhere((e) => e.toString().split('.').last == role),
);

result.fold(
(failure) => state = state.copyWith(isLoading: false, error: failure.message),
(user) => state = state.copyWith(user: user, isLoading: false),
);
}

Future<void> loadCurrentUser() async {
state = state.copyWith(isLoading: true);


final result = await getCurrentUser();
result.fold(
(failure) => state = state.copyWith(isLoading: false, error: failure.message),
(UserEntity? user) => state = state.copyWith(user: user, isLoading: false),
);
}


Future<void> logout() async {
    state = state.copyWith(isLoading: true);


    final result = await logoutUser();


result.fold(
    (failure) => state = state.copyWith(isLoading: false, error: failure.message),
    (_) => state = const UserState(),
);
}
}
