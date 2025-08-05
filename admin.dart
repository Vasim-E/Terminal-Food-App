import 'dart:io';

import 'back.dart';

void adminPage() {
  while (true) {
    print('=== $adminHeader ===\n');
    print('''
1 - Customers
2 - Restuarents
3 - Products
4 - Delivery Boys
5 - Sales
6 - Exit
''');
    stdout.write('Enter choice : ');
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        break;
      case '2':
        break;
      case '3':
        break;
      case '4':
        break;
      case '5':
        break;
      case '6':
        return;
      default:
        print('Invalid Choice !');
    }
  }
}
