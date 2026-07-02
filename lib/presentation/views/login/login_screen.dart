import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../../widgets/common_widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(builder: (context, constraints) {
          return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppLogo(size: 90, borderRadius: 22),
                        const SizedBox(height: 28),
                        Text(
                          AppStrings.welcomeBack,
                          style: Theme.of(context).textTheme.headlineLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          AppStrings.loginSubtitle,
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 35),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(AppStrings.emailIdOrPhoneNumber),
                        ),

                        const SizedBox(height: 8),

                        TextField(
                          decoration: InputDecoration(
                            hintText: AppStrings.enterRegisteredEmailOrPhoneNo,
                            filled: true,
                            fillColor: Color(0xffF4F4F4),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(AppStrings.password),
                        ),

                        const SizedBox(height: 8),

                        TextField(
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: AppStrings.enterYourPassword,
                            suffixIcon: Icon(Icons.visibility_outlined),
                            filled: true,
                            fillColor: Color(0xffF4F4F4),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(AppStrings.forgotPassword,  style: TextStyle(
                              decoration: TextDecoration.underline,decorationThickness: 1.5,
                              decorationColor: Theme.of(context).colorScheme.primary,
                            ),),
                          ),
                        ),

                        const SizedBox(height: 5),

                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xffD7FF00),
                                  Color(0xff00C41A),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                              ),
                              onPressed: () {},
                              child: const Text(
                                AppStrings.login,
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                  // const Spacer(flex: 45),
                  Flexible(
                    child: CustomPaint(
                      painter: WavePainter(),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 56, 24, 32),
                        child: Consumer<AuthViewModel>(
                          builder: (context, authViewModel, _) {
                            return Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Divider(
                                        color: AppColors.white.withValues(alpha: 0.5),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      child: Text(
                                        AppStrings.orContinueWith,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(color: AppColors.white),
                                      ),
                                    ),
                                    Expanded(
                                      child: Divider(
                                        color: AppColors.white.withValues(alpha: 0.5),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                SocialLoginButton(
                                  label: AppStrings.continueWithGoogle,
                                  isLoading: authViewModel.isLoading,
                                  icon: Image.asset(
                                    AppAssets.googleLogo,
                                    width: 22,
                                    height: 22,
                                  ),
                                  onPressed: () => _handleGoogleSignIn(context),
                                ),
                                if (authViewModel.errorMessage != null) ...[
                                  const SizedBox(height: 16),
                                  Text(
                                    AppStrings.googleSignInFailed,
                                    style: const TextStyle(
                                      color: AppColors.white,
                                      fontSize: 13,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                                const SizedBox(height: 24),
                                SocialLoginButton(
                                  label: AppStrings.continueWithFacebook,
                                  icon: Image.asset(
                                    AppAssets.facebookLogo,
                                    width: 22,
                                    height: 22,
                                  ),
                                  onPressed: () {},
                                ),
                                const SizedBox(height: 25),

                                RichText(
                                  text: TextSpan(
                                    style: TextStyle(color: Colors.white),
                                    children: [
                                      TextSpan(text: AppStrings.dontHaveAnAccount),
                                      TextSpan(
                                        text: AppStrings.signUp,
                                        style: TextStyle(
                                          decoration: TextDecoration.underline,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ));
        }),
      )
    );
  }

  Future<void> _handleGoogleSignIn(BuildContext context) async {
    final authViewModel = context.read<AuthViewModel>();
    await authViewModel.signInWithGoogle();

    if (!context.mounted) return;

    if (authViewModel.status == AuthStatus.authenticated) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    }
  }
}
