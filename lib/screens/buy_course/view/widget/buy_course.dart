import 'package:dacs3_1/screens/buy_course/controller/buy_course_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';

class BuyCourse extends ConsumerStatefulWidget {
  const BuyCourse({super.key});

  @override
  ConsumerState<BuyCourse> createState() => _BuyCourseState();
}

class _BuyCourseState extends ConsumerState<BuyCourse> {
  late int courseId;
  late WebViewController webViewController;

  @override
  void didChangeDependencies() {
    var args =
    ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    courseId = args['id'] is String
        ? int.parse(args['id'])
        : args['id'];

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    var courseBuy =
    ref.watch(buyCourseControllerProvider(index: courseId));

    return Scaffold(
      appBar: AppBar(),
      body: courseBuy.when(
        data: (data) {
          if (data == null) {
            return const Center(
              child: Text(
                "Bạn đã thanh toán khóa học này rồi",
                style: TextStyle(fontSize: 15),
              ),
            );
          }

          webViewController = WebViewController()
            ..setJavaScriptMode(JavaScriptMode.unrestricted)
            ..addJavaScriptChannel(
              "Payment",
              onMessageReceived: (JavaScriptMessage mes) {
                if (mes.message == 'succeeded') {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Payment Successful'),
                      duration: const Duration(seconds: 2),
                    ),
                  );

                  Future.delayed(const Duration(seconds: 2), () {
                    if (mounted) {
                      Navigator.of(context).pop();
                    }
                  });
                }
              },
            )
            ..loadRequest(Uri.parse(data));

          return WebViewWidget(
            controller: webViewController,
          );
        },
        error: (error, trace) => Center(
          child: Text(error.toString()),
        ),
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}