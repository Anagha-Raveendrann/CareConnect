 import 'package:care_connect/core/constants/app_colors.dart';
import 'package:care_connect/core/constants/app_strings.dart';
import 'package:care_connect/core/widgets/custom_button.dart';
import 'package:care_connect/core/widgets/custom_textformfield.dart';
import 'package:care_connect/features/auth/presentation/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:country_picker/country_picker.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 60),
                          const Text(
                            AppStrings.enterMobileTitle,
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            AppStrings.enterMobileDesc,
                            style: TextStyle(
                              color: AppColors.white54,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 40),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  showCountryPicker(
                                    context: context,
                                    showPhoneCode: true,
                                    onSelect: (country) {
                                      context
                                          .read<AuthProvider>()
                                          .setCountryCode(
                                            "+${country.phoneCode}",
                                          );
                                    },
                                  );
                                },
                                child: Container(
                                  height: 60,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.border),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        "91+",
                                        style: const TextStyle(
                                          color: AppColors.white,
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_drop_down,
                                        color: AppColors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: CustomTextField(
                                  hint: AppStrings.mobileHint,
                                  keyboardType: TextInputType.phone,
                                  onChanged: (value) {
                                    context.read<AuthProvider>().setPhone(
                                      value,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Center(
                            child: CustomButton(
                              text: provider.isLoading
                                  ? "Please wait..."
                                  : "Continue",
                              enabled: provider.isValid && !provider.isLoading,
                              onTap: () => provider.continuePressed(context),
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
