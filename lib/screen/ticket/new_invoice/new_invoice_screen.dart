import 'package:technician/logic/cubits/new_invoice_cubit/new_invoice_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/text_fiels.dart';

class NewInvoiceScreen extends StatelessWidget {
  const NewInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.newInvoice,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      body: _buildMainBody(),
    );
  }

  Widget _buildMainBody() {
    return  BlocBuilder<NewInvoiceCubit, NewInvoiceState>(
      builder: (context, state) {
        final cubit = context.read<NewInvoiceCubit>();
        // final selected = cubit.value;
        // int selected = 0;
        // if (state is ServiceStatusLoaded) {
        // }
        return SingleChildScrollView(
          child: Form(
            key: cubit.form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.newInvoiceSub,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(2.0.h),


                //------laborHours -----

                Text(
                  AppString.laborHours,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                    controller: cubit.laborHrsController,
                    currentFocus: cubit.laborFocus,
                    nextFocus: cubit.laborRateFocus,
                    hintText: "Enter ${AppString.laborHours}"),

                vGap(2.0.h),
                //------labor rate  -----

                Text(
                  AppString.laborRate,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),

                vGap(1.0.h),
                CommonTextField(
                    controller: cubit.laborRateController,
                    currentFocus: cubit.laborRateFocus,
                    nextFocus: cubit.partNameFocus,
                    hintText: AppString.enterLaborRate),
                vGap(2.0.h),
                //------part name  -----

                Text(
                  AppString.partName,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),
                CommonTextField(
                    controller: cubit.partNameController,
                    currentFocus: cubit.partNameFocus,
                    nextFocus: cubit.partCostFocus,
                    hintText: AppString.enterPartCost),
                vGap(2.0.h),

                //------part cost -----

                Text(
                  AppString.partCost,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                    controller: cubit.partCostController,
                    currentFocus: cubit.partCostFocus,
                    nextFocus: cubit.travelFeeFocus,
                    hintText: AppString.enterPartCost),

                vGap(2.0.h),
                //------travel fee -----

                Text(
                  AppString.travelFee,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                    controller: cubit.travelFeeController,
                    currentFocus: cubit.travelFeeFocus,
                    nextFocus: cubit.vatPerFocus,
                    hintText: AppString.travelFee),


                vGap(2.0.h),
                //------var % -----

                Text(
                  AppString.vat,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                    controller: cubit.vatPerController,
                    currentFocus: cubit.vatPerFocus,
                    nextFocus: cubit.invoiceNoteFocus,
                    hintText: AppString.entreVat),



                vGap(2.0.h),
                //------var % -----

                Text(
                  AppString.invoiceNote,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                  maxLine: 3,
                    controller: cubit.invoiceNoteController,
                    currentFocus: cubit.invoiceNoteFocus,
                    nextFocus: cubit.laborFocus,
                    hintText: AppString.enterInvoiceNote),



                vGap(4.0.h),

                CommonButton(
                  toolTipMessage: AppString.preview,
                  bgColor: ColorHelper.primaryColor,
                  onPress: () => context.pushNamed(RoutePath.invoiceSummeryScreen),
                  buttonText: AppString.preview,
                ),
                vGap(10.0.h),

              ],
            ),
          ),
        );
      },
    ).paddingAll(DimensHelper.dimens_30);
  }
}

