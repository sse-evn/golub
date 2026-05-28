import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:golub/src/core/gen/assets.gen.dart';
import 'package:golub/src/core/presentation/widgets/buttons/custom_button.dart';
import 'package:golub/src/core/presentation/widgets/dialog/toaster.dart';
import 'package:golub/src/core/presentation/widgets/textfields/custom_textfield.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:golub/src/core/presentation/widgets/other/custom_loading_overlay_widget.dart';
import 'package:golub/src/core/theme/resources.dart';
import 'package:golub/src/feature/app/router/app_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

import 'package:golub/src/feature/auth/cubit/login_cubit.dart';
import 'package:golub/src/core/utils/extensions/context_extension.dart';

@RoutePage()
class LoginPage extends StatefulWidget implements AutoRouteWrapper {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
  
  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(
        authRepository: context.repository.authRepository,
      ),
      child: this,
    );
  }
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final ValueNotifier<bool> _obscureText = ValueNotifier(true);

  String? _passwordError;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _obscureText.dispose();
    super.dispose();
  }


  bool get _checkValid {
    return _usernameController.text.isNotEmpty && _passwordController.text.isNotEmpty;
  }
  
  // bool _validatePassword() {
  //   final password = _passwordController.text;
  //   final error = password.length < 8 ? context.localized.password_length_error : null;
  //   setState(() => _passwordError = error);
  //   return error == null;
  // }

  @override
  Widget build(BuildContext context) {
    return LoaderOverlay(
      overlayColor: AppColors.barrierColor,
      overlayWidgetBuilder: (progress) => const CustomLoadingOverlayWidget(),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          // backgroundColor: AppColors.base100,
          
          /// 
          /// Body
          ///
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SafeArea(
                    child: Column(
                      children: [
                        const Gap(70),
                        


                        Image.asset(
                          Assets.images.png.golubBg.path,
                          width: 130,
                        ),
                               
                        const Gap(20),

                      

                        const Gap(8),
                        CustomTextField(
                          controller: _usernameController,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 15
                          ),
                          keyboardType: TextInputType.name,
                          hintText: 'Имя пользователя',
                          hintStyle: AppTextStyles.fs16w400.copyWith(),
                          textStyle: AppTextStyles.fs16w400,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-Z0-9_]'),
                            ),
                          ],
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          onChanged: (v) {
                            setState(() {});
                          },
                        ),
                                  
                        const Gap(16),
                                  
                        ///
                        /// Пароль
                        /// 
                        const Gap(8),
                        ValueListenableBuilder(
                          valueListenable: _obscureText,
                          builder: (context, value, child) {
                            return CustomTextField(
                              controller: _passwordController,
                              errorText: _passwordError,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 15
                              ),
                              obscureText: _obscureText,
                              hintText: 'Пароль',
                              hintStyle: AppTextStyles.fs16w400.copyWith(),
                              textStyle: AppTextStyles.fs16w400,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                              onChanged: (value) {
                                setState(() {});
                              },
                            );
                          },
                        ),
                        const Gap(24),



                        BlocListener<LoginCubit, LoginState>(
                          listener: (context, state) {
                            state.when(
                              initial:() {}, 
                              loading:() => context.loaderOverlay.show(), 
                              error: (message) {
                                context.loaderOverlay.hide();
                                Toaster.error(context, message: message);
                              },
                              success: (user) {
                                context.loaderOverlay.hide();
                                context.router.push(LauncherRoute());
                              }
                            );
                          },
                          child: CustomButton(
                            onPressed: _checkValid ? () {
                              context.read<LoginCubit>().login(
                                username: _usernameController.text.trim(), 
                                password: _passwordController.text.trim(),
                              );
                            } : null,  
                            style: CustomButtonStyles.mainButtonStyle(context),
                            child: const Text(
                              'Войти',
                              style: AppTextStyles.fs18w600,
                            )
                          ),
                        )


                  
                                  
                   
                      ],
                    ),
                  ),
                ),
              ),

          
            ],
          ), 
        ),
      ),
    );
  }
}
