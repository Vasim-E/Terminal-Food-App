import 'dart:io';
import 'admin.dart';
import 'back.dart';
import 'customer.dart';
import 'deliverBoy.dart';
import 'restuarent.dart';

//main ✅
void mainPage() {
  clearTerminal();
  while (true) {
    print('=== $mainHeader ===\n');
    print(''' 
1 - SignUp
2 - Login
3 - Admin 
4 - Exit
''');
    stdout.write('Enter Your Choice : ');
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        //signup
        signupPage();
        break;
      case '2':
        //login
        loginPage();
        break;
      case '3':
        adminPage();
      case '4':
        print('=== ThankYou ===');
        return;
      default:
        print('You Choosed Nothing !');
    }
  }
}

//Signup page ✅
void signupPage() {
  clearTerminal();
  while (true) {
    print('=== $signHeader ===\n');
    print('''
1 - Customer
2 - Restuarent
3 - Delivery Boy

  - Press Enter to BACK''');
    stdout.write('Enter Your Choice : ');
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        createCustomer();
        break;
      case '2':
        createRestuarent();
        break;
      case '3':
        //delivery boy signup
        createDeliveryBoy();
        break;
      case '':
        return;
      default:
        print('You Choosed Nothing !');
    }
  }
}

//login page (restuarent login pending)
void loginPage() {
  while (true) {
    print('=== $loginHeader ===\n');
    print('''
1 - Customer
2 - Restuarent
3 - Delivery Boy

  - Press Enter to BACK''');
    stdout.write('Enter Your Choice : ');
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        loginCustomer();
        break;
      case '2':
        loginRestuarent();
        break;
      case '3':
        //delivery boy login page
        loginDeliveryBoy();
        break;
      case '':
        return;
      default:
        print('You Choosed Nothing !');
    }
  }
}

//
