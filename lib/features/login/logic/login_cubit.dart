import 'package:doc_tick/core/networking/api_result.dart';
import 'package:doc_tick/features/login/data/models/login_request_body.dart';
import 'package:doc_tick/features/login/data/repos/login_repo.dart';
import 'package:doc_tick/features/login/logic/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _loginRepo;

  LoginCubit({required this._loginRepo}) : super(const LoginState.initial());

  void emitLoginStates(LoginRequestBody loginRequestBody) async {
    emit(const LoginState.loading());
    final response = await _loginRepo.login(loginRequestBody);

    response.when(
      success: (loginRequestBody) {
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
}
