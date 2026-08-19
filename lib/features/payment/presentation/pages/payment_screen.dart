import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/dimensions.dart';
import 'package:app/core/utils/text_styles.dart';
import 'package:app/core/widgets/custom_app_bar.dart';
import 'package:app/core/widgets/jod_currency_widget.dart';
import '../../data/datasources/payment_datasource.dart';
import '../cubit/payment_cubit.dart';
import '../cubit/payment_state.dart';

final _kDummyMethodSelection = PaymentMethodSelection(
  orderId: '',
  amount: 50,
  courseId: '',
  courseTitle: '',
  selectedMethod: PaymentMethod.creditCard,
);

class PaymentScreen extends StatelessWidget {
  final String courseId;
  final String courseTitle;
  final int amount;

  const PaymentScreen({
    super.key,
    required this.courseId,
    required this.courseTitle,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PaymentCubit(PaymentDatasource(ApiService()))
        ..startCheckout(
          courseId: courseId,
          amount: amount,
          courseTitle: courseTitle,
        ),
      child: _PaymentView(courseId: courseId),
    );
  }
}

// ── Root scaffold ─────────────────────────────────────────────────────────────

class _PaymentView extends StatelessWidget {
  final String courseId;
  const _PaymentView({required this.courseId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentCubit, PaymentState>(
      builder: (context, state) {
        final canPop = state is PaymentMethodSelection || state is PaymentCardEntry;
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) return;
            if (state is PaymentCardEntry) {
              context.read<PaymentCubit>().backToMethodSelection();
            } else if (canPop) {
              context.pop();
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.background,
            appBar: _buildAppBar(context, state),
            body: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: child,
              ),
              child: _buildBody(context, state),
            ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget? _buildAppBar(BuildContext context, PaymentState state) {
    final l = S.of(context);
    if (state is PaymentSuccess || state is PaymentFailed || state is PaymentProcessing) {
      return null;
    }
    final title = switch (state) {
      PaymentCardEntry() => l.payment_title_add_card,
      _ => l.payment_title_select_method,
    };
    return CustomAppBar(title: title, showBack: true);
  }

  Widget _buildBody(BuildContext context, PaymentState state) {
    return switch (state) {
      PaymentInitial() || PaymentLoading() => const _LoadingView(),
      PaymentMethodSelection s => _MethodSelectionView(state: s),
      PaymentCardEntry s => _CardEntryView(state: s),
      PaymentProcessing() => const _ProcessingView(),
      PaymentSuccess s => _SuccessView(state: s),
      PaymentFailed s => _FailedView(state: s),
    };
  }
}

// ── Loading ───────────────────────────────────────────────────────────────────

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      child: Skeletonizer(
        enabled: true,
        child: _MethodSelectionView(state: _kDummyMethodSelection),
      ),
    );
  }
}

// ── Processing ────────────────────────────────────────────────────────────────

class _ProcessingView extends StatelessWidget {
  const _ProcessingView();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Center(
      key: const ValueKey('processing'),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: AppColors.primary),
          const SizedBox(height: 24),
          Text(
            l.payment_processing,
            style: monsterMedium(context).copyWith(
              fontSize: Dimensions.fontSize16,
              color: AppColors.descriptionColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Method Selection ──────────────────────────────────────────────────────────

class _MethodSelectionView extends StatelessWidget {
  final PaymentMethodSelection state;
  const _MethodSelectionView({required this.state});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Column(
      key: const ValueKey('method-selection'),
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _AmountCard(amount: state.amount),
                const SizedBox(height: 24),
                Text(
                  l.payment_choose_method_hint,
                  style: monsterMedium(context).copyWith(
                    fontSize: Dimensions.fontSize14,
                    color: AppColors.descriptionColor,
                  ),
                ),
                const SizedBox(height: 12),
                RadioGroup<PaymentMethod>(
                  groupValue: state.selectedMethod,
                  onChanged: (m) {
                    if (m != null) context.read<PaymentCubit>().selectMethod(m);
                  },
                  child: Column(
                    children: [
                      _MethodTile(
                        method: PaymentMethod.creditCard,
                        isSelected: state.selectedMethod == PaymentMethod.creditCard,
                        label: l.payment_method_credit_card,
                        icon: Icons.credit_card_rounded,
                      ),
                      _MethodTile(
                        method: PaymentMethod.mada,
                        isSelected: state.selectedMethod == PaymentMethod.mada,
                        label: l.payment_method_mada,
                        icon: Icons.payment_rounded,
                      ),
                      _MethodTile(
                        method: PaymentMethod.applePay,
                        isSelected: state.selectedMethod == PaymentMethod.applePay,
                        label: l.payment_method_apple_pay,
                        icon: Icons.apple_rounded,
                      ),
                      _MethodTile(
                        method: PaymentMethod.bankTransfer,
                        isSelected: state.selectedMethod == PaymentMethod.bankTransfer,
                        label: l.payment_method_bank_transfer,
                        icon: Icons.account_balance_rounded,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: _PrimaryButton(
            label: l.payment_continue,
            onPressed: () => context.read<PaymentCubit>().proceed(),
          ),
        ),
      ],
    );
  }
}

class _AmountCard extends StatelessWidget {
  final int amount;
  const _AmountCard({required this.amount});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3D5CFF), Color(0xFF6B84FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.payment_total_amount,
            style: monsterRegular(context).copyWith(
              fontSize: Dimensions.fontSize13,
              color: AppColors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 8),
          JodCurrencyWidget(
            amount: amount.toDouble(),
            style: monsterBold(context).copyWith(
              fontSize: 28,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  final PaymentMethod method;
  final bool isSelected;
  final String label;
  final IconData icon;

  const _MethodTile({
    required this.method,
    required this.isSelected,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<PaymentCubit>().selectMethod(method),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.06)
              : AppColors.white,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.strokeColor,
            width: isSelected ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22,
              color: isSelected ? AppColors.primary : AppColors.descriptionColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: monsterMedium(context).copyWith(
                  fontSize: Dimensions.fontSize15,
                  color: isSelected ? AppColors.primary : AppColors.textColor,
                ),
              ),
            ),
            Radio<PaymentMethod>(
              value: method,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              fillColor: WidgetStateProperty.resolveWith((states) =>
                  states.contains(WidgetState.selected)
                      ? AppColors.primary
                      : AppColors.strokeColor),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Card Entry ────────────────────────────────────────────────────────────────

class _CardEntryView extends StatefulWidget {
  final PaymentCardEntry state;
  const _CardEntryView({required this.state});

  @override
  State<_CardEntryView> createState() => _CardEntryViewState();
}

class _CardEntryViewState extends State<_CardEntryView> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _numberCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();
  bool _saveCard = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _numberCtrl.dispose();
    _expiryCtrl.dispose();
    _cvvCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<PaymentCubit>().submitCard(
          orderId: widget.state.orderId,
          amount: widget.state.amount,
          courseId: widget.state.courseId,
          courseTitle: widget.state.courseTitle,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Column(
      key: const ValueKey('card-entry'),
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _CardVisual(
                    name: _nameCtrl.text,
                    number: _numberCtrl.text,
                    expiry: _expiryCtrl.text,
                  ),
                  const SizedBox(height: 28),
                  _PaymentField(
                    controller: _nameCtrl,
                    label: l.payment_card_holder_name,
                    hint: l.payment_card_hint_name,
                    keyboardType: TextInputType.name,
                    onChanged: (_) => setState(() {}),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? l.payment_validation_required : null,
                  ),
                  const SizedBox(height: 14),
                  _PaymentField(
                    controller: _numberCtrl,
                    label: l.payment_card_number,
                    hint: l.payment_card_hint_number,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      _CardNumberFormatter(),
                    ],
                    maxLength: 19,
                    validator: (v) {
                      final digits = v?.replaceAll(' ', '') ?? '';
                      return digits.length != 16 ? l.payment_validation_card_number : null;
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _PaymentField(
                          controller: _expiryCtrl,
                          label: l.payment_card_expiry,
                          hint: l.payment_card_hint_expiry,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            _ExpiryFormatter(),
                          ],
                          maxLength: 5,
                          validator: (v) {
                            final clean = v?.replaceAll('/', '') ?? '';
                            return clean.length < 4 ? l.payment_validation_expiry : null;
                          },
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _PaymentField(
                          controller: _cvvCtrl,
                          label: l.payment_card_cvv,
                          hint: l.payment_card_hint_cvv,
                          keyboardType: TextInputType.number,
                          obscureText: true,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          maxLength: 4,
                          validator: (v) {
                            final len = v?.length ?? 0;
                            return (len < 3 || len > 4) ? l.payment_validation_cvv : null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _SaveCardToggle(
                    value: _saveCard,
                    onChanged: (v) => setState(() => _saveCard = v),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: _PrimaryButton(
            label: l.payment_complete_payment,
            onPressed: _submit,
          ),
        ),
      ],
    );
  }
}

class _CardVisual extends StatelessWidget {
  final String name;
  final String number;
  final String expiry;

  const _CardVisual({
    required this.name,
    required this.number,
    required this.expiry,
  });

  @override
  Widget build(BuildContext context) {
    final displayNumber = number.isEmpty
        ? '•••• •••• •••• ••••'
        : number.padRight(19, '•').substring(0, 19);
    final displayName = name.isEmpty ? 'YOUR NAME' : name.toUpperCase();
    final displayExpiry = expiry.isEmpty ? 'MM/YY' : expiry;

    return Container(
      width: double.infinity,
      height: 200,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3D5CFF), Color(0xFF243099)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.wifi, color: Colors.white54, size: 28),
              _ChipIcon(),
            ],
          ),
          const Spacer(),
          Text(
            displayNumber,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 20,
              color: Colors.white,
              letterSpacing: 2,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CARD HOLDER',
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.white.withValues(alpha: 0.6),
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    displayName,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'EXPIRES',
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.white.withValues(alpha: 0.6),
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    displayExpiry,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChipIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFFFD700),
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Center(
        child: Icon(Icons.sim_card_rounded, size: 18, color: Color(0xFFB8860B)),
      ),
    );
  }
}

class _PaymentField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType keyboardType;
  final bool obscureText;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  const _PaymentField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.keyboardType,
    this.obscureText = false,
    this.inputFormatters,
    this.maxLength,
    this.validator,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: monsterMedium(context).copyWith(
            fontSize: Dimensions.fontSize13,
            color: AppColors.textColor,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          inputFormatters: inputFormatters,
          maxLength: maxLength,
          onChanged: onChanged,
          validator: validator,
          style: monsterRegular(context).copyWith(
            fontSize: Dimensions.fontSize15,
            color: AppColors.textColor,
          ),
          decoration: InputDecoration(
            hintText: hint,
            counterText: '',
            hintStyle: monsterRegular(context).copyWith(
              fontSize: Dimensions.fontSize14,
              color: AppColors.strokeColor,
            ),
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.strokeColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.strokeColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.error, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

class _SaveCardToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SaveCardToggle({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          l.payment_save_card,
          style: monsterMedium(context).copyWith(
            fontSize: Dimensions.fontSize14,
            color: AppColors.textColor,
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.primary,
          activeTrackColor: AppColors.primary.withValues(alpha: 0.4),
        ),
      ],
    );
  }
}

// ── Success ───────────────────────────────────────────────────────────────────

class _SuccessView extends StatelessWidget {
  final PaymentSuccess state;
  const _SuccessView({required this.state});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final date = DateFormat('yyyy/MM/dd').format(DateTime.now());

    return SafeArea(
      key: const ValueKey('success'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const Spacer(),
            // Icon
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: AppColors.success,
                size: 56,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l.payment_success_title,
              style: monsterBold(context).copyWith(
                fontSize: Dimensions.fontSize22,
                color: AppColors.textColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.payment_success_subtitle,
              textAlign: TextAlign.center,
              style: monsterRegular(context).copyWith(
                fontSize: Dimensions.fontSize14,
                color: AppColors.descriptionColor,
              ),
            ),
            const SizedBox(height: 32),
            // Transaction details card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.strokeColor.withValues(alpha: 0.5)),
              ),
              child: Column(
                children: [
                  if (state.orderId.isNotEmpty) ...[
                    _DetailRow(label: l.payment_transaction_id, value: state.orderId),
                    const _Divider(),
                  ],
                  _DetailRow(
                    label: l.payment_amount_paid,
                    valueWidget: JodCurrencyWidget(
                      amount: state.amount.toDouble(),
                      style: monsterSemiBold(context).copyWith(
                        fontSize: Dimensions.fontSize14,
                        color: AppColors.success,
                      ),
                    ),
                  ),
                  const _Divider(),
                  _DetailRow(label: l.payment_date, value: date),
                ],
              ),
            ),
            const Spacer(),
            _PrimaryButton(
              label: l.payment_start_learning,
              onPressed: () {
                // Pop payment screen and navigate to course content
                context.pop();
              },
            ),
            const SizedBox(height: 12),
            _SecondaryButton(
              label: l.payment_back_to_home,
              onPressed: () => context.go(AppRoutes.home),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ── Failed ────────────────────────────────────────────────────────────────────

class _FailedView extends StatelessWidget {
  final PaymentFailed state;
  const _FailedView({required this.state});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);

    return SafeArea(
      key: const ValueKey('failed'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const Spacer(),
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.cancel_rounded,
                color: AppColors.error,
                size: 56,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l.payment_failed_title,
              style: monsterBold(context).copyWith(
                fontSize: Dimensions.fontSize22,
                color: AppColors.textColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.payment_failed_subtitle,
              textAlign: TextAlign.center,
              style: monsterRegular(context).copyWith(
                fontSize: Dimensions.fontSize14,
                color: AppColors.descriptionColor,
              ),
            ),
            const SizedBox(height: 28),
            // Possible reasons
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.error.withValues(alpha: 0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.payment_possible_reasons,
                    style: monsterSemiBold(context).copyWith(
                      fontSize: Dimensions.fontSize14,
                      color: AppColors.error,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...[
                    l.payment_failed_reason1,
                    l.payment_failed_reason2,
                    l.payment_failed_reason3,
                    l.payment_failed_reason4,
                  ].map(
                    (r) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: Icon(
                              Icons.circle,
                              size: 6,
                              color: AppColors.error,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              r,
                              style: monsterRegular(context).copyWith(
                                fontSize: Dimensions.fontSize13,
                                color: AppColors.textColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            _PrimaryButton(
              label: l.payment_retry,
              onPressed: () => context.read<PaymentCubit>().retry(),
            ),
            const SizedBox(height: 12),
            _SecondaryButton(
              label: l.payment_back_to_cart,
              onPressed: () => context.pop(),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => context.push(AppRoutes.support),
              child: Text(
                l.payment_contact_support,
                style: monsterMedium(context).copyWith(
                  fontSize: Dimensions.fontSize14,
                  color: AppColors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ── Shared widgets ────────────────────────────────────────────────────────────

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const _PrimaryButton({required this.label, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: Dimensions.fontSize16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const _SecondaryButton({required this.label, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: Dimensions.fontSize15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String? value;
  final Widget? valueWidget;

  const _DetailRow({required this.label, this.value, this.valueWidget})
      : assert(value != null || valueWidget != null);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: monsterRegular(context).copyWith(
              fontSize: Dimensions.fontSize13,
              color: AppColors.descriptionColor,
            ),
          ),
          valueWidget ??
              Text(
                value!,
                style: monsterSemiBold(context).copyWith(
                  fontSize: Dimensions.fontSize14,
                  color: AppColors.textColor,
                ),
              ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      color: AppColors.strokeColor,
      height: 1,
      thickness: 0.5,
    );
  }
}

// ── Input Formatters ──────────────────────────────────────────────────────────

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(' ', '');
    if (digits.length > 16) return oldValue;
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    final text = buffer.toString();
    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class _ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll('/', '');
    if (digits.length > 4) return oldValue;
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2) buffer.write('/');
      buffer.write(digits[i]);
    }
    final text = buffer.toString();
    return newValue.copyWith(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
