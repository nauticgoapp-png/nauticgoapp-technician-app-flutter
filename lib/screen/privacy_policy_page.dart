import 'package:flutter_html/flutter_html.dart';
import 'package:technician/logic/cubits/setting_cubit/static_cubit/static_page_cubit.dart';
import 'package:technician/utils/export_files.dart';

class PrivacyPolicyScreen extends StatefulWidget {

  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timer) {
      context.read<StaticPageCubit>().fetchStaticPageApi(pageType: 'privacy');
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(automaticallyImplyLeading: false, title: const BackButtonWidget(), centerTitle: false),
        body: _buildMain()
    );
  }

  //-----main builder-----
  _buildMain() {
    return ListView(
      children: [

        Text(AppString.privacyPolicy, style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor),),

        BlocBuilder<StaticPageCubit, StaticPageState>(
          builder: (context, state) {
            if(state is StaticPageLoading){
              return  fixSizeLoader(color: ColorHelper.primaryColor, size: 40.0).paddingOnly(top: 20.0.h);
            }else if(state is StaticPageLoaded){
              return viewHtml(context.read<StaticPageCubit>().contentData??'');
            }
            return const SizedBox();

          },
        ),


      ],
    ).paddingAll(DimensHelper.dimens_30);
  }


  //---- html parsing -----

  Html viewHtml(String data) {
    return Html(data:data);
  }
}
