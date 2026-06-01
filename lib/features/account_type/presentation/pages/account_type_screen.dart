import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/images.dart';
import 'package:app/core/widgets/animated_entrance.dart';
import '../cubit/account_type_cubit.dart';

class AccountTypeScreen extends StatelessWidget {
  const AccountTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AccountTypeCubit(),
      child: const _AccountTypeView(),
    );
  }
}

class _AccountTypeView extends StatelessWidget {
  const _AccountTypeView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AccountTypeCubit>();

    final roles = [
      (AccountType.teacher, 'مدرس', 'إدارة فصولك بسهولة', AppImages.teacherCharacter),
      (AccountType.student, 'طالب', 'رحلة تعلم ذكية', AppImages.studentCharacter),
      (AccountType.driver, 'سائق', 'توصيل آمن للطلاب', AppImages.driverCharacter),
      (AccountType.parent, 'ولي أمر', 'تابع تقدم أبنائك', AppImages.parentCharacter),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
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
              const SizedBox(height: 8),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 100),
                child: const Center(
                  child: Text(
                    'اختر نوع حسابك',
                    style: TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: AnimatedEntrance(
                  delay: const Duration(milliseconds: 180),
                  child: BlocBuilder<AccountTypeCubit, AccountType?>(
                    builder: (context, selected) {
                      return GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio: 0.78,
                        children: roles.map((role) {
                          final isSelected = selected == role.$1;
                          return GestureDetector(
                            onTap: () => cubit.select(role.$1),
                            child: _RoleCard(
                              title: role.$2,
                              subtitle: role.$3,
                              imagePath: role.$4,
                              isSelected: isSelected,
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 300),
                child: BlocBuilder<AccountTypeCubit, AccountType?>(
                  builder: (context, selected) {
                    return ElevatedButton(
                      onPressed: selected == null
                          ? null
                          : () => context.push(
                                AppRoutes.authMethod,
                                extra: cubit.toApiValue(),
                              ),
                      child: const Text(
                        'التالي',
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final bool isSelected;

  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? AppColors.primary : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? AppColors.primary.withOpacity(0.15)
                : Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  flex: 7,
                  child: Container(
                    width: double.infinity,
                    color: const Color(0xFFEEF0FF),
                    child: Image.asset(imagePath, fit: BoxFit.cover),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Container(
                    width: double.infinity,
                    color: AppColors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 6),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: AppColors.descriptionColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppColors.primary : AppColors.white,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.strokeColor,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: isSelected
                    ? const Icon(Icons.check,
                        color: AppColors.white, size: 14)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
