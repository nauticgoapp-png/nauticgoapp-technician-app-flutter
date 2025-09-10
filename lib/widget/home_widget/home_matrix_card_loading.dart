import 'package:technician/utils/export_files.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerCardLoader extends StatelessWidget {
  const ShimmerCardLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        shimmerCardLoaderWidget(),
        hGap(10.0.w),
        shimmerCardLoaderWidget()
      ],
    );
  }

}


Widget shimmerCardLoaderWidget() {
  return Flexible(
    child: Container(
      padding: const EdgeInsets.all(DimensHelper.dimens_10),
      width: 50.0.w,
      decoration: BoxDecoration(
        color: ColorHelper.whiteColor,
        borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.14),
            blurRadius: 4.0,
            offset: const Offset(0.0, 0.0),
          ),
        ],
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: DimensHelper.dimens_20,
              width: 30.w,
              color: Colors.grey,
            ),
            vGap(0.5.h),
            Container(
              height: DimensHelper.dimens_20,
              width: 35.w,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    ),
  );
}


Widget shimmerPlaceholder({double height = 16, double width = 100, radius}) {
  return Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius ?? 4),
      ),
    ),
  );
}





buildDataLoadingWidget({int? itemCount, hight, padding}){
  return ListView.separated(
      physics: const BouncingScrollPhysics(),
      itemCount: itemCount ?? 3,
      padding: padding,
      shrinkWrap: true,
      separatorBuilder: (_, __) => vGap(2.0.h),
      itemBuilder: (context, index) => shimmerPlaceholder(
        height: hight ?? 12.0.h
      )
  );
}
