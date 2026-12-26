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

/// Los avisos hasta llegar a [through], página a página (el servidor los da del
/// más nuevo al más antiguo): tras muchos escaneos, una petición puede quedar
/// detrás de la primera. Null si alguna página falla, para no avanzar la marca.
Future<List<ServerNotification>?> notificationsSince(
  Future<List<ServerNotification>?> Function(int offset, int limit) fetch, {
  required int? through,
  int pageSize = 50,
  int maxPages = 20,
}) async {
  final byId = <int, ServerNotification>{};
  for (var page = 0; page < maxPages; page++) {
    final items = await fetch(page * pageSize, pageSize);
    if (items == null) return null;
    for (final n in items) {
      byId[n.id] = n;
    }
    // Sin marca (primera vez) no hay nada que buscar más atrás.
    if (through == null || items.length < pageSize) break;
    final last = items.last.when;
    if (last != null && last.millisecondsSinceEpoch <= through) break;
  }
  return byId.values.toList();
}
