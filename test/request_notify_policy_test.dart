import 'package:absorb/services/request_notify_policy.dart';
import 'package:absorb/services/server_notifications.dart';
import 'package:flutter_test/flutter_test.dart';

ServerNotification n(int id, String type, int at, {bool read = false}) => ServerNotification(
      id: id,
      type: type,
      title: 't',
      read: read,
      createdAt: DateTime.fromMillisecondsSinceEpoch(at),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(at),
    );

void main() {
  test('con BookOrbit se mira aunque el ajuste esté apagado', () {
    expect(effectiveNotifMinutes(0, bookOrbit: true), 30);
    expect(effectiveNotifMinutes(0, bookOrbit: false), 0);
    expect(effectiveNotifMinutes(180, bookOrbit: true), 180);
  });

  final items = [
    n(1, 'book_request_available', 200),
    n(2, 'books_unavailable', 300),
    n(3, 'book_request_available', 50),
    n(4, 'book_request_available', 400, read: true),
  ];

  test('por defecto solo las peticiones completadas, nuevas y sin leer', () {
    expect(notificationsToShow(items, through: 100, requestsOnly: true).map((e) => e.id), [1]);
  });

  test('con el ajuste activado salen todas las nuevas, en orden', () {
    expect(notificationsToShow(items, through: 100, requestsOnly: false).map((e) => e.id), [1, 2]);
  });

  group('páginas hasta la marca', () {
    // Del más nuevo al más antiguo, como el servidor: ids 9..1, a 900..100 ms.
    final server = [for (var i = 9; i > 0; i--) n(i, 'books_unavailable', i * 100)];
    Future<List<ServerNotification>?> fetch(int offset, int limit) async => server.skip(offset).take(limit).toList();

    test('sigue pidiendo hasta pasar la marca', () async {
      final got = await notificationsSince(fetch, through: 450, pageSize: 2);
      expect(got!.map((e) => e.id), [9, 8, 7, 6, 5, 4]);
    });

    test('sin marca solo pide una página', () async {
      expect((await notificationsSince(fetch, through: null, pageSize: 2))!.length, 2);
    });

    test('para al acabarse la lista o al llegar al tope', () async {
      expect((await notificationsSince(fetch, through: 0, pageSize: 4))!.length, 9);
      expect((await notificationsSince(fetch, through: 0, pageSize: 2, maxPages: 2))!.length, 4);
    });

    test('si falla una página no devuelve nada', () async {
      final got = await notificationsSince((o, l) async => o == 0 ? fetch(o, l) : null, through: 0, pageSize: 2);
      expect(got, isNull);
    });
  });
}
