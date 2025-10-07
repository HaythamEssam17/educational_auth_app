import 'package:educational_auth_app/core/helpers/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/connectivity_feature/presentation/logic/connectivity_cubit/connectivity_cubit.dart';
import '../helpers/shared.dart';
import '../helpers/shared_texts.dart';

class AppScaffoldPage extends StatefulWidget {
  final Widget body;
  final Widget? appBar;
  final Color? backgroundColor;

  const AppScaffoldPage({
    super.key,
    required this.body,
    this.appBar,
    this.backgroundColor,
  });

  @override
  State<AppScaffoldPage> createState() => _AppScaffoldPageState();
}

class _AppScaffoldPageState extends State<AppScaffoldPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityViewModel>(
      builder: (context, connectivityVM, child) {
        // WidgetsBinding.instance.addPostFrameCallback((_) {
        //   if (!connectivityVM.isLoading) {
        //     if (!connectivityVM.isConnected) {
        //       showFlushBar(
        //         context: context,
        //         title: 'No Internet Connection',
        //         message: 'Please check your network connection.',
        //         color: Colors.red,
        //       );
        //     } else {
        //       showFlushBar(
        //         context: context,
        //         title: 'Connected',
        //         message: 'You are back online 🎉',
        //         color: Colors.greenAccent,
        //       );
        //     }
        //   }
        // });

        return Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: widget.backgroundColor ?? Colors.white,
          body: Column(
            children: [
              if (widget.appBar != null) ...[
                widget.appBar!,
                getSpaceHeight(16),
              ] else ...[
                SizedBox(height: kToolbarHeight),
              ],
              Expanded(
                child: GestureDetector(
                  onTap: () => context.hideKeyboard(),
                  child: SizedBox(
                    height: SharedText.screenHeight,
                    width: SharedText.screenWidth,
                    child: widget.body,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
