import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/model/chat_model/user_chat_room_model.dart';
import 'package:technician/widget/text_fiels.dart';

import '../../logic/chat_cubit/chat_cubit.dart';
import '../../utils/export_files.dart';

class ClientChatScreen extends StatefulWidget {
  final String? ticketIssue;
  final String? roomId;
  final String? ticketId;
  final String? userId;
  final String? adminId;
  final String? technicianId;

  const ClientChatScreen({
    super.key,
    this.ticketIssue,
    this.roomId,
    this.ticketId,
    this.userId,
    this.adminId,
    this.technicianId,
  });

  @override
  State<ClientChatScreen> createState() => _ClientChatScreenState();
}

class _ClientChatScreenState extends State<ClientChatScreen> {


  final TextEditingController _msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // context.read<ChatCubit>().roomModule(roomSid: '68bae8878464f6fdd59f2868');
    context.read<ChatCubit>().roomModule(roomSid: widget.roomId??'');
  }

  void _sendMessage() {
    if (_msgController.text.trim().isEmpty) return;

    context.read<ChatCubit>().sendMessage(
      widget.roomId ?? '',
      // '68bae8878464f6fdd59f2868',
      _msgController.text.trim(),
    );
    _msgController.clear();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     context.read<ChatCubit>().roomModule(roomSid: widget.roomId ?? '');
  //   });
  // }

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
                vGap(3.0.h),

                // --- Messages List ---

                // --- Messages List ---
                Expanded(
                  child: BlocConsumer<ChatCubit, ChatState>(
                    listener: (context, state) {
                      print("listenerlistener----${state}");
                      if (state is ChatUpdated || state is ChatRoomOk) {
                        _scrollToBottom();
                      }
                    },

                    builder: (context, state) {
                      List<Messages> messageList = [];

                      if (state is ChatRoomOk) {
                        messageList = state.chatRoomModel.data?.messages ?? [];
                      } else if (state is ChatUpdated) {
                        messageList = state.messages;
                      }else if(state is ChatRoomOkWait){
                        return  fixSizeLoader(color: ColorHelper.primaryColor,size: DimensHelper.dimens_40);
                      }

                      if (messageList.isEmpty) {
                        return const Center(child: Text("No messages yet"));
                      }

                      return ListView.builder(
                        controller: _scrollController,
                        itemCount: messageList.length,
                        reverse: false,
                        itemBuilder: (context, index) {
                          final msg = messageList[index];
                          final isMine = msg.senderType == 'user' || msg.senderType == null;
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
                            children: [
                              // --- Technician avatar (left side) ---
                              if (!isMine) ...[
                                CircleAvatar(
                                    backgroundColor: ColorHelper.goldColor,
                                    radius: DimensHelper.dimens_18,
                                    child: customAssetImage(imgName: AppImages.personIcon, bgColor: ColorHelper.whiteColor, height: DimensHelper.dimens_24)),
                                hGap(2.0.w),
                              ],

                              // --- Message Bubble ---
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: DimensHelper.dimens_14,
                                    vertical: DimensHelper.dimens_10,
                                  ),
                                  margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                  decoration: BoxDecoration(
                                    color: isMine
                                        ? ColorHelper.textFieldFillColor
                                        : ColorHelper.greenColor,
                                    borderRadius: BorderRadius.only(
                                      topRight: const Radius.circular(DimensHelper.dimens_20),
                                      topLeft: const Radius.circular(DimensHelper.dimens_20),
                                      bottomRight: Radius.circular(isMine ? 0 : DimensHelper.dimens_20),
                                      bottomLeft: Radius.circular(isMine ? DimensHelper.dimens_20 : 0),
                                    ),
                                  ),
                                  child: Text(
                                    msg.message ?? "",
                                    style: AppTextStyles().nunitoSansTextStyle(
                                      fontSize: FontHelper.size_14,
                                      fontWeight: FontWeight.w600,
                                      color: isMine ? ColorHelper.greenColor : ColorHelper.whiteColor,
                                    ),
                                  ),
                                ),
                              ),

                              // --- User avatar (right side) ---
                              if (isMine) ...[
                                hGap(2.0.w),
                                customAssetImage(imgName: AppImages.technicianIcon, height: 4.5.h),
                              ],
                            ],
                          );

                        },
                      );
                    },
                  ),
                ),

                // --- Input Box ---
                SafeArea(
                  child: Container(
                    // padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    color: Colors.white,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: DimensHelper.dimens_20,
                          vertical: DimensHelper.dimens_10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F9F9),
                        border: Border(top: BorderSide(color: Colors.grey.shade300)),
                      ),
                      child: Row(
                        children: [
                          PopupMenuButton<int>(
                            color: ColorHelper.whiteColor,
                            icon: Image.asset(AppImages.invoiceIcon, height: 5.0.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            itemBuilder: (context) => [
                              // const PopupMenuItem(
                              //   value: 1,
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //     children: [
                              //       Text("Update Invoice"),
                              //       Icon(Icons.chevron_right),
                              //     ],
                              //   ),
                              // ),
                              const PopupMenuItem(
                                value: 2,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("New Invoice"),
                                    Icon(Icons.chevron_right),
                                  ],
                                ),
                              ),
                            ],
                            onSelected: (value) {
                              if (value == 1) {
                                // context.pushNamed(RoutePath.updateInvoiceScreen);
                              } else if (value == 2) {
                                context.pushNamed(RoutePath.newInvoiceScreen, queryParameters: {"ticketSid": widget.ticketId ?? '', 'clientId': widget.userId ?? ''});
                              }
                            },
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                              child: CommonTextField(
                                controller: _msgController,
                                hintText: 'Type your message...',
                                fillColor: ColorHelper.whiteColor,
                                suffixIcon: IconButton(
                                  icon: const Icon(
                                    Icons.send,
                                    color: ColorHelper.goldColor,
                                    // size: DimensHelper.dimens_18,
                                  ),
                                  onPressed: _sendMessage,
                                ),
                              )
                          ),
                        ],
                      ),
                    ),
                  ),
                ),



                // Expanded(
                //   child: AnimationLimiter(
                //     child: state is ChatRoomOkWait
                //         ? fixSizeLoader(color: ColorHelper.primaryColor, size: 40.0)
                //         : ListView.builder(
                //             key: ValueKey(cubit.messages.length),
                //             controller: cubit.scrollController,
                //             physics: const BouncingScrollPhysics(),
                //             shrinkWrap: true,
                //             // reverse: true,
                //             itemCount: cubit.messages.length,
                //             itemBuilder: (context, index) {
                //               final message = cubit.messages[index];
                //               return AnimationConfiguration.staggeredList(
                //                 position: index,
                //                 duration: const Duration(milliseconds: 400),
                //                 child: SlideAnimation(
                //                   verticalOffset: 50.0,
                //                   child: FadeInAnimation(
                //                     child: Column(
                //                       children: [
                //                         message.senderType == 'user'
                //                             // message.senderType == 'technician' || message.senderType == 'system'
                //                             ? _buildAgentMessage(message.message ?? '', context)
                //                             : _buildUserMessage(message, context),
                //                         vGap(2.0.h),
                //                       ],
                //                     ),
                //                   ),
                //                 ),
                //               );
                //             },
                //           ),
                //   ),
                // ),

                // _buildInvoiceWidget(context),

                // --- Input box ---


                // _buildMessageInput(cubit: cubit),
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
          'Chat with - ${widget.ticketIssue ?? ''}',
          style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.w400, color: ColorHelper.primaryColor),
        ),
      ],
    ).paddingSymmetric(horizontal: DimensHelper.dimens_30);
  }

  // _buildAppBar() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const Align(alignment: Alignment.topLeft, child: BackButtonWidget()),
  //       vGap(4.0.h),
  //       Text(
  //         'Chat with User',
  //         style: AppTextStyles().nunitoSansTextStyle(
  //             fontSize: FontHelper.size_18,
  //             fontWeight: FontWeight.w700,
  //             color: ColorHelper.goldColor),
  //       ),
  //       Text(
  //         'Ticket Issue - ${widget.ticketIssue ?? ''}',
  //         style: AppTextStyles().nunitoSansTextStyle(
  //             fontSize: FontHelper.size_16,
  //             fontWeight: FontWeight.w400,
  //             color: ColorHelper.primaryColor),
  //       ),
  //     ],
  //   ).paddingOnly(left: DimensHelper.dimens_30);
  // }

  //----------agent message widget --------
  // Widget _buildAgentMessage(String text, BuildContext context) {
  //   return GestureDetector(
  //     onHorizontalDragEnd: (details) {
  //       if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
  //         context.read<ChatCubit>().setReplyMessage(text);
  //       }
  //     },
  //     child: Row(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         CircleAvatar(
  //             backgroundColor: ColorHelper.goldColor,
  //             radius: DimensHelper.dimens_18,
  //             child: customAssetImage(imgName: AppImages.personIcon, bgColor: ColorHelper.whiteColor, height: DimensHelper.dimens_24)),
  //         hGap(2.0.w),
  //         Flexible(
  //           child: Container(
  //             padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14, vertical: DimensHelper.dimens_10),
  //             decoration: const BoxDecoration(
  //               color: ColorHelper.greenColor,
  //               borderRadius: BorderRadius.only(
  //                 topRight: Radius.circular(DimensHelper.dimens_20),
  //                 topLeft: Radius.circular(DimensHelper.dimens_20),
  //                 bottomRight: Radius.circular(DimensHelper.dimens_20),
  //               ),
  //             ),
  //             child: Text(
  //               text,
  //               style: AppTextStyles().nunitoSansTextStyle(
  //                 fontSize: FontHelper.size_14,
  //                 fontWeight: FontWeight.w600,
  //                 color: ColorHelper.whiteColor,
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
  //   );
  // }

  //----------user message widget --------
  // Widget _buildUserMessage(Messages message, BuildContext context) {
  //   final text = message.message ?? '';
  //   final replyTo = message.replyToMessageId;
  //
  //   return GestureDetector(
  //     onHorizontalDragEnd: (details) {
  //       if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
  //         context.read<ChatCubit>().setReplyMessage(text);
  //       }
  //     },
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.end,
  //       children: [
  //         Flexible(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.end,
  //             children: [
  //               if (replyTo != null)
  //                 Container(
  //                   padding: const EdgeInsets.all(8),
  //                   margin: const EdgeInsets.only(bottom: 4),
  //                   decoration: BoxDecoration(
  //                     color: Colors.white.withOpacity(0.2),
  //                     borderRadius: BorderRadius.circular(8),
  //                   ),
  //                   child: Text(
  //                     "Reply to: $replyTo",
  //                     style: AppTextStyles().nunitoSansTextStyle(
  //                       fontSize: FontHelper.size_12,
  //                       fontWeight: FontWeight.w400,
  //                       color: ColorHelper.whiteColor.withOpacity(0.8),
  //                     ),
  //                   ),
  //                 ),
  //               Container(
  //                 padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14, vertical: DimensHelper.dimens_10),
  //                 decoration: const BoxDecoration(
  //                   color: ColorHelper.textFieldFillColor,
  //                   borderRadius: BorderRadius.only(
  //                     topRight: Radius.circular(DimensHelper.dimens_20),
  //                     topLeft: Radius.circular(DimensHelper.dimens_20),
  //                     bottomLeft: Radius.circular(DimensHelper.dimens_20),
  //                   ),
  //                 ),
  //                 child: Text(
  //                   text,
  //                   style: AppTextStyles().nunitoSansTextStyle(
  //                     fontSize: FontHelper.size_14,
  //                     fontWeight: FontWeight.w600,
  //                     color: ColorHelper.greenColor,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //         hGap(2.0.w),
  //         customAssetImage(imgName: AppImages.technicianIcon, height: 4.5.h),
  //       ],
  //     ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
  //   );
  // }

  //------send message------

  // Widget _buildMessageInput({required ChatCubit cubit}) {
  //   return Column(
  //     mainAxisSize: MainAxisSize.min,
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       if (cubit.replyingToMessage != null)
  //         Container(
  //           padding: const EdgeInsets.all(8),
  //           margin: const EdgeInsets.only(bottom: 8),
  //           decoration: BoxDecoration(
  //             color: ColorHelper.textFieldFillColor,
  //             borderRadius: BorderRadius.circular(8),
  //           ),
  //           child: Row(
  //             children: [
  //               Expanded(child: Text("Replying to: ${cubit.replyingToMessage}", style: const TextStyle(fontSize: 12))),
  //               IconButton(
  //                 icon: const Icon(Icons.close, size: 16),
  //                 onPressed: () => cubit.clearReply(),
  //               )
  //             ],
  //           ),
  //         ),
  //       buildChatInput(context, cubit)
  //     ],
  //   );
  // }

  // Widget _buildMessageInput({required ChatCubit cubit}) {
  //   return Column(
  //     mainAxisSize: MainAxisSize.min,
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       if (cubit.replyingToMessage != null)
  //         Container(
  //           padding: const EdgeInsets.all(8),
  //           margin: const EdgeInsets.only(bottom: 8),
  //           decoration: BoxDecoration(
  //             color: ColorHelper.textFieldFillColor,
  //             borderRadius: BorderRadius.circular(8),
  //           ),
  //           child: Row(
  //             children: [
  //               Expanded(
  //                   child: Text("Replying to: ${cubit.replyingToMessage}",
  //                       style: const TextStyle(fontSize: 12))),
  //               IconButton(
  //                 icon: const Icon(Icons.close, size: 16),
  //                 onPressed: () => cubit.clearReply(),
  //               )
  //             ],
  //           ),
  //         ),
  //       Container(
  //         padding: const EdgeInsets.symmetric(
  //             horizontal: DimensHelper.dimens_20,
  //             vertical: DimensHelper.dimens_10),
  //         decoration: BoxDecoration(
  //           color: const Color(0xFFF9F9F9),
  //           border: Border(top: BorderSide(color: Colors.grey.shade300)),
  //         ),
  //         child: Row(
  //           children: [
  //             Expanded(
  //               child: CommonTextField(
  //                 controller: cubit.messageController,
  //                 hintText: 'Type your message...',
  //                 fillColor: ColorHelper.whiteColor,
  //               ),
  //             ),
  //             hGap(10.0),
  //             BlocBuilder<ChatCubit, ChatState>(
  //               builder: (context, state) {
  //                 final isSending = state is ChatReplyingWait;
  //                 return GestureDetector(
  //                   onTap: isSending
  //                       ? null
  //                       : () {
  //                     cubit.sendMessage(
  //                       text: cubit.messageController.text,
  //                       chatRoomId: widget.roomId ?? '',
  //                       senderType: 'technician',
  //                       senderId: StorageHelper().getUserId(),
  //                     );
  //                   },
  //                   child: CircleAvatar(
  //                     radius: 20,
  //                     backgroundColor: ColorHelper.primaryColor,
  //                     child: isSending
  //                         ? const SizedBox(
  //                       width: 16,
  //                       height: 16,
  //                       child: CircularProgressIndicator(
  //                         strokeWidth: 2,
  //                         valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
  //                       ),
  //                     )
  //                         : const Icon(
  //                       Icons.send,
  //                       color: ColorHelper.whiteColor,
  //                       size: DimensHelper.dimens_18,
  //                     ),
  //                   ),
  //                 );
  //               },
  //             ),

  //           ],
  //         ),
  //       )
  //     ],
  //   );
  // }

  // -------invoice 0--------

  Widget _buildInvoiceWidget(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {},
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          customAssetImage(imgName: AppImages.technicianIcon, height: 4.0.h),
          hGap(2.0.w),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14, vertical: DimensHelper.dimens_10),
              margin: const EdgeInsets.only(bottom: DimensHelper.dimens_20),
              decoration: const BoxDecoration(
                color: ColorHelper.textFieldFillColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(DimensHelper.dimens_20),
                  topLeft: Radius.circular(DimensHelper.dimens_20),
                  bottomRight: Radius.circular(DimensHelper.dimens_20),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    "Invoice ID: INV-0243",
                    style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontWeight.w600,
                      height: 3.0,
                      color: ColorHelper.primaryColor,
                    ),
                  ),
                  const Divider(height: 0.0),
                  Text(
                    "Amount: \$1,250",
                    style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontWeight.bold,
                      height: 3.0,
                      color: ColorHelper.primaryColor,
                    ),
                  ),

                  // CommonButton(
                  //   toolTipMessage: AppString.approvePay,
                  //   bgColor: ColorHelper.goldColor,
                  //   onPress: () => _showConfirmPaySheet(context: context, ticketId: widget.ticketId ?? ''),
                  //   buttonText: AppString.approvePay,
                  // ),

                  // CommonButton(
                  //   toolTipMessage: AppString.rejectText,
                  //   bgColor: ColorHelper.textFieldFillColor,
                  //   onPress: () => showRejectPaySheet(context, sid: widget.ticketId ?? ''),
                  //   buttonText: AppString.rejectText,
                  //   buttonTextColor: ColorHelper.goldColor,
                  // ),
                ],
              ),
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
    );
  }

  // Widget buildChatInput(BuildContext context, ChatCubit cubit) {
  //   return Container(
  //     padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20, vertical: DimensHelper.dimens_10),
  //     decoration: BoxDecoration(
  //       color: const Color(0xFFF9F9F9),
  //       border: Border(top: BorderSide(color: Colors.grey.shade300)),
  //     ),
  //     child: Row(
  //       children: [
  //         PopupMenuButton<int>(
  //           color: ColorHelper.whiteColor,
  //           icon: Image.asset(AppImages.invoiceIcon, height: 5.0.h),
  //           shape: RoundedRectangleBorder(
  //             borderRadius: BorderRadius.circular(12),
  //           ),
  //           itemBuilder: (context) => [
  //             // const PopupMenuItem(
  //             //   value: 1,
  //             //   child: Row(
  //             //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             //     children: [
  //             //       Text("Update Invoice"),
  //             //       Icon(Icons.chevron_right),
  //             //     ],
  //             //   ),
  //             // ),
  //             const PopupMenuItem(
  //               value: 2,
  //               child: Row(
  //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                 children: [
  //                   Text("New Invoice"),
  //                   Icon(Icons.chevron_right),
  //                 ],
  //               ),
  //             ),
  //           ],
  //           onSelected: (value) {
  //             if (value == 1) {
  //               // context.pushNamed(RoutePath.updateInvoiceScreen);
  //             } else if (value == 2) {
  //               context.pushNamed(RoutePath.newInvoiceScreen, queryParameters: {"ticketSid": widget.ticketId ?? '', 'clientId': widget.userId ?? ''});
  //             }
  //           },
  //         ),
  //         const SizedBox(width: 10),
  //         Expanded(
  //           child: CommonTextField(
  //             controller: cubit.messageController,
  //             hintText: 'Type your message...',
  //             fillColor: ColorHelper.whiteColor,
  //             suffixIcon: BlocBuilder<ChatCubit, ChatState>(
  //               builder: (context, state) {
  //                 final isSending = state is ChatReplyingWait;
  //                 return GestureDetector(
  //                   onTap: isSending
  //                       ? null
  //                       : () {
  //                           cubit.sendMessage(
  //                             text: cubit.messageController.text,
  //                             chatRoomId: widget.roomId ?? '',
  //                             senderType: 'technician',
  //                             senderId: StorageHelper().getUserId(),
  //                           );
  //                         },
  //                   child: isSending
  //                       ? const CircularProgressIndicator(
  //                           strokeWidth: 2,
  //                           valueColor: AlwaysStoppedAnimation<Color>(ColorHelper.greenColor),
  //                         ).marginAll(DimensHelper.dimens_10)
  //                       : const Icon(Icons.send, color: ColorHelper.goldColor, size: DimensHelper.dimens_26),
  //                 );
  //               },
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}






//-------confirm payment-----
// void _showConfirmPaySheet({required BuildContext context, String? ticketId}) {
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//     ),
//     builder: (_) => ConfirmPaymentSheet(ticketId: ticketId),
//   );
// }

//------- reject payment ------

// showRejectPaySheet(BuildContext context, {String? sid}) {
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//     builder: (_) => RejectEtsSheet(sid: sid),
//   ).then((res){
//     if(res == true) {
//       // context.read<TicketDetailCubit>().detailModule(sid: sid);
//     }
//   });
// }

// class ClientChatScreen extends StatelessWidget {
//   const ClientChatScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: BlocBuilder<ChatCubit, ChatState>(
//           builder: (context, state) {
//             var cubit = context.read<ChatCubit>();
//             return Column(
//               children: [
//                 _buildAppBar(),
//                 // vGap(3.0.h),
//                 const Divider(color: ColorHelper.textFieldFillColor),
//
//                 Expanded(
//                   child: ListView.builder(
//                     padding: const EdgeInsets.only(top: DimensHelper.dimens_30),
//                     shrinkWrap: true,
//                     itemCount: cubit.messages.length,
//                     itemBuilder: (context, index) {
//                       final message = cubit.messages[index];
//                       return Column(
//                         children: [
//                           message['type'] == 'agent' ? _buildAgentMessage(message['text'] ?? '', context) : _buildUserMessage(message, context),
//                           // : _buildUserMessage(message['text'] ?? ""),
//                           // const SizedBox(height: 12),
//                           vGap(2.0.h),
//                         ],
//                       );
//                     },
//                   ),
//                 ),
//                 _buildMessageInput(cubit: cubit),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   //----app bar widget----------
//
//   _buildAppBar() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const BackButtonWidget(),
//             Center(
//               child: Text(
//                 'Client Chat',
//                 style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_18, fontWeight: FontWeight.w700, color: ColorHelper.goldColor),
//               ),
//             ),
//             const SizedBox(width: DimensHelper.dimens_10),
//           ],
//         ),
//         vGap(2.0.h),
//         Text(
//           'Chat with John K. – Sea Breeze',
//           style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.w400, color: ColorHelper.primaryColor),
//         ),
//       ],
//     ).paddingSymmetric(horizontal: DimensHelper.dimens_30);
//   }
//
// //----------agent message widget --------
//
//   Widget _buildAgentMessage(String text, BuildContext context) {
//     return GestureDetector(
//       onHorizontalDragEnd: (details) {
//         if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
//           // Swipe Right
//           context.read<ChatCubit>().setReplyMessage(text);
//         }
//       },
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           CircleAvatar(
//               backgroundColor: ColorHelper.goldColor,
//               radius: DimensHelper.dimens_18,
//               child: customAssetImage(imgName: AppImages.personIcon, bgColor: ColorHelper.whiteColor, height: DimensHelper.dimens_24)),
//           hGap(2.0.w),
//           Flexible(
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14, vertical: DimensHelper.dimens_10),
//               decoration: const BoxDecoration(
//                 color: ColorHelper.greenColor,
//                 borderRadius: BorderRadius.only(
//                   topRight: Radius.circular(DimensHelper.dimens_20),
//                   topLeft: Radius.circular(DimensHelper.dimens_20),
//                   bottomRight: Radius.circular(DimensHelper.dimens_20),
//                 ),
//               ),
//               child: Text(
//                 text,
//                 style: AppTextStyles().nunitoSansTextStyle(
//                   fontSize: FontHelper.size_14,
//                   fontWeight: FontWeight.w600,
//                   color: ColorHelper.whiteColor,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
//     );
//   }
//
//   //----------user message widget --------
//
//   Widget _buildUserMessage(Map<String, String> message, BuildContext context) {
//     final text = message['text'] ?? '';
//     final replyTo = message['replyTo'];
//
//     return GestureDetector(
//       onHorizontalDragEnd: (details) {
//         if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
//           // Swipe right detected
//           context.read<ChatCubit>().setReplyMessage(text);
//         }
//       },
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           Flexible(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 if (replyTo != null)
//                   Container(
//                     padding: const EdgeInsets.all(8),
//                     margin: const EdgeInsets.only(bottom: 4),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Text(
//                       replyTo,
//                       style: AppTextStyles().nunitoSansTextStyle(
//                         fontSize: FontHelper.size_12,
//                         fontWeight: FontWeight.w400,
//                         color: ColorHelper.whiteColor.withOpacity(0.8),
//                       ),
//                     ),
//                   ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14, vertical: DimensHelper.dimens_10),
//                   decoration: const BoxDecoration(
//                     color: ColorHelper.textFieldFillColor,
//                     borderRadius: BorderRadius.only(
//                       topRight: Radius.circular(DimensHelper.dimens_20),
//                       topLeft: Radius.circular(DimensHelper.dimens_20),
//                       bottomLeft: Radius.circular(DimensHelper.dimens_20),
//                     ),
//                   ),
//                   child: Text(
//                     text,
//                     style: AppTextStyles().nunitoSansTextStyle(
//                       fontSize: FontHelper.size_14,
//                       fontWeight: FontWeight.w600,
//                       color: ColorHelper.primaryColor,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           hGap(2.0.w),
//           customAssetImage(imgName: AppImages.technicianIcon, height: 5.0.h),
//         ],
//       ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
//     );
//   }
//
// //------send message------
//
//   Widget _buildMessageInput({required ChatCubit cubit}) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (cubit.replyingToMessage != null)
//           Container(
//             padding: const EdgeInsets.all(8),
//             margin: const EdgeInsets.only(bottom: 8),
//             decoration: BoxDecoration(
//               color: ColorHelper.textFieldFillColor,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Row(
//               children: [
//                 Expanded(child: Text("Replying to: ${cubit.replyingToMessage}", style: const TextStyle(fontSize: 12))),
//                 IconButton(
//                   icon: const Icon(Icons.close, size: 16),
//                   onPressed: () => cubit.clearReply(),
//                 )
//               ],
//             ),
//           ),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_20, vertical: DimensHelper.dimens_10),
//           decoration: BoxDecoration(
//             color: const Color(0xFFF9F9F9),
//             border: Border(top: BorderSide(color: Colors.grey.shade300)),
//           ),
//           margin: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_10),
//           child: CommonTextField(
//             controller: cubit.messageController,
//             hintText: 'Type your message...',
//             fillColor: ColorHelper.whiteColor,
//             suffixIcon: GestureDetector(
//               onTap: () {
//                 cubit.sendMessage(cubit.messageController.text);
//                 cubit.messageController.clear();
//                 cubit.clearReply();
//               },
//               child: const Icon(Icons.send, color: ColorHelper.goldColor, size: DimensHelper.dimens_26),
//             ),
//           ),
//         )
//       ],
//     );
//   }
// }
