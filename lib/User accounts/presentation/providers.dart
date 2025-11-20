import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../data/datasources/user_remote_data_source.dart';
import '../data/datasources/user_remote_data_source_impl.dart'; 
import '../data/repositories/user_repository_impl.dart';
import '../domain/usecases/log_in.dart';
import '../domain/usecases/sign_up.dart';
import '../domain/usecases/log_out.dart';
import '../domain/usecases/get_current_user.dart';
import './state/user_notifier.dart';
import 'state/user_state.dart';

// DATA SOURCE PROVIDER
final userRemoteDataSourceProvider = Provider<UserRemoteDataSource>((ref) {
return UserRemoteDataSourceImpl(
  firebaseAuth: FirebaseAuth.instance,
  firestore: FirebaseFirestore.instance,
);
});


// REPOSITORY PROVIDER
final userRepositoryProvider = Provider<UserRepositoryImpl>((ref) {
return UserRepositoryImpl(remoteDataSource: ref.read(userRemoteDataSourceProvider));
});


// USECASE PROVIDERS
final loginUserProvider = Provider<LogIn>((ref) {
return LogIn(ref.read(userRepositoryProvider));
});


final registerUserProvider = Provider<SignUp>((ref) {
return SignUp(ref.read(userRepositoryProvider));
});


final logoutUserProvider = Provider<LogOut>((ref) {
return LogOut(ref.read(userRepositoryProvider));
});

final getCurrentUserProvider = Provider<GetCurrentUser>((ref) {
return GetCurrentUser(ref.read(userRepositoryProvider));
});


// STATE NOTIFIER PROVIDER
final userNotifierProvider = StateNotifierProvider<UserNotifier, UserState>((ref) {
return UserNotifier(
loginUser: ref.read(loginUserProvider),
signUpUser: ref.read(registerUserProvider),
logoutUser: ref.read(logoutUserProvider),
getCurrentUser: ref.read(getCurrentUserProvider),
);
});