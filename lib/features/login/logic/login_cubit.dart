import 'package:doc_tick/core/networking/api_result.dart';
import 'package:doc_tick/features/login/data/models/login_request_body.dart';
import 'package:doc_tick/features/login/data/repos/login_repo.dart';
import 'package:doc_tick/features/login/logic/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _loginRepo;

  LoginCubit({required this._loginRepo}) : super(const LoginState.initial());

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void validateThenDoLogin() {
    if (formKey.currentState!.validate()) {
      emitLoginStates(
        LoginRequestBody(
          email: emailController.text.trim(),
          password: passwordController.text,
        ),
      );
    }
  }

  void emitLoginStates(LoginRequestBody loginRequestBody) async {
    emit(const LoginState.loading());
    final response = await _loginRepo.login(loginRequestBody);

    response.when(
      success: (loginResponse) {
        emit(const LoginState.success(true));
      },
      failure: (error) {
        emit(
          LoginState.failed(
            error: error.apiErrorModel.message ?? "there was an error",
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
