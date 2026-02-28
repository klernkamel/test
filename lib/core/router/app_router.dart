import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/l10n/app_localizations.dart';

import '../../core/di/injection.dart';
import '../../features/order/presentation/bloc/create_order_bloc.dart';
import '../../features/order/presentation/page/create_order_page.dart';

part 'app_router.g.dart';

@TypedGoRoute<HomeRoute>(
  path: '/',
  routes: [TypedGoRoute<CreateOrderRoute>(path: 'create-order')],
)
@immutable
class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const _HomePage();
  }
}

@immutable
class CreateOrderRoute extends GoRouteData with $CreateOrderRoute {
  const CreateOrderRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (_) => getIt<CreateOrderBloc>(),
      child: const CreateOrderPage(),
    );
  }
}

final GoRouter appRouter = GoRouter(routes: $appRoutes, initialLocation: '/');

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeTitle), centerTitle: true),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () => const CreateOrderRoute().go(context),
          icon: Icon(Icons.add_shopping_cart, size: 24.w),
          label: Text(l10n.goToCreateOrder, style: TextStyle(fontSize: 16.sp)),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          ),
        ),
      ),
    );
  }
}
