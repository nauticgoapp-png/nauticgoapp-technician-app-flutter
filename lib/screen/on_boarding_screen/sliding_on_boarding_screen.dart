import 'package:technician/logic/cubits/on_boarding_slider_cubit.dart';
import 'package:technician/logic/cubits/on_boarding_slider_state.dart';
import 'package:technician/utils/export_files.dart';
class SlidingOnBoardingScreen extends StatelessWidget {
  const SlidingOnBoardingScreen({super.key});


  @override
  Widget build(BuildContext context) {
    // int index = 0;
    return BlocProvider(
      create: (_) => OnBoardingCubit(),
      child: BlocBuilder<OnBoardingCubit, OnBoardingState>(
        builder: (context, state) {
          final cubit = context.read<OnBoardingCubit>();
          return Scaffold(
            body: SafeArea(
              // backgroundColor: ColorHelper.whiteColor,
              // appBar: buildAppBar(context: context),
              child: Column(
                children: [
                  Align(
                      alignment: Alignment.centerLeft,
                      child: BackButtonWidget(
                        onPress: (){},
                      ).paddingAll(DimensHelper.dimens_30)),

                  // vGap(4.0.h),

                  Expanded(
                    child: PageView(
                      physics: const BouncingScrollPhysics(),
                      controller: cubit.pageController,
                      onPageChanged: (int index) => cubit.changePage(index),
                      children: List.generate(3, (index) => _buildPage(context, index)),
                    ),
                  ),
                ],
              )
                  // .paddingAll(DimensHelper.dimens_30),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPage(BuildContext context, int index) {
    final cubit = context.read<OnBoardingCubit>();
    final List<String> titles = [
      AppString.slidingTitle1,
      AppString.slidingTitle2,
      AppString.slidingTitle3,
    ];
    final List<String> subtitles = [
      AppString.slidingSub1,
      AppString.slidingSub2,
      AppString.slidingSub3,
    ];
    final List<String> images = [
      AppImages.slide1,
      AppImages.slide2,
      AppImages.slide3,
    ];
    final List<String> bottomTexts = [
      AppString.slidingBottomText1,
      AppString.slidingBottomText2,
      AppString.slidingBottomText3,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              // vGap(4.h),
              // _buildPageIndicator(context),
              vGap(2.h),
              Image.asset(
                images[index],
                // width: 75.0.w,
                // height: 85.0.w,
                // fit: BoxFit.fill,
              ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
              vGap(2.h),
              _buildPageIndicator(context),
              vGap(2.h),
            ],
          ),
        ),
        _buildBottomPart(
          context: context,
          nextButtonText: AppString.next,
          skipButtonText: 'Skip',
          title : titles[index],
          subText:  subtitles[index],
          index: index,
          // bottomTexts[index],
          onPressed:() {
            // currentPage = index;
            if (index < 2) {
              cubit.goToNextPage();
            } else {
              context.pushNamed(RoutePath.loginScreen);
            }
          },
            skipOnPressed: () => cubit.goSkipPage()
        ),
      ],
    );
  }

  Widget _buildPageIndicator(BuildContext context) {
    final currentPage = context.watch<OnBoardingCubit>().state.currentPage;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Container(
          width: 3.w,
          height: 3.w,
          margin: EdgeInsets.symmetric(horizontal: 1.w),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: currentPage == index
                ? ColorHelper.primaryColor
                : ColorHelper.greyIndicatorColor,
          ),
        );
      }),
    );
  }

  Widget _buildBottomPart({
    required BuildContext context,
    required String nextButtonText,
    required String skipButtonText,
    required String title,
    required String subText,
    required VoidCallback onPressed,
    required VoidCallback skipOnPressed,
    required index,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        vGap(2.0.h),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: DimensHelper.dimens_20,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
        Text(
          subText,
          textAlign: TextAlign.center,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: DimensHelper.dimens_16,
            fontWeight: FontWeight.w400,
            color: ColorHelper.primaryColor,
          ),
        ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
        vGap(10.0.h),
        index == 2 ?  CommonButton(
          bgColor: ColorHelper.primaryColor,
          onPress: onPressed,
          buttonText: nextButtonText,
        ).paddingSymmetric(horizontal: DimensHelper.dimens_30) :
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: CommonButton(
                bgColor: ColorHelper.whiteColor,
                onPress: skipOnPressed,
                buttonText: skipButtonText,
                buttonTextColor: ColorHelper.goldColor,
              ),
            ),
            hGap(8.0.w),
            Flexible(
              child: CommonButton(
                bgColor: ColorHelper.primaryColor,
                onPress: onPressed,
                buttonText: nextButtonText,
              ),
            ),
          ],
        ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
      ],
    );
        // .paddingSymmetric(horizontal: DimensHelper.dimens_20);
  }
}







