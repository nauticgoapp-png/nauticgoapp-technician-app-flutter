import 'package:technician/logic/cubits/setting_cubit/static_cubit/static_page_cubit.dart';
import 'package:technician/utils/export_files.dart';

import 'package:flutter_html/flutter_html.dart';
import '../../../utils/export_files.dart';
 

// class TermsConditionScreen extends StatelessWidget {
//   const TermsConditionScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: PreferredSize(
//             preferredSize: Size(0.0, 5.0.h),
//             child: buildAppBar(context: context,
//               title: AppString.termAndCondition,
//               style: AppTextStyles().nunitoSansTextStyle(
//                   fontSize: FontHelper.size_18,
//                   fontWeight: FontWeight.w700,
//                   color: ColorHelper.goldColor),
//             )),
//
//         body: SafeArea(
//             child: _buildMainBody())
//     );
//   }
//
//
//   //-----MainBody ------
//
// _buildMainBody(){
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(AppString.termConditionSub,
//           style: AppTextStyles().nunitoSansTextStyle(
//               fontSize: FontHelper.size_16,
//               fontWeight: FontWeight.w400,
//               color: ColorHelper.primaryColor),
//         ),
//
//         vGap(2.0.h),
//         Text(AppString.dummyText,
//           style: AppTextStyles().nunitoSansTextStyle(
//               fontSize: FontHelper.size_14,
//               fontWeight: FontWeight.w400,
//               color: ColorHelper.emptyGrayColor),
//         ),
//
//         vGap(2.0.h),
//
//
//       ],
//     ).paddingAll(DimensHelper.dimens_30);
// }
//
//
// }

class TermsConditionScreen extends StatefulWidget {

  const TermsConditionScreen({super.key});

  @override
  State<TermsConditionScreen> createState() => _TermsConditionScreenState();
}

class _TermsConditionScreenState extends State<TermsConditionScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timer) {
      context.read<StaticPageCubit>().fetchStaticPageApi(pageType: 'terms');
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(0.0, 5.0.h),
            child: buildAppBar(context: context,
              title: AppString.termAndCondition,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
            )),
        body: _buildMain()
    );
  }

  //-----main builder-----
  _buildMain() {
    return  SingleChildScrollView(
      child: BlocBuilder<StaticPageCubit, StaticPageState>(
            builder: (context, state) {
              if(state is StaticPageLoading){
                return  fixSizeLoader(color: ColorHelper.primaryColor).paddingOnly(top: 20.0.h);
              }else if(state is StaticPageLoaded){
                return viewHtml(context.read<StaticPageCubit>().contentData??'');
              }
              return const SizedBox();

            },
          ).paddingAll(DimensHelper.dimens_30),
    );
  }


  //---- html parsing -----


  Html viewHtml(String data) {
    return Html(data:data);
  }
}

