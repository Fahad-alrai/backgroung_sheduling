import 'package:backgroung_sheduling/notification_service.dart';
import 'package:workmanager/workmanager.dart';


// Background task entry point
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // Example: Show notification when background task runs
    await NotificationService().showNotification(
      1,
      "Background Task",
      "This task ran in the background!",
    );
    return Future.value(true);
  });
}
