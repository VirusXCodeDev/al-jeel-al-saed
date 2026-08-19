import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/animated_entrance.dart';
import 'package:app/core/widgets/auth_logo_header.dart';
import 'package:app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:app/features/auth/data/repositories/auth_repository_impl.dart';
import '../cubit/otp_cubit.dart';
import '../cubit/otp_state.dart';
import 'package:app/core/localizations/generated/l10n.dart';

class OtpScreen extends StatelessWidget {
  final String phoneNumber;
  const OtpScreen({super.key, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OtpCubit(
        AuthRepositoryImpl(AuthRemoteDatasource(ApiService())),
      ),
      child: _OtpView(phoneNumber: phoneNumber),
    );
  }
}

class _OtpView extends StatefulWidget {
  final String phoneNumber;
  const _OtpView({required this.phoneNumber});

  @override
  State<_OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<_OtpView> {
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return BlocListener<OtpCubit, OtpState>(
      listener: (context, state) {
        if (state is OtpVerified) {
          context.go(AppRoutes.roleLoader);
        }
        if (state is OtpResent) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(S.of(context).otp_resent),
              backgroundColor: AppColors.success,
            ),
          );
        }
        if (state is OtpFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                AnimatedEntrance(
                  child: Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_forward_rounded,
                        color: AppColors.textColor,
                      ),
                      onPressed: () => context.pop(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const AnimatedEntrance(
                  delay: Duration(milliseconds: 80),
                  child: AuthLogoHeader(size: 130),
                ),
                const SizedBox(height: 32),
                AnimatedEntrance(
                  delay: const Duration(milliseconds: 160),
                  child: Column(
                    children: [
                      Text(
                        l.otp_title,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l.otp_subtitle(widget.phoneNumber),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 13,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                AnimatedEntrance(
                  delay: const Duration(milliseconds: 250),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (i) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: SizedBox(
                          width: 56,
                          height: 56,
                          child: TextField(
                            controller: _controllers[i],
                            focusNode: _focusNodes[i],
                            maxLength: 1,
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textColor,
                            ),
                            decoration: InputDecoration(
                              counterText: '',
                              filled: true,
                              fillColor: AppColors.fillColor,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                    color: AppColors.strokeColor),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: AppColors.primary,
                                  width: 2,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                    color: AppColors.strokeColor),
                              ),
                            ),
                            onChanged: (v) {
                              if (v.isNotEmpty && i < 3) {
                                _focusNodes[i + 1].requestFocus();
                              } else if (v.isEmpty && i > 0) {
                                _focusNodes[i - 1].requestFocus();
                              }
                              setState(() {});
                            },
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 16),
                AnimatedEntrance(
                  delay: const Duration(milliseconds: 320),
                  child: BlocBuilder<OtpCubit, OtpState>(
                    builder: (context, state) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            l.otp_no_code,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 13,
                              color: AppColors.descriptionColor,
                            ),
                          ),
                          GestureDetector(
                            onTap: state is OtpLoading
                                ? null
                                : () => context
                                    .read<OtpCubit>()
                                    .resendOtp(phoneNumber: widget.phoneNumber),
                            child: Text(
                              l.otp_resend,
                              style: const TextStyle(
                                fontFamily: AppConstants.fontFamily,
                                fontSize: 13,
                                color: AppColors.primary,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 40),
                AnimatedEntrance(
                  delay: const Duration(milliseconds: 380),
                  child: BlocBuilder<OtpCubit, OtpState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: (_otp.length == 4 && state is! OtpLoading)
                            ? () => context.read<OtpCubit>().verifyOtp(
                                  phoneNumber: widget.phoneNumber,
                                  code: _otp,
                                )
                            : null,
                        child: state is OtpLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: AppColors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                l.otp_verify,
                                style: const TextStyle(
                                  fontFamily: AppConstants.fontFamily,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
