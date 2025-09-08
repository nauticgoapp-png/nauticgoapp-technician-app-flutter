import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/logic/chat_cubit/chat_cubit.dart';
import 'package:technician/logic/chat_cubit/listing_cubit/chat_listing_cubit.dart';
import 'package:technician/logic/cubits/auth_cubit/login/login_cubit.dart';
import 'package:technician/logic/cubits/chat_cubit/chat_cubit.dart';
import 'package:technician/logic/cubits/contact_support_cubit/contact_support_cubit.dart';
import 'package:technician/logic/cubits/dashboard_cubit/available_cubit/availablity_status_cubit.dart';
import 'package:technician/logic/cubits/dashboard_cubit/home_cubit/assigned_job_cubit.dart';
import 'package:technician/logic/cubits/dashboard_cubit/home_cubit/matrix_cubit.dart';
import 'package:technician/logic/cubits/dashboard_cubit/invoice_cubit/details/invoice_detail_cubit.dart';
import 'package:technician/logic/cubits/dashboard_cubit/invoice_cubit/invoice_listing_cubit.dart';
import 'package:technician/logic/cubits/service_history_cubit/service_history_cubit.dart';
import 'package:technician/logic/cubits/service_status_cubit/service_status_cubit.dart';
import 'package:technician/logic/cubits/setting_cubit/availablity_cubit/availablity_cubit.dart';
import 'package:technician/logic/cubits/setting_cubit/notification_setting_cubit/notification_setting_cubit.dart';
import 'package:technician/logic/cubits/setting_cubit/notification_setting_cubit/pref_notification_cubit.dart';
import 'package:technician/logic/cubits/setting_cubit/static_cubit/static_page_cubit.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_accept_declined_cubit/ticket_accept_declined_cubit.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_details/ticket_detail_cubit.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_list_cubit/ticket_list_cubit.dart';
import 'package:technician/main.dart';
import 'package:technician/route/route_animation.dart';
import 'package:technician/screen/auths/email_verification_screen.dart';
import 'package:technician/screen/chat/chat_screen.dart';
import 'package:technician/screen/chat/client_chat.dart';
import 'package:technician/screen/settings/contact_admin/contact_admin_view.dart';
import 'package:technician/screen/settings/settings_screen.dart';
import 'package:technician/screen/ticket/accept_declined_job_screen.dart';
import 'package:technician/screen/ticket/update_invoice/update_invoice_cubit.dart';
import 'package:technician/services/location_service/location_cubit.dart';
import 'package:technician/services/socket_services/chat_socket_service.dart';
import '../logic/cubits/service_status_cubit/update_service_status/update_service_ticket_cubit.dart';
import '../logic/cubits/setting_cubit/change_password_cubit/change_password_cubit.dart';
import '../logic/cubits/setting_cubit/notification_log/notification_log_cubit.dart';
import '../model/invoice_model/update_invoice_model.dart';
import '../screen/auths/forgot_password/forgot_password_screen.dart';
import '../screen/auths/forgot_password/recover_password_screen.dart';
import '../screen/auths/login_screen.dart';
import '../screen/dashboard/dashboard_screen.dart';
import '../screen/home/home_screen.dart';
import '../screen/inprogress_screen.dart';
import '../screen/invoice/invoice_detail_screen.dart';
import '../screen/invoice/invoice_screen.dart';
import '../screen/invoice/payment_status.dart';
import '../screen/on_boarding_screen/sliding_on_boarding_screen.dart';
import '../screen/privacy_policy_page.dart';
import '../screen/settings/app_notification/app_notification_screen.dart';
import '../screen/settings/availablity/availablity_screen.dart';
import '../screen/settings/change_password/change_password_screen.dart';
import '../screen/settings/contact_admin/contact_admin_form.dart';
import '../screen/settings/contact_admin/contact_admin_screen.dart';
import '../screen/settings/notification_pref/notification_pref.screen.dart';
import '../screen/settings/payment_dispute/dispute_detail_view.dart';
import '../screen/settings/payment_dispute/payment_disput.dart';
import '../screen/settings/service_history/service_history_screen.dart';
import '../screen/settings/term_page.dart';
import '../screen/splash_screen.dart';
import '../screen/ticket/new_invoice/invoice_summery_screen.dart';
import '../screen/ticket/new_invoice/navigate_to_location.dart';
import '../screen/ticket/new_invoice/new_invoice_screen.dart';
import '../screen/ticket/service_status/service_status_screen.dart';
import '../screen/ticket/ticket_detail/ticket_detail_view.dart';
import '../screen/ticket/ticket_screen.dart';
import '../utils/export_files.dart';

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
        final ticketSid = state.uri.queryParameters['ticketSid'];
        final clientId = state.uri.queryParameters['clientId'];
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: BlocProvider(
            create: (context) => UpdateInvoiceCubit(),
            child: NewInvoiceScreen(ticketSid: ticketSid ?? '', clientId: clientId ?? ''),
          ),
          type: 'slideBottom',
        );
      },
    ),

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
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: const NavigateToLocationScreen(),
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
            create: (context) => InvoiceDetailCubit()..paymentStatusModule(invoiceId: invoiceId ?? ''),
            child: const PaymentStatus(),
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
          child: const PaymentDisputeScreen(),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.disputeDetailScreen,
      name: RoutePath.disputeDetailScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: const DisputeDetailScreen(),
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
          child: const ContactAdminScreen(),
          type: 'slide',
        );
      },
    ),

    GoRoute(
      path: RoutePath.contactAdminViewScreen,
      name: RoutePath.contactAdminViewScreen,
      pageBuilder: (context, state) {
        return RouterTransitionFactory.getTransitionPage(
          context: context,
          state: state,
          child: const ContactAdminViewScreen(),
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
            create: (context) => ContactSupportCubit(),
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
          child: const TermsConditionScreen(),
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

    /// 🧱 Main App Shell for Bottom Navigation etc.
    ShellRoute(
      builder: (context, state, child) {
        return DashboardScreen(child: child);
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
