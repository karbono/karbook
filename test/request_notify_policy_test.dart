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
}
