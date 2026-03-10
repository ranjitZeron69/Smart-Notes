import 'package:flutter/material.dart';
import 'package:smart_note/core/di/service_locator.dart';
import 'package:smart_note/core/utils/network_utils.dart';

class NetworkIndicator extends StatelessWidget {
  const NetworkIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final networkInfo = sl<NetworkUtils>();

    return StreamBuilder<bool>(
      stream: networkInfo.connectionStream,
      builder: (context, snapshot) {
        final connected = snapshot.data ?? true;

        if (connected) return const SizedBox();

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          color: Colors.red,
          child: const Text(
            "No Internet Connection",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }
}
