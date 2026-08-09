import 'package:flutter/material.dart';
import 'package:mobile_sign_in/model/mvvm/view_event.dart';
import 'package:mobile_sign_in/model/mvvm/view_events/update_view_event.dart';

/// Base class for all event observers.
abstract class EventObserver {
  Future<void> notify(ViewEvent event);
}

abstract class WidgetEventObserver<T extends StatefulWidget> extends State<T> implements EventObserver {
  WidgetEventObserver();

  @override
  Future<void> notify(ViewEvent event) async{
    if (event is UpdateViewEvent) {
      setState(() {});
      return;
    }
    await event.execute(context);
  }
}
