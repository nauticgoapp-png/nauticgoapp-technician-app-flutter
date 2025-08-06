import 'package:technician/logic/cubits/service_history_cubit/service_history_cubit.dart';
import 'package:technician/screen/settings/payment_dispute/payment_disput.dart';
import 'package:technician/utils/export_files.dart';

class ServiceHistoryScreen extends StatelessWidget {
  const ServiceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ServiceHistoryCubit(),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(0.0, 5.0.h),
          child: buildAppBar(
            context: context,
            title: AppString.serviceHistory,
            style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_18,
              fontWeight: FontWeight.w700,
              color: ColorHelper.goldColor,
            ),
          ),
        ),
        body: _buildMainBody(),
      ),
    );
  }

  Widget _buildMainBody() {
    return BlocBuilder<ServiceHistoryCubit, ServiceHistoryState>(
      builder: (context, state) {
        ServiceHistoryCubit cubit = context.read<ServiceHistoryCubit>();

        if (state is ServiceHistoryUpdated) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppString.serviceHistorySub,
                style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_16,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.primaryColor,
                ),
              ),
              vGap(2.0.h),
              Row(children: [
                Flexible(
                  child: CommonButton(
                    onPress: () {
                      context.read<ServiceHistoryCubit>().selectButton(0);
                    },
                    buttonText: 'Completed',
                    bgColor: state.isButtonVal0 ? ColorHelper.whiteColor : ColorHelper.goldColor,
                    buttonTextColor: state.isButtonVal0 ? ColorHelper.emptyGrayColor : ColorHelper.whiteColor,
                  ),
                ),
                hGap(4.0.w),
                Flexible(
                  child: CommonButton(
                    onPress: () {
                      context.read<ServiceHistoryCubit>().selectButton(1);
                    },
                    buttonText: 'Cancelled',
                    bgColor: state.isButtonVal1 ? ColorHelper.whiteColor : ColorHelper.goldColor,
                    buttonTextColor: state.isButtonVal1 ? ColorHelper.emptyGrayColor : ColorHelper.whiteColor,
                  ),
                ),
                hGap(4.0.w),
                Flexible(
                  child: CommonButton(
                    onPress: () {
                      context.read<ServiceHistoryCubit>().selectButton(2);
                    },
                    buttonText: 'Reopened',
                    bgColor: state.isButtonVal2 ? ColorHelper.whiteColor : ColorHelper.goldColor,
                    buttonTextColor: state.isButtonVal2 ? ColorHelper.emptyGrayColor : ColorHelper.whiteColor,
                  ),
                ),
              ]),
              vGap(2.0.h),
              ...List.generate(2, (_) => paymentDisputeCard(
                labelText1: "Vessel Name",
                labelText2: "Amount",
                labelText3: "Sent Date",
                labelText4: "Status",
                labelValue1: "Aegean Pearl",
                labelValue2: "\$305.00",
                labelValue3: "5 July 2025",
                labelValue4: "Disputed",
                id: "Invoice #: INV-8421",
              ).marginOnly(top: 1.0.h, bottom: 1.0.h)),
            ],
          ).paddingAll(DimensHelper.dimens_30);
        }
        return const SizedBox();
      },
    );
  }
}








