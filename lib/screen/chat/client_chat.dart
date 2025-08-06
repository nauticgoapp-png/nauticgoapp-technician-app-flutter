import 'package:technician/logic/cubits/chat_cubit/chat_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/text_fiels.dart';

class ClientChatScreen extends StatelessWidget {
  const ClientChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            var cubit = context.read<ChatCubit>();
            return Column(
              children: [
                _buildAppBar(),
                // vGap(3.0.h),
                const Divider(color: ColorHelper.textFieldFillColor),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: DimensHelper.dimens_30),
                    shrinkWrap: true,
                    itemCount: cubit.messages.length,
                    itemBuilder: (context, index) {
                      final message = cubit.messages[index];
                      return Column(
                        children: [
                          message['type'] == 'agent' ? _buildAgentMessage(message['text'] ?? '', context) : _buildUserMessage(message, context),
                          // : _buildUserMessage(message['text'] ?? ""),
                          // const SizedBox(height: 12),
                          vGap(2.0.h),
                        ],
                      );
                    },
                  ),
                ),
                _buildMessageInput(cubit: cubit),
              ],
            );
          },
        ),
      ),
    );
  }

  //----app bar widget----------

  _buildAppBar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const BackButtonWidget(),
            Center(
              child: Text(
                'Client Chat',
                style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_18, fontWeight: FontWeight.w700, color: ColorHelper.goldColor),
              ),
            ),
            const SizedBox(width: DimensHelper.dimens_10),
          ],
        ),
        vGap(2.0.h),
        Text(
          'Chat with John K. – Sea Breeze',
          style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.w400, color: ColorHelper.primaryColor),
        ),
      ],
    ).paddingSymmetric(horizontal: DimensHelper.dimens_30);
  }

//----------agent message widget --------

  Widget _buildAgentMessage(String text, BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
          // Swipe Right
          context.read<ChatCubit>().setReplyMessage(text);
        }
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
              backgroundColor: ColorHelper.goldColor,
              radius: DimensHelper.dimens_18,
              child: customAssetImage(imgName: AppImages.personIcon, bgColor: ColorHelper.whiteColor, height: DimensHelper.dimens_24)),
          hGap(2.0.w),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14, vertical: DimensHelper.dimens_10),
              decoration: const BoxDecoration(
                color: ColorHelper.greenColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(DimensHelper.dimens_20),
                  topLeft: Radius.circular(DimensHelper.dimens_20),
                  bottomRight: Radius.circular(DimensHelper.dimens_20),
                ),
              ),
              child: Text(
                text,
                style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_14,
                  fontWeight: FontWeight.w600,
                  color: ColorHelper.whiteColor,
                ),
              ),
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
    );
  }

  //----------user message widget --------

  Widget _buildUserMessage(Map<String, String> message, BuildContext context) {
    final text = message['text'] ?? '';
    final replyTo = message['replyTo'];

    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
          // Swipe right detected
          context.read<ChatCubit>().setReplyMessage(text);
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (replyTo != null)
                  Container(
                    padding: const EdgeInsets.all(8),
                    margin: const EdgeInsets.only(bottom: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      replyTo,
                      style: AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_12,
                        fontWeight: FontWeight.w400,
                        color: ColorHelper.whiteColor.withOpacity(0.8),
                      ),
                    ),
                  ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14, vertical: DimensHelper.dimens_10),
                  decoration: const BoxDecoration(
                    color: ColorHelper.textFieldFillColor,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(DimensHelper.dimens_20),
                      topLeft: Radius.circular(DimensHelper.dimens_20),
                      bottomLeft: Radius.circular(DimensHelper.dimens_20),
                    ),
                  ),
                  child: Text(
                    text,
                    style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontWeight.w600,
                      color: ColorHelper.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          hGap(2.0.w),
          customAssetImage(imgName: AppImages.technicianIcon, height: 5.0.h),
        ],
      ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
    );
  }

//------send message------

  Widget _buildMessageInput({required ChatCubit cubit}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (cubit.replyingToMessage != null)
          Container(
            padding: const EdgeInsets.all(8),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: ColorHelper.textFieldFillColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(child: Text("Replying to: ${cubit.replyingToMessage}", style: const TextStyle(fontSize: 12))),
                IconButton(
                  icon: const Icon(Icons.close, size: 16),
                  onPressed: () => cubit.clearReply(),
                )
              ],
            ),
          ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20, vertical: DimensHelper.dimens_10),
          decoration: BoxDecoration(
            color: const Color(0xFFF9F9F9),
            border: Border(top: BorderSide(color: Colors.grey.shade300)),
          ),
          margin: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_10),
          child: CommonTextField(
            controller: cubit.messageController,
            hintText: 'Type your message...',
            fillColor: ColorHelper.whiteColor,
            suffixIcon: GestureDetector(
              onTap: () {
                cubit.sendMessage(cubit.messageController.text);
                cubit.messageController.clear();
                cubit.clearReply();
              },
              child: const Icon(Icons.send, color: ColorHelper.goldColor, size: DimensHelper.dimens_26),
            ),
          ),
        )
      ],
    );
  }
}
