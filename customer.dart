import 'dart:io';

import 'back.dart';
import 'database.dart';
import 'functions.dart';

//login
//customer✅
void loginCustomer() {
  while (true) {
    try {
      print('=== $customerHeader ===\n');
      stdout.write('Enter ID : ');
      int cstmr_id = int.parse(stdin.readLineSync()!);
      clearTerminal();
      if (!customers.any((element) => element.cstmr_id == cstmr_id)) {
        print('Customer not found at ID : $cstmr_id');
        continue;
      }
      customerLoggedPage(cstmr_id);
      return;
    } catch (e) {
      clearTerminal();
      return;
    }
  }
}

//page after loggin ✅
void customerLoggedPage(int cstmr_id) {
  // var customer = getCustomerByID(cstmr_id);
  while (true) {
    CartIsEmpty(cstmr_id);
    printCustomerByID(cstmr_id);
    print('''
1 - Edit
2 - Order Items
3 - Cart
4 - Orders 
5 - Logout
6 - Delete

- Press Enter Back 
''');
    stdout.write('Enter Your Choice : ');
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        editCustomer(cstmr_id);
        break;
      case '2':
        orderProduct(cstmr_id);
        break;
      case '3':
        cartFunctions(cstmr_id);
        break;
      case '4':
        orderFunctions(cstmr_id);
        break;
      case '5':
        return;
      case '6':
        deleteCustomer(cstmr_id);
        break;
      default:
        print('You Choosed Nothing !');
    }
  }
}

//ordering items ✅
void orderProduct(int cstmr_id) {
  var customer = Customer(
    cstmr_id: 0,
    cstmr_name: '',
    cartStatus: Status.NonActive,
    orderStatus: Status.NonActive,
  );
  var product = Product(prdct_id: 0, prdct_name: '', status: Status.NonActive);
  var checkCustomer = getCustomerByID(cstmr_id);
  if (checkCustomer != null) {
    customer = checkCustomer;
  }
  if (customer.cartStatus == Status.Approved) {
    clearTerminal();
    print('Cart is Approved for Delivery !, you need to Cancel to Add Item');
    return;
  }
  while (true) {
    try {
      print('=== $orderHeader ===\n');
      printAllActiveProducts();
      int prdct_id;
      stdout.write('\nEnter ID : ');
      try {
        prdct_id = int.parse(stdin.readLineSync()!);
      } catch (e) {
        clearTerminal();
        return;
      }

      clearTerminal();
      if (!products.any((element) => element.prdct_id == prdct_id)) {
        print('No such Item Found At ID : $prdct_id');
        continue;
      }
      printRestuarentByProduct(prdct_id);
      stdout.write('\nEnter ID : ');
      int rst_id;
      try {
        rst_id = int.parse(stdin.readLineSync()!);
      } catch (e) {
        clearTerminal();
        print('Must Enter Reatuarent ID !');
        continue;
      }
      clearTerminal();
      if (!restuarentProducts.any(
        (element) => element.rst_id == rst_id && element.prdct_id == prdct_id,
      )) {
        print('No Restuarent Found At ID : $rst_id');
        continue;
      }
      var checkProduct = getProductByID(prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }
      var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
      var checkrestuarent = getRestuarentByID(rst_id);
      if (checkrestuarent != null) {
        restuarent = checkrestuarent;
      }

      print('=== Add To Cart ===\n');
      int productQuantity = getQuantityByProductId(rst_id, prdct_id);
      print('''
Restuarent : ${restuarent.rst_name}
Item       : ${product.prdct_name}

item Left  : $productQuantity 
''');
      int quantity;
      stdout.write('Quantity : ');
      try {
        quantity = int.parse(stdin.readLineSync()!);
      } catch (e) {
        clearTerminal();
        print('Must Enter Quantity !');
        continue;
      }
      if (quantity > productQuantity) {
        clearTerminal();
        print('Insufficeint Stock ! Available Stock : $productQuantity');
        continue;
      }

      if (customerCart.any(
        (element) =>
            element.cstmr_id == cstmr_id &&
            element.prdct_id == prdct_id &&
            element.rst_id == rst_id,
      )) {
        var cart = customerCart.firstWhere(
          (element) =>
              element.cstmr_id == cstmr_id &&
              element.prdct_id == prdct_id &&
              element.rst_id == rst_id,
        );
        for (var restuarent in restuarentProducts) {
          if (restuarent.rst_id == rst_id && restuarent.prdct_id == prdct_id) {
            restuarent.quantity -= quantity;
          }
        }
        cart.quantity += quantity;
      } else {
        final data = CustomerCart(
          cstmr_id: cstmr_id,
          rst_id: rst_id,
          prdct_id: prdct_id,
          quantity: quantity,
        );
        data.addProductToCart();
        customer.cartStatus = Status.Active;
      }
      customer.cartStatus = Status.Active;
      if (!restuarentProducts.any((element) => element.prdct_id == prdct_id)) {
        product.status = Status.NonActive;
      }
      clearTerminal();
      printCartByID(cstmr_id);
      pressEnterBack();
    } catch (e) {
      clearTerminal();
      continue;
    }
  }
}

//cart functions ✅
void cartFunctions(int cstmr_id) {
  var customer = Customer(
    cstmr_id: 0,
    cstmr_name: '',
    cartStatus: Status.NonActive,
    orderStatus: Status.NonActive,
  );
  while (true) {
    var checkCustomer = getCustomerByID(cstmr_id);
    if (checkCustomer != null) {
      customer = checkCustomer;
    }
    if (customer.cartStatus == Status.NonActive) {
      print('Cart is Empty !');
      return;
    }
    printCustomerByID(cstmr_id);
    printCartByID(cstmr_id);

    //functions Starts Here
    print('''

1 - Buy Cart
2 - Add Item
3 - Delete Item
4 - Clear Cart
  - Press Enter To BACK
''');
    stdout.write('Enter choice : ');
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        customer.cartStatus = Status.NonActive;
        int order_id = 1;
        if (orders.isNotEmpty) {
          order_id = orders.last.order_id + 1;
        }
        customerCart.forEach((element) {
          if (element.cstmr_id == cstmr_id) {
            orders.add(
              Orders(
                order_id: order_id,
                cstmr_id: cstmr_id,
                rst_id: element.rst_id,
                prdct_id: element.prdct_id,
                quantity: element.quantity,
                orderStatus: Status.Approved,
                dboy_id: 0,
              ),
            );
          }
        });
        if (customer.cartStatus == Status.Approved) {
          clearTerminal();
          print(
            'Cart is Approved for Delivery !, you need to Cancel to Add Item',
          );
          continue;
        }
        customerCart.removeWhere((element) => element.cstmr_id == cstmr_id);
        customer.cartStatus = Status.NonActive;
        customer.orderStatus = Status.Active;
        return;
      case '2':
        orderProduct(cstmr_id);
        break;
      case '3':
        deleteCartItem(cstmr_id);
        break;
      case '4':
        if (customer.cartStatus == Status.Approved) {
          clearTerminal();
          print(
            'Cart is Approved for Delivery !, you need to Cancel to Add Item',
          );
          continue;
        }
        customerCart.removeWhere((element) => element.cstmr_id == cstmr_id);
        customer.cartStatus = Status.NonActive;
        return;
      case '':
        return;
      default:
        print('Enter Invalid Choice !');
        continue;
    }
  }
}

//delet cart item ✅
void deleteCartItem(int cstmr_id) {
  var customer = Customer(
    cstmr_id: 0,
    cstmr_name: '',
    cartStatus: Status.NonActive,
    orderStatus: Status.NonActive,
  );
  var checkCustomer = getCustomerByID(cstmr_id);
  if (checkCustomer != null) {
    customer = checkCustomer;
  }
  if (customer.cartStatus == Status.Approved) {
    clearTerminal();
    print('Cart is Approved for Delivery !, you need to Cancel to Add Item');
    return;
  }
  while (true) {
    try {
      printCartByID(cstmr_id);
      stdout.write('\nEnter ID : ');
      int prdct_id = 0;
      try {
        prdct_id = int.parse(stdin.readLineSync()!);
      } catch (e) {
        clearTerminal();
        return;
      }

      clearTerminal();
      if (!customerCart.any((element) => element.prdct_id == prdct_id)) {
        print('No item found at ID : $prdct_id');
        continue;
      }
      print('=== $cartHeader ===\n');
      print('Choose Restuarent\n');

      for (var element in customerCart) {
        if (element.prdct_id == prdct_id) {
          var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
          var checkrestuarent = getRestuarentByID(element.rst_id);
          if (checkrestuarent != null) {
            restuarent = checkrestuarent;
          }
          print(
            '- ID : ${element.rst_id}  -  Restuarent : ${restuarent.rst_name}',
          );
        }
      }
      stdout.write('\nEnter ID : ');
      int rst_id = 0;

      try {
        rst_id = int.parse(stdin.readLineSync()!);
      } catch (e) {
        clearTerminal();
        print('Must Enter ID of Restuarent !');
        continue;
      }
      if (!customerCart.any(
        (element) => element.prdct_id == prdct_id && element.rst_id == rst_id,
      )) {
        clearTerminal();
        print('No Restuarent found at ID : $prdct_id');
        continue;
      }
      customerCart.removeWhere(
        (element) =>
            element.cstmr_id == cstmr_id &&
            element.prdct_id == prdct_id &&
            element.rst_id == rst_id,
      );
      if (!customerCart.any((element) => element.cstmr_id == cstmr_id)) {
        customer.cartStatus = Status.NonActive;
        clearTerminal();
        return;
      }
      var product = Product(
        prdct_id: 0,
        prdct_name: '',
        status: Status.NonActive,
      );
      var checkProduct = getProductByID(prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }
      clearTerminal();
      print('Deleted ${product.prdct_name} From Cart');
    } catch (e) {
      clearTerminal();
      print('Invalid Entering !');
      continue;
    }
  }
}

//Customer create page ✅
void createCustomer() {
  print('=== $customerHeader ===\n');
  stdout.write('Enter Customer Name : ');
  String cstmr_name = stdin.readLineSync()!;
  clearTerminal();
  if (cstmr_name.isEmpty) {
    return;
  }
  int cstmr_id;
  if (customers.isEmpty) {
    cstmr_id = 1000;
  } else {
    cstmr_id = customers.last.cstmr_id + 1;
  }
  final data = Customer(
    cstmr_id: cstmr_id,
    cstmr_name: cstmr_name,
    cartStatus: Status.NonActive,
    orderStatus: Status.NonActive,
  );
  data.create();
  printCustomerByID(customers.last.cstmr_id);
  pressEnterBack();
}

//Edit Customer ✅
void editCustomer(int cstmr_id) {
  var customer = Customer(
    cstmr_id: 0,
    cstmr_name: '',
    cartStatus: Status.NonActive,
    orderStatus: Status.NonActive,
  );
  var checkCustomer = getCustomerByID(cstmr_id);
  if (checkCustomer != null) {
    customer = checkCustomer;
  }
  printCustomerByID(cstmr_id);
  stdout.write('\nEnter New Name : ');
  String cstmr_name = stdin.readLineSync()!;
  clearTerminal();
  if (cstmr_name.isEmpty) {
    return;
  }
  customer.cstmr_name = cstmr_name;
  printCustomerByID(cstmr_id);
  pressEnterBack();
  return;
}

//delete Customer
void deleteCustomer(int cstmr_id) {
  if (orders.any(
    (element) =>
        element.cstmr_id == cstmr_id &&
        element.orderStatus != Status.Deliveried &&
        element.orderStatus != Status.Canceled,
  )) {
    print('This User Order is Pending !, You Cant Delete Account currently ');
    return;
  }
  customers.removeWhere((element) => element.cstmr_id == cstmr_id);
  customerCart.removeWhere((element) => element.cstmr_id == cstmr_id);
}

//order functoins ✅
void orderFunctions(int cstmr_id) {
  while (true) {
    print('=== $orderHeader ===\n');
    print('''
1 - Pending orders
2 - Delivered orders
3 - Canceled Orders
  - Press Enter To Back 
''');
    stdout.write("Enter Your Choice : ");
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        customerOrders(cstmr_id);
        break;
      case '2':
        customerDeliveries(cstmr_id);
        break;
      case '3':
        customerCanceled(cstmr_id);
        break;
      case '':
        return;
      default:
        print('Entered Wrong Choice !');
    }
  }
}

//customerOrders
void customerOrders(int cstmr_id) {
  var customer = Customer(
    cstmr_id: 0,
    cstmr_name: '',
    cartStatus: Status.NonActive,
    orderStatus: Status.NonActive,
  );
  while (true) {
    var checkCustomer = getCustomerByID(cstmr_id);
    if (checkCustomer != null) {
      customer = checkCustomer;
    }
    if (customer.orderStatus == Status.NonActive) {
      print('Empty Orders !');
      return;
    }
    printOrderOfCustomer(cstmr_id);
    stdout.write('\nEnter ID To View Order : ');
    int order_id;
    try {
      order_id = int.parse(stdin.readLineSync()!);
    } catch (e) {
      clearTerminal();
      return;
    }
    if (!orders.any((element) => element.order_id == order_id)) {
      clearTerminal();
      print('No Order Found At ID : $order_id');
      continue;
    }
    if (orders.any(
      (element) =>
          element.order_id == order_id &&
          (element.orderStatus == Status.Deliveried ||
              element.orderStatus == Status.Canceled),
    )) {
      clearTerminal();
      print('No Order Found At ID : $order_id');
      continue;
    }
    clearTerminal();
    bool exit = true;
    while (exit) {
      printEachOrderByID(cstmr_id, order_id);
      if (orders.any(
        (element) =>
            element.cstmr_id == cstmr_id &&
                element.order_id == order_id &&
                element.orderStatus == Status.Taken ||
            element.orderStatus == Status.OnGoing,
      )) {
        var order = orders.firstWhere(
          (element) => element.order_id == order_id,
        );
        var deliverBoy = DeliveryBoy(dboy_id: 0, dboy_name: '');
        var checkDeliveryBoy = getDeliveryBoyByID(order.dboy_id);
        if (checkDeliveryBoy != null) {
          deliverBoy = checkDeliveryBoy;
        }
        if (order.orderStatus == Status.OnGoing) {
          print(
            '\nYour product are Collected, ${deliverBoy.dboy_name} Is on the Way',
          );
        } else if (order.orderStatus == Status.Taken) {
          print(
            '\nThis order is Placed And Taken by : ${deliverBoy.dboy_name}',
          );
        }
        stdout.write('\nTrack Your Product (y) : ');
        String choice = stdin.readLineSync()!;
        clearTerminal();
        if (choice.toLowerCase().trim() == 'y') {
          print('coming soon...');
          pressEnterBack();
          exit = false;
        } else {
          exit = false;
        }
      } else {
        print('\nThis order is Approved, Wait For Taking This Order');
        stdout.write('\nCancel Order (y) : ');
        String choice = stdin.readLineSync()!;
        clearTerminal();
        if (choice.toLowerCase().trim() == 'y') {
          orders.forEach((element) {
            if (element.cstmr_id == cstmr_id && element.order_id == order_id) {
              element.orderStatus = Status.Canceled;
            }
          });
          print('The Order With ID : $order_id is Canceled');

          if (!orders.any(
            (element) =>
                element.cstmr_id == cstmr_id &&
                !(element.orderStatus == Status.Canceled),
          )) {
            customer.orderStatus = Status.NonActive;
          }

          exit = false;
        } else {
          clearTerminal();
          exit = false;
        }

        exit = false;
      }
    }
  }
}

//mail of customer for OTP
void customerDeliveries(int cstmr_id) {
  var deliveredOrders = orders
      .where(
        (o) => o.cstmr_id == cstmr_id && o.orderStatus == Status.Deliveried,
      )
      .toList();

  if (deliveredOrders.isEmpty) {
    print('No delivered orders found ');
    return;
  }
  printAllDeliveredOrders(cstmr_id);
  stdout.write('Enter ID To View Order : ');
  int order_id;
  try {
    order_id = int.parse(stdin.readLineSync()!);
  } catch (e) {
    clearTerminal();
    return;
  }
  if (!orders.any((element) => element.order_id == order_id)) {
    print('The ID you Entered Is Wrong !');
    return;
  }
  clearTerminal();
  printOrderDetails(order_id);
  pressEnterBack();
  clearTerminal();
}

//customers cancled orders
void customerCanceled(int cstmr_id) {
  var deliveredOrders = orders
      .where((o) => o.cstmr_id == cstmr_id && o.orderStatus == Status.Canceled)
      .toList();

  if (deliveredOrders.isEmpty) {
    print('No Canceled orders found ');
    return;
  }
  printAllCanceledOrders(cstmr_id);
  stdout.write('Enter ID To View Order : ');
  int order_id;
  try {
    order_id = int.parse(stdin.readLineSync()!);
  } catch (e) {
    clearTerminal();
    return;
  }
  if (!orders.any((element) => element.order_id == order_id)) {
    print('The ID you Entered Is Wrong !');
    return;
  }
  clearTerminal();
  printOrderDetails(order_id);
  pressEnterBack();
  clearTerminal();
}
