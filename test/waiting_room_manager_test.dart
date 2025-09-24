import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waitting_app/main.dart';
import 'package:waitting_app/waiting_room_manager.dart';


void main() {
  testWidgets('should add a new client to the list on button tap',
          (WidgetTester tester) async {
        // ARRANGE
        await tester.pumpWidget(const WaitingRoomApp());

        // ACT
        await tester.enterText(find.byType(TextField), 'Alice');
        await tester.tap(find.byType(ElevatedButton));
        await tester.pump(); // Rebuild the widget after state change

        // ASSERT
        expect(find.text('Alice'), findsOneWidget);
        expect(find.text('Clients in Queue: 1'), findsOneWidget);
      });
  test('should remove a client from the waiting list', () {
    // ARRANGE
    final manager = WaitingRoomManager();
    manager.addClient('John Doe');
    manager.addClient('Jane Doe');

    // ACT
    manager.removeClient('John Doe');

    // ASSERT
    expect(manager.clients.length, 1);
    expect(manager.clients.first, 'Jane Doe');
  });
  testWidgets('should remove a client from the list when the delete button is tapped',
          (WidgetTester tester) async {
        // ARRANGE
        await tester.pumpWidget(const WaitingRoomApp());

        // Add a client first
        await tester.enterText(find.byType(TextField), 'Bob');
        await tester.tap(find.byType(ElevatedButton));
        await tester.pump();

        // ACT - Find and tap the delete button
        await tester.tap(find.byIcon(Icons.delete));
        await tester.pump();

        // ASSERT
        expect(find.text('Bob'), findsNothing);
        expect(find.text('Clients in Queue: 0'), findsOneWidget);
      });
}