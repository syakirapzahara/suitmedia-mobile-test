import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_colors.dart';
import '../models/user_model.dart';
import '../providers/user_list_provider.dart';
import '../providers/user_session_provider.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/user_list_tile.dart';

class ThirdScreen extends StatefulWidget {
  const ThirdScreen({super.key});

  @override
  State<ThirdScreen> createState() => _ThirdScreenState();
}

class _ThirdScreenState extends State<ThirdScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final provider = context.read<UserListProvider>();
      if (!provider.hasInitialized) {
        provider.fetchInitialUsers();
      }
    });
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;

    if (currentScroll >= maxScroll - 120) {
      context.read<UserListProvider>().loadMoreUsers();
    }
  }

  void _selectUser(UserModel user) {
    context.read<UserSessionProvider>().setSelectedUserName(user.fullName);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final userListProvider = context.watch<UserListProvider>();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Third Screen'),
      body: SafeArea(
        child: _buildBody(userListProvider),
      ),
    );
  }

  Widget _buildBody(UserListProvider provider) {
    if (provider.isLoading && provider.users.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (provider.errorMessage != null && provider.users.isEmpty) {
      return _StateMessageView(
        icon: Icons.wifi_off_rounded,
        title: 'Something went wrong',
        message: provider.errorMessage!,
        onRefresh: provider.refreshUsers,
        actionLabel: 'Retry',
        onAction: provider.fetchInitialUsers,
      );
    }

    if (provider.users.isEmpty) {
      return _StateMessageView(
        icon: Icons.people_outline_rounded,
        title: 'No users found',
        message: 'Pull down to refresh or tap below to try again.',
        onRefresh: provider.refreshUsers,
        actionLabel: 'Refresh',
        onAction: provider.refreshUsers,
      );
    }

    final itemCount = provider.users.length + (provider.isLoadingMore ? 1 : 0);

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: provider.refreshUsers,
      child: ListView.separated(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        itemCount: itemCount,
        separatorBuilder: (_, index) {
          if (index >= provider.users.length - 1) {
            return const SizedBox.shrink();
          }
          return const Divider(
            height: 0.5,
            thickness: 0.5,
            color: AppColors.divider,
          );
        },
        itemBuilder: (context, index) {
          if (index >= provider.users.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: AppColors.primary,
                  ),
                ),
              ),
            );
          }

          final user = provider.users[index];
          return UserListTile(
            user: user,
            onTap: () => _selectUser(user),
          );
        },
      ),
    );
  }
}

class _StateMessageView extends StatelessWidget {
  const _StateMessageView({
    required this.icon,
    required this.title,
    required this.message,
    required this.onRefresh,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final Future<void> Function() onRefresh;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: onRefresh,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 56, color: AppColors.textSecondary),
                      const SizedBox(height: 16),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: 160,
                        child: ElevatedButton(
                          onPressed: onAction,
                          child: Text(actionLabel),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
