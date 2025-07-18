import 'package:technician/utils/export_files.dart';

class ContactCard extends StatelessWidget {
  final String? id;
  final String? request;
  final String? date;
  final String? message;
  final String? status;


  const ContactCard({
    super.key,
    this.id,
    this.request,
    this.date,
    this.message,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: ColorHelper.whiteColor,
          boxShadow: const [
            BoxShadow(
                blurRadius: 4,
                offset: Offset(0.0, 2.0),
                color: ColorHelper.grey300
            )
          ]
      ),

      child: Column(
        children: [

          SizedBox(
            height: 140,
            child: Stack(
              children: [
                Column(
                  children: [
                    vGap(DimensHelper.dimens_8),
                    Row(
                      children: [
                        _buildGridItem(
                          label: 'Request',
                          value: id??'',
                        ),
                        _buildGridItem(
                          label: 'Date Sent',
                          value: date??'',
                        ),
                      ],
                    ),
                    vGap(DimensHelper.dimens_24),
                    Row(
                      children: [
                        _buildGridItem(
                          label: 'Message',
                          value: message??'',
                        ),
                        _buildGridItem(
                          label: 'Status',
                          value: status??'',
                        ),
                      ],
                    ),
                  ],
                ),
                const CrissCrossDivider(
                    size: double.maxFinite,
                    thickness: 1.4,
                    color: ColorHelper.grey200),
              ],
            ),
          ),

        ],
      ),
    );
  }

  Widget _buildGridItem({required String label, required String value}) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_12,
                    fontWeight: FontWeight.w600,
                    color: ColorHelper.greyTitleText)
                ),
                const SizedBox(height: DimensHelper.dimens_4),
                Text(value,
                    overflow: TextOverflow.ellipsis,
                    style:AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_16,
                        fontWeight: FontWeight.w600,
                        color: ColorHelper.primaryColor)),
                // const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(),
        ],
      ).paddingSymmetric(horizontal:  DimensHelper.dimens_20),
    );
  }

}



//------criss cross widget------



class CrissCrossDivider extends StatelessWidget {
  final double size;
  final double thickness;
  final Color color;

  const CrissCrossDivider({
    super.key,
    this.size = 50,
    this.thickness = 1.5,
    this.color = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Horizontal line
          Container(
            width: size,
            height: thickness,
            color: color,
          ),
          // Vertical line
          Container(
            width: thickness,
            height: size,
            color: color,
          ),
        ],
      ),
    );
  }
}