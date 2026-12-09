import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:everlink/services/settings_service.dart';
import 'package:everlink/services/update_service.dart';
import 'package:everlink/ui/home_page.dart';
import 'package:everlink/ui/history_page.dart';
import 'package:everlink/ui/profile_page.dart';
import 'package:everlink/ui/tools_page.dart';
import 'package:everlink/ui/update_dialog.dart';

/// 底部导航项（设备 / 历史 / 工具 / 我的）。
///
/// 采用 M3 标准做法：图标 + 文字标签常驻显示，选中态由
/// [ColorScheme.secondaryContainer] 胶囊指示器表达。
class _NavItem {
  const _NavItem(this.outline, this.filled, this.label);

  final IconData outline;
  final IconData filled;
  final String label;
}

const List<_NavItem> _navItems = [
  _NavItem(Icons.devices_outlined, Icons.devices, '设备'),
  _NavItem(Icons.history_outlined, Icons.history, '历史'),
  _NavItem(Icons.network_ping_outlined, Icons.network_ping, '工具'),
  _NavItem(Icons.person_outline, Icons.person, '我的'),
];

/// 原生 [NavigationDestination] 列表。
///
/// 不在此处指定图标颜色：颜色由 [NavigationBarThemeData] 按
/// selected / unselected 状态统一给出（选中 onSecondaryContainer、
/// 未选中 onSurfaceVariant），避免与主题令牌打架。
List<NavigationDestination> _navDestinations(BuildContext context) {
  return [
    for (final item in _navItems)
      NavigationDestination(
        icon: Icon(item.outline),
        selectedIcon: Icon(item.filled),
        label: item.label,
      ),
  ];
}

/// 应用主框架：底部导航栏承载"设备 / 历史 / 工具 / 我的"四个页面。
///
/// 底栏按 Material Design 3 的标准做法**贴底停靠**（[Scaffold.bottomNavigationBar]），
/// 不再使用悬浮玻璃胶囊：一是 MD3 的 [NavigationBar] 规范就是整宽停靠，
/// 二是停靠后 Scaffold 会自动为页面预留高度，各页无需再手动加底边距。
class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _index = 0;

  final List<Widget> _pages = const [
    HomePage(),
    HistoryPage(),
    ToolsPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    SettingsService.instance.addListener(_onSettingsChanged);
    // 延迟到首帧渲染完成后，在后台静默检查更新。
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _autoCheckUpdate();
    });
  }

  @override
  void dispose() {
    SettingsService.instance.removeListener(_onSettingsChanged);
    super.dispose();
  }

  void _onSettingsChanged() {
    if (mounted) setState(() {});
  }

  /// 启动时自动检查更新（若已开启且距上次检查超过 6 小时）。
  Future<void> _autoCheckUpdate() async {
    final settings = SettingsService.instance;
    if (!settings.autoCheckUpdate) return;

    // 距上次检查不足 6 小时则跳过，避免频繁请求。
    final now = DateTime.now().millisecondsSinceEpoch;
    if (now - settings.lastAutoCheckMs <
        const Duration(hours: 6).inMilliseconds) {
      return;
    }
    await settings.setLastAutoCheckMs(now);

    final info = await PackageInfo.fromPlatform();
    final result = await UpdateService.instance.check(
      currentVersion: info.version,
      currentBuild: int.tryParse(info.buildNumber) ?? 0,
      // Gitee 暂时禁用（2026-08-11），固定使用 GitHub Releases。
      source: UpdateSource.github,
    );

    if (!mounted) return;

    // 检测到新版本：直接弹出专用更新对话框（不再用底部 SnackBar）。
    if (result.hasUpdate && result.info != null) {
      final u = result.info!;
      final confirmed = await showUpdateDialog(context, u);
      if (!mounted) return;
      if (confirmed) {
        await showDownloadDialog(context, u.url);
      }
    }
    // 静默检查：无更新或出错时不打扰用户。
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: _navDestinations(context),
      ),
    );
  }
}
