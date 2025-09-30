 import 'package:technician/logic/cubits/service_status_cubit/update_service_status/update_service_ticket_cubit.dart';
import 'package:technician/model/setting_model/contact_support_model.dart';
 import 'package:technician/route/route_export_file.dart';
import 'package:technician/screen/invoice/invoice_detail_screen.dart';
import 'package:technician/screen/ticket/new_invoice/navigate_to_location.dart';
import 'package:technician/screen/ticket/service_status/service_status_screen.dart';
import 'package:technician/screen/ticket/ticket_detail/ticket_detail_view.dart';
 import '../logic/update_chat_cubit/chat_cubit.dart';
import '../screen/invoice/payment_status.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RoutePath.splash,
  navigatorKey: navigatorKey,
  routes: [
    /// 🌊 Splash Screen - Start of App
    GoRoute(
      path: RoutePath.splash,
      name: RoutePath.splash,
      builder: (context, state) => const SplashScreen(),
    ),



    /// 👇 Sliding Onboarding Screen (Full screen)
    GoRoute(
      path: RoutePath.slidingOnBoardingScreen,
      name: RoutePath.slidingOnBoardingScreen,
      pageBuilder: (context, state) => RouterTransitionFactory.getTransitionPage(
        context: context,
        state: state,
        child: const SlidingOnBoardingScreen(),
        type: 'slideBottom',
      ),
    ),

    GoRoute(
      path: RoutePath.loginScreen,
      name: RoutePath.loginScreen,
      pageBuilder: (context, state) => RouterTransitionFactory.getTransitionPage(
        context: context,
        state: state,
        child: BlocProvider(
          create: (context) => LoginCubit(),
          child: const LoginScreen(),
        ),
        type: 'slideBottom',
      ),
    ),



    GoRoute(
      path: RoutePath.forgotScreen,
      name: RoutePath.forgotScreen,
      pageBuilder: (context, state) => RouterTransitionFactory.getTransitionPage(
        context: context,
        state: state,
        child: const ForgotScreen(),
        type: 'slideBottom',
      ),
    ),

    GoRoute(
      path: RoutePath.verificationEmailScreen,
      name: RoutePath.verificationEmailScreen,
      pageBuilder: (context, state) {
        final email = state.uri.queryParameters['email'];
        final type = state.uri.queryParameters['type'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: VerificationEmailScreen(email: email, type: type),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.recoverPasswordScreen,
      name: RoutePath.recoverPasswordScreen,
      pageBuilder: (context, state) {
        final email = state.uri.queryParameters['email'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: RecoverPasswordScreen(email: email),
          type: 'slideBottom',
        );
      },
    ),




    GoRoute(
      path: RoutePath.ticketViewDetail,
      name: RoutePath.ticketViewDetail,
      pageBuilder: (context, state) {
        final ticketId = state.uri.queryParameters['ticketId'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => TicketDetailCubit(),
            child: TicketViewDetail(ticketId: ticketId),
          ),
          type: 'slideBottom',
        );
      },
    ),
    GoRoute(
      path: RoutePath.acceptDeclinedJobScreen,
      name: RoutePath.acceptDeclinedJobScreen,
      pageBuilder: (context, state) {
        final ticketId = state.uri.queryParameters['ticketId'];
        final ticketStatus = state.uri.queryParameters['ticketStatus'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => TicketDetailCubit()),
              BlocProvider(create: (context) => TicketAcceptDeclinedCubit()),
            ],
            child: AcceptDeclinedJobScreen(ticketId: ticketId),
          ),
          type: 'slideBottom',
        );
      },
    ),

    GoRoute(
      path: RoutePath.serviceStatusScreen,
      name: RoutePath.serviceStatusScreen,
      pageBuilder: (context, state) {
        final ticketId = state.uri.queryParameters['ticketId'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => ServiceStatusCubit(),
              ),
              BlocProvider(
                create: (context) => UploadStatusCubit(),
              ),
            ],
            child: ServiceStatusScreen(ticketId: ticketId),
          ),
          type: 'slideBottom',
        );
      },
    ),

    GoRoute(
      path: RoutePath.newInvoiceScreen,
      name: RoutePath.newInvoiceScreen,
      pageBuilder: (context, state) {
        final ticketSid = state.uri.queryParameters['ticketSid'] ?? '';
        final clientId = state.uri.queryParameters['clientId'] ?? '';
        final roomId = state.uri.queryParameters['roomId'] ?? '';
        final invoiceId = state.uri.queryParameters['invoiceId'];
        final messageId = state.uri.queryParameters['messageId'];

        // Prefill fields
        final laborHours = state.uri.queryParameters['laborHours'];
        final laborRate = state.uri.queryParameters['laborRate'];
        final partName = state.uri.queryParameters['partName'];
        final partCost = state.uri.queryParameters['partCost'];
        final travelFee = state.uri.queryParameters['travelFee'];
        final vat = state.uri.queryParameters['vat'];
        final invoiceNotes = state.uri.queryParameters['invoiceNotes'];

        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => UpdateInvoiceCubit(),
            child: NewInvoiceScreen(
              ticketSid: ticketSid,
              clientId: clientId,
              roomId: roomId,
              invoiceId: invoiceId,
              messageId: messageId,
              laborHours: laborHours,
              laborRate: laborRate,
              partName: partName,
              partCost: partCost,
              travelFee: travelFee,
              vat: vat,
              invoiceNotes: invoiceNotes,
            ),
          ),
          type: 'slideBottom',
        );
      },
    ),

    // GoRoute(
    //   path: RoutePath.newInvoiceScreen,
    //   name: RoutePath.newInvoiceScreen,
    //   pageBuilder: (context, state) {
    //     final ticketSid = state.uri.queryParameters['ticketSid'];
    //     final clientId = state.uri.queryParameters['clientId'];
    //     final roomId = state.uri.queryParameters['roomId'];
    //     return RouterTransitionFactory.getTransitionPage(
    //       context: context,
    //       state: state,
    //       child: BlocProvider(
    //         create: (context) => UpdateInvoiceCubit(),
    //         child: NewInvoiceScreen(ticketSid: ticketSid ?? '', clientId: clientId ?? '', roomId: roomId ?? ''),
    //       ),
    //       type: 'slideBottom',
    //     );
    //   },
    // ),

    GoRoute(
      path: RoutePath.invoiceSummeryScreen,
      name: RoutePath.invoiceSummeryScreen,
      pageBuilder: (context, state) {
        final labor = state.uri.queryParameters['labor'];
        final part = state.uri.queryParameters['part'];
        final travel = state.uri.queryParameters['travel'];
        final vat = state.uri.queryParameters['vat'];
        final total = state.uri.queryParameters['total'];

        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: InvoiceSummeryScreen(
            total: total,
            labour: labor,
            part: part,
            travel: travel,
            vat: vat,
          ),
          type: 'slideBottom',
        );
      },
    ),

    GoRoute(
      path: RoutePath.navigateToLocationScreen,
      name: RoutePath.navigateToLocationScreen,
      pageBuilder: (context, state) {
        final screenType = state.uri.queryParameters['screenType'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: NavigateToLocationScreen(screenType: screenType),
          type: 'slideBottom',
        );
      },
    ),

    GoRoute(
      path: RoutePath.invoiceViewDetail,
      name: RoutePath.invoiceViewDetail,
      pageBuilder: (context, state) {
        final ticketId = state.uri.queryParameters['ticketId'];
        final invoiceId = state.uri.queryParameters['invoiceId'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => InvoiceDetailCubit()..detailSummaryModule(invoiceId: invoiceId ?? ''),
            child: InvoiceViewDetail(sId: invoiceId),
          ),
          type: 'slideBottom',
        );
      },
    ),

    GoRoute(
      path: RoutePath.paymentStatus,
      name: RoutePath.paymentStatus,
      pageBuilder: (context, state) {
        final invoiceId = state.uri.queryParameters['invoiceId'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => InvoiceDetailCubit(),
            child: PaymentStatus(invoiceId: invoiceId ?? ''),
          ),
          type: 'slideBottom',
        );
      },
    ),

    GoRoute(
      path: RoutePath.clientChatScreen,
      name: RoutePath.clientChatScreen,
      pageBuilder: (context, state) {
        final roomId = state.uri.queryParameters['roomId'];
        final ticketId = state.uri.queryParameters['ticketId'];
        final userId = state.uri.queryParameters['userId'];
        final technicianId = state.uri.queryParameters['technicianId'];
        final adminId = state.uri.queryParameters['adminId'];
        final ticketIssue = state.uri.queryParameters['ticketIssue'];

        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => ChatCubit(socketService: SocketService(), token: StorageHelper().getUserBearerToken()),
          child: ClientChatScreen(
                ticketIssue: ticketIssue, roomId: roomId, ticketId: ticketId, userId: userId, adminId: adminId, technicianId: technicianId),
          ),
          type: 'slideBottom',
        );
      },
    ),

    GoRoute(
      path: RoutePath.changePassword,
      name: RoutePath.changePassword,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => ChangePasswordCubit(),
            child: const ChangePassword(),
          ),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.availablityScreen,
      name: RoutePath.availablityScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: MultiBlocProvider(
            providers: [
              BlocProvider<AvailablityCubit>(lazy: false, create: (_) => AvailablityCubit()),
              BlocProvider<AvailablityStatusCubit>(lazy: false, create: (_) => AvailablityStatusCubit()),
            ],
            child: const AvailablityScreen(),
          ),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.appNotificationScreen,
      name: RoutePath.appNotificationScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => NotificationLogCubit(),
            child: const AppNotificationScreen(),
          ),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.notificationPrefScreen,
      name: RoutePath.notificationPrefScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: MultiBlocProvider(
            providers: [
              BlocProvider<PrefNotificationCubit>(create: (_) => PrefNotificationCubit()),
              BlocProvider<NotificationSettingCubit>(create: (_) => NotificationSettingCubit()),
              // BlocProvider(create: (context) => NotificationSettingCubit()),
              // BlocProvider(create: (context) => PrefNotificationCubit()),
            ],
            child: const NotificationPrefScreen(),
          ),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.paymentDisputeScreen,
      name: RoutePath.paymentDisputeScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => InvoiceListingCubit(),
            child: const PaymentDisputeScreen(),
          ),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.disputeDetailScreen,
      name: RoutePath.disputeDetailScreen,
      pageBuilder: (context, state) {
        final invoice = (state.extra as Map<String, dynamic>?)?['invoice'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => InvoiceDetailCubit(),
            child: DisputeDetailScreen(invoice: invoice),
          ),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.serviceHistoryScreen,
      name: RoutePath.serviceHistoryScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => ServiceHistoryCubit(),
            child: const ServiceHistoryScreen(),
          ),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.contactAdminScreen,
      name: RoutePath.contactAdminScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(lazy: false, create: (context) => ContactAdminCubit(), child: const ContactAdminScreen()),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.contactAdminViewScreen,
      name: RoutePath.contactAdminViewScreen,
      pageBuilder: (context, state) {
        final contactItem = state.extra as ContactSupport;
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: ContactAdminViewScreen(item: contactItem),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.contactAdminFormScreen,
      name: RoutePath.contactAdminFormScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            // create: (context) => ContactSupportCubit(),
            create: (context) => ContactAdminCubit(),
            child: const ContactAdminFormScreen(),
          ),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.termsConditionScreen,
      name: RoutePath.termsConditionScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(create: (context) => StaticPageCubit(), child: const TermsConditionScreen()),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.privacyPolicyScreen,
      name: RoutePath.privacyPolicyScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => StaticPageCubit(),
            child: const PrivacyPolicyScreen(),
          ),
          type: 'slide',
        );
      },
    ),


    // GoRoute(
    //   path: RoutePath.nextGenAdminDashboard,
    //   name: RoutePath.nextGenAdminDashboard,
    //   pageBuilder: (context, state) => RouterTransitionFactory.getTransitionPage(
    //     context: context,
    //     state: state,
    //     child:   NextGenAdminDashboard(),
    //     type: 'slideBottom',
    //   ),
    // ),

    /// 🧱 Main App Shell for Bottom Navigation etc.
    ShellRoute(
      builder: (context, state, child) {
        return  DashboardScreen(child: child);
      },
      routes: [
        ///  Dashboard

        GoRoute(
            path: RoutePath.homePage,
            name: RoutePath.homePage,
            pageBuilder: (context, state) {
              return RouterTransitionFactory.getTransitionPage(
                context: context,
                state: state,
                child: MultiBlocProvider(
                  providers: [
                    BlocProvider<MatrixCubit>(lazy: false, create: (context) => MatrixCubit()),
                    BlocProvider<AssignedJobCubit>(lazy: false, create: (context) => AssignedJobCubit()),
                    BlocProvider<LocationCubit>(lazy: false, create: (context) => LocationCubit()),
                  ],
                  child: const HomePage(),
                ),
                type: 'slideBottom',
              );
            }),

        /// Tickets
        GoRoute(
          path: RoutePath.ticketPage,
          name: RoutePath.ticketPage,
          pageBuilder: (context, state) => RouterTransitionFactory.getTransitionPage(
            context: context,
            state: state,
            child: BlocProvider(
              create: (context) => TicketListCubit(),
              child: const TicketPage(),
            ),
            type: 'slideBottom',
          ),
        ),

        /// Invoices
        GoRoute(
          path: RoutePath.invoicePage,
          name: RoutePath.invoicePage,
          pageBuilder: (context, state) => RouterTransitionFactory.getTransitionPage(
            context: context,
            state: state,
            child: BlocProvider(
              create: (context) => InvoiceListingCubit(),
              child: const InvoicePage(),
            ),
            type: 'slideBottom',
          ),
        ),

        /// Chat

        GoRoute(
          path: RoutePath.chatPage,
          name: RoutePath.chatPage,
          pageBuilder: (context, state) {
            return RouterTransitionFactory.getTransitionPage(
              context: context,
              state: state,
              child: BlocProvider(
                create: (context) => ChatListingCubit(),
                child: const ChatPage(),
              ),
              type: 'slideBottom',
            );
          },
        ),

        //-----in_progress_screen-----
        GoRoute(
          path: RoutePath.inProgressScreen,
          name: RoutePath.inProgressScreen,
          pageBuilder: (context, state) => RouterTransitionFactory.getTransitionPage(
            context: context,
            state: state,
            child: const InProgressScreen(),
            type: 'slideBottom',
          ),
        ),

        /// setting
        GoRoute(
          path: RoutePath.settingPage,
          name: RoutePath.settingPage,
          pageBuilder: (context, state) => RouterTransitionFactory.getTransitionPage(
            context: context,
            state: state,
            child: const SettingsPage(),
            type: 'slideBottom',
          ),
        ),
      ],
    ),




  ],
);



