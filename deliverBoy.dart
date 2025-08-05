//D-boy create page ✅
import 'dart:io';

import 'back.dart';
import 'database.dart';
import 'functions.dart';

void createDeliveryBoy() {
  print('=== $deliveryBoyHeader ===\n');
  stdout.write('Enter Delivery Boy Name : ');
  String dboy_name = stdin.readLineSync()!;
  clearTerminal();
  if (dboy_name.isEmpty) {
    return;
  }
  int dboy_id;
  if (deliveryBoys.isEmpty) {
    dboy_id = 1000;
  } else {
    dboy_id = deliveryBoys.last.dboy_id + 1;
  }
  final data = DeliveryBoy(dboy_id: dboy_id, dboy_name: dboy_name);
  data.create();
  printDeliveryBoyByID(dboy_id);
  pressEnterBack();
}

void loginDeliveryBoy() {
  while (true) {
    try {
      print('=== $deliveryBoyHeader ===\n');
      stdout.write('Enter ID : ');
      int dboy_id = int.parse(stdin.readLineSync()!);
      clearTerminal();
      if (!deliveryBoys.any((element) => element.dboy_id == dboy_id)) {
        print('Customer not found at ID : $dboy_id');
        continue;
      }
      deliveryBoyLoggedPage(dboy_id);
      return;
    } catch (e) {
      clearTerminal();
      return;
    }
  }
}

void deliveryBoyLoggedPage(int dboy_id) {
  while (true) {
    printDeliveryBoyByID(dboy_id);
    print('''
1 - Edit
2 - Orders left
3 - Taken Orders
4 - Delivered Orders
5 - Logout
6 - Delete

- Press Enter Back 
''');
    stdout.write('Enter Your Choice : ');
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        editDeliveryBoy(dboy_id);
        break;
      case '2':
        deliveryOrdersFunction(dboy_id);
        break;
      case '3':
        takenOrdersFunction(dboy_id);
        break;
      case '4':
        deliveredOrdersOfDeliveryBoy(dboy_id);
        break;
      case '5':
        return;
      case '6':
        deleteDeliveryBoy(dboy_id);
        break;
      default:
        print('You Choosed Nothing !');
    }
  }
}

void deleteDeliveryBoy(int dboy_id) {
  if (orders.any(
    (element) =>
        element.dboy_id == dboy_id &&
        element.orderStatus != Status.Approved &&
        element.orderStatus != Status.Canceled,
  )) {
    clearTerminal();
    print('You Cant Delete Account !,You Have An Active Order');
    return;
  }
  deliveryBoys.removeWhere((element) => element.dboy_id == dboy_id);
}

void editDeliveryBoy(int dboy_id) {
  var deliverBoy = DeliveryBoy(dboy_id: 0, dboy_name: '');
  var checkDeliveryBoy = getDeliveryBoyByID(dboy_id);
  if (checkDeliveryBoy != null) {
    deliverBoy = checkDeliveryBoy;
  }
  printDeliveryBoyByID(dboy_id);
  stdout.write('\nEnter New Name : ');
  String dboy_name = stdin.readLineSync()!;
  clearTerminal();
  if (dboy_name.isEmpty) {
    return;
  }
  deliverBoy.dboy_name = dboy_name;
  printDeliveryBoyByID(dboy_id);
  pressEnterBack();
  return;
}

void deliveryOrdersFunction(int dboy_id) {
  if (!orders.any((element) => element.orderStatus == Status.Approved)) {
    print('Orders Empty !, Wait For Upcoming Orders');
    return;
  }
  while (true) {
    print('=== $orderHeader ===\n');
    printAllApprovedOrdersAsList();
    stdout.write('\nEnter ID : ');
    int order_id;
    try {
      order_id = int.parse(stdin.readLineSync()!);
    } catch (e) {
      clearTerminal();
      return;
    }
    if (!orders.any(
      (element) =>
          element.order_id == order_id &&
          element.orderStatus == Status.Approved,
    )) {
      clearTerminal();
      print('Order Not found At ID : $order_id');
      continue;
    }
    clearTerminal();
    printApprovedOrderByID(order_id);
    stdout.write('\nPress Y to Take This Order / press Enter To Back : ');
    String choice = stdin.readLineSync()!;
    if (choice.toLowerCase().trim() == 'y') {
      for (var order in orders) {
        if (order.order_id == order_id) {
          order.orderStatus = Status.Taken;
          order.dboy_id = dboy_id;
        }
      }
      clearTerminal();
      print('You Taken The Order, Deliver it Safe');
      print('You Can See Status on Taken Menu');
      return;
    }
    clearTerminal();
    return;
  }
}

void takenOrdersFunction(int dboy_id) {
  var customer = Customer(
    cstmr_id: 0,
    cstmr_name: '',
    cartStatus: Status.NonActive,
    orderStatus: Status.NonActive,
  );
  while (true) {
    if (!orders.any(
      (element) =>
          (element.orderStatus == Status.Taken ||
              element.orderStatus == Status.OnGoing) &&
          element.dboy_id == dboy_id,
    )) {
      print('You Have no Running Orders !,Check Order Menu To take Orders');
      return;
    }
    print('=== $orderHeader ===\n');
    printAllTakenOrdersAsListOfDeliveryBoy(dboy_id);
    stdout.write('\nEnter ID : ');
    int order_id;
    try {
      order_id = int.parse(stdin.readLineSync()!);
    } catch (e) {
      clearTerminal();
      return;
    }
    if (!orders.any(
      (element) =>
          element.order_id == order_id &&
          (element.orderStatus == Status.Taken ||
              element.orderStatus == Status.OnGoing),
    )) {
      clearTerminal();
      print('No Running Order found At ID : $order_id');
      continue;
    }
    clearTerminal();
    bool exit = true;
    while (exit) {
      printOrderDetails(order_id);
      print('''\n
1 - Collected
2 - Delivered
3 - Cant Deliver
  - Press Enter To Back
''');
      stdout.write('\nEnter Your Choice : ');
      String choice = stdin.readLineSync()!;
      clearTerminal();
      switch (choice) {
        case '1':
          for (var order in orders) {
            if (order.orderStatus == Status.Deliveried) {
              clearTerminal();
              print('You Delivered this Order Already !');
              break;
            }
            if (order.order_id == order_id) {
              order.orderStatus = Status.OnGoing;
            }
          }
          continue;
        case '2':
          // Mark order as delivered
          for (var order in orders) {
            if (order.order_id == order_id) {
              if (order.orderStatus == Status.Taken) {
                clearTerminal();
                print('You need to collect item from restuarent first !');
                break;
              }
              order.orderStatus = Status.Deliveried;
            }
          }

          // Get the customer
          var orderDetail = orders.firstWhere((e) => e.order_id == order_id);
          var checkCustomer = getCustomerByID(orderDetail.cstmr_id);
          if (checkCustomer != null) {
            customer = checkCustomer;
          }

          // Check if the customer has any other active orders
          bool hasPendingOrders = orders.any(
            (e) =>
                e.cstmr_id == customer.cstmr_id &&
                e.orderStatus != Status.Deliveried &&
                e.orderStatus != Status.Canceled,
          );

          if (!hasPendingOrders) {
            customer.orderStatus = Status.NonActive;
          }
          break;
        case '3':
          break;
        case '':
          exit = false;
          break;
        default:
          print('Entered Wrong Choice !');
          continue;
      }
    }
  }
}

void deliveredOrdersOfDeliveryBoy(int dboy_id) {
  while (true) {
    if (!orders.any(
      (element) =>
          element.orderStatus == Status.Deliveried &&
          element.dboy_id == dboy_id,
    )) {
      print('You Have not Delivered Any Orders Yet !');
      return;
    }
    print('=== $deliveryBoyHeader ===\n');
    printAllDeliveredOrdersAsListOfDeliveryBoy(dboy_id);
    stdout.write('\nEnter ID : ');
    int order_id;
    try {
      order_id = int.parse(stdin.readLineSync()!);
    } catch (e) {
      clearTerminal();
      return;
    }
    if (!orders.any(
      (element) =>
          element.order_id == order_id &&
          element.orderStatus != Status.Deliveried,
    )) {
      clearTerminal();
      print('No Delivered Order found At ID : $order_id');
      continue;
    }
    clearTerminal();
    printOrderDetails(order_id);
    pressEnterBack();
  }
}
