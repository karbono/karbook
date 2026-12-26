// Avisos del servidor BookOrbit: cada cuánto mirar y cuáles enseñar.

import 'server_notifications.dart';

/// Con BookOrbit se mira cada media hora aunque el ajuste esté apagado, para
/// que quien pide un libro se entere cuando llega.
int effectiveNotifMinutes(int setting, {required bool bookOrbit}) =>
    setting > 0 ? setting : (bookOrbit ? 30 : 0);

/// Los avisos nuevos desde [through]. Sin haber activado el ajuste
/// ([requestsOnly]) solo salen las peticiones completadas: el resto (libros que
/// se mueven, tareas del servidor) sería ruido.
List<ServerNotification> notificationsToShow(
  Iterable<ServerNotification> items, {
  required int through,
  required bool requestsOnly,
}) {
  int at(ServerNotification n) => n.when?.millisecondsSinceEpoch ?? 0;
  return items
      .where((n) => !n.read && at(n) > through && (!requestsOnly || n.type == 'book_request_available'))
      .toList()
    ..sort((a, b) => at(a).compareTo(at(b)));
}
