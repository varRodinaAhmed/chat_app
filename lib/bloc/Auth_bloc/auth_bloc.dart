import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:chat_app/bloc/Auth_bloc/auth_event.dart';
import 'package:chat_app/bloc/Auth_bloc/auth_state.dart';
import 'package:chat_app/main.dart';
import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/services/firebase_services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitialState()) {
    on<LoginEvent>((event, emit) async {
      // Handle login event
      try {
        emit(LogInLoadingState());
        String id = await FirebaseServices.login(event.email, event.password);
        DocumentSnapshot data = await FirebaseServices.getUser(id);
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(id)
            .get();

        user = UserModel.fromJson(data.data(), id);
        emit(LogInSuccessState());
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          print('No user found for that email.');
        } else if (e.code == 'wrong-password') {
          print('Wrong password provided for that user.');
        }
        emit(LogInFailureState(e.code));
      }
    });
    on<SignUpEvent>((event, emit) async {
      // Handle sign up event
      if (event.password == event.confirmPassword) {
        emit(SignUpLoadingState());
        try {
          String id = await FirebaseServices.signup(
            event.email,
            event.password,
          );
          user = UserModel(
            uid: id,
            name: event.name,
            email: event.email,
            profilePic:
                "https://static.vecteezy.com/system/resources/previews/019/896/012/large_2x/female-user-avatar-icon-in-flat-design-style-person-signs-illustration-png.png",
            isOnline: true,
            hasStory: false,
          );
          FirebaseServices.addUser(user!);

          emit(SignUpSuccessState());
        } on FirebaseAuthException catch (e) {
          if (e.code == 'weak-password') {
            log('The password provided is too weak.');
          } else if (e.code == 'email-already-in-use') {
            log('The account already exists for that email.');
          }
          emit(SignUpFailureState(e.code));
        } catch (e) {
          log(e.toString());
          emit(SignUpFailureState(e.toString()));
        }
      } else {
        log('password not identical');
        emit(SignUpFailureState('password not identical'));
      }
    });
  }
}
