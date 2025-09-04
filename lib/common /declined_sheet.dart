import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:technician/common%20/loading_indicator.dart';
import 'package:technician/config/helper/dimens_helper.dart';
import 'package:technician/config/helper/font_helper.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'package:technician/config/themes/ColorHelper.dart';
import 'package:technician/config/themes/text_stying.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_accept_declined_cubit/ticket_accept_declined_cubit.dart';
import 'package:technician/route/route_paths.dart';
import 'package:technician/utils/app_images.dart';
import 'package:technician/widget/app_buttons.dart';

import 'common_image_widget.dart';

class DeclinedTicketSheet extends StatelessWidget {
  BuildContext context;
  final String? ticketId;
   DeclinedTicketSheet({super.key, this.ticketId, required this.context});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.only(bottom: MediaQuery
          .of(context)
          .viewInsets
          .bottom),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppString.declineJob, style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.bold,
                color: ColorHelper.goldColor)),

            vGap(2.0.h),
            customAssetImage(imgName: AppImages.statusGoldIcon, height: DimensHelper.dimens_100),
            vGap(2.0.h),
            Text(AppString.declinedConfirm,
                textAlign: TextAlign.center,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w700,
                    color: ColorHelper.primaryColor)),
            vGap(1.0.h),

            // Text(AppString.cancelConfirmSub,
            //     textAlign: TextAlign.center,
            //     style: AppTextStyles().nunitoSansTextStyle(
            //         fontSize: FontHelper.size_16,
            //         fontWeight: FontWeight.w400,
            //         color: ColorHelper.greyColor)),
            const Text(
              "",
              style: TextStyle(color: Colors.grey),
            ),
            vGap(4.0.h),
            BlocProvider(
              create: (context) => TicketAcceptDeclinedCubit(),
              child: BlocConsumer<TicketAcceptDeclinedCubit, TicketAcceptDeclinedState>(
                listener: (context, state) {
                  if (state is TicketAcceptDeclinedDone) {
                    Navigator.of(context).pop(true);
                  }
                },
                builder: (context, state) {
                  return CommonButton(
                    bgColor: ColorHelper.whiteColor,
                    borderColor: ColorHelper.goldColor,
                    borderWidth: 1.0,
                    onPress: () {
                      context.read<TicketAcceptDeclinedCubit>().acceptAndDeclinedModule(
                        context: context,
                        id: ticketId,
                        objectValue: {"isDeclined": true},
                      );
                    },
                    child: state is TicketAcceptDeclinedWaiting
                        ? fixSizeLoader(color: ColorHelper.primaryColor)
                        : Text(
                      AppString.yesKeep,
                      style: AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_18,
                        fontWeight: FontWeight.bold,
                        color: ColorHelper.goldColor,
                      ),
                    ),
                  );
                },
              ),
            ),


            vGap(2.0.h),


            CommonButton(
              bgColor: ColorHelper.primaryColor,
              onPress: () => context.pop(),
              buttonText: AppString.noKeep,
            ),


            vGap(2.0.h)
          ],
        ),)
      ,
    );
  }
}