import 'dart:io';
import 'back.dart';
import 'database.dart';
import 'functions.dart';
import 'product.dart';

//creating
//restuarent create page ✅
void createRestuarent() {
  print('=== $restuarentHeader ===\n');
  stdout.write('Restuarent Name : ');
  String rst_name = stdin.readLineSync()!;
  if (rst_name.isEmpty) {
    clearTerminal();
    return;
  }
  print('');
  // stdout.write('\nDo you want to add items (y/n): ');
  // String choice = stdin.readLineSync()!;
  // clearTerminal();
  // switch (choice) {
  //   case 'y':
  //     addRestuarentProducts(restuarents.last.rst_id + 1);
  //     break;
  //   case 'n':
  //     break;
  //   default:
  //     print('You Choosed Nothing !');
  // }
  int rst_id = 1000;
  if (restuarents.isNotEmpty) {
    rst_id = restuarents.last.rst_id + 1;
  }
  final data = Restuarent(rst_id: rst_id, rst_name: rst_name);
  data.create();
  product(rst_id);
  printRestuarentbyID(restuarents.last.rst_id);
  pressEnterBack();
}

//page after logging restuarent
void restuarentLoggedPage(int rst_id) {
  // var customer = getCustomerByID(cstmr_id);
  while (true) {
    printRestuarentbyID(rst_id);
    print('''

1 - Edit
2 - Orders
3 - Products
4 - Reports
5 - Logout
6 - Delete

- Press Enter Back 
''');
    stdout.write('Enter Your Choice : ');
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        editRestuarent(rst_id);
        break;
      case '2':
        //orders
        resturaentOrders(rst_id);
        break;
      case '3':
        //retuarent product functions
        product(rst_id);
        break;
      case '4':
        //reports of restuarent
        restuarentreports(rst_id);
        break;
      case '5':
        return;
      case '6':
        deleteRestuarent(rst_id);
        break;
      default:
        print('You Choosed Nothing !');
    }
  }
}

//adding products of restuarents✅
void addRestuarentProducts(int rst_id) {
  while (true) {
    try {
      print('=== $productHeader ===\n');
      printAllNonAddedItemOfRestuarent(rst_id);

      stdout.write('\nEnter ID of Product You Want To Add : ');
      int prdct_id = int.parse(stdin.readLineSync()!);
      if (!products.any((element) => element.prdct_id == prdct_id)) {
        clearTerminal();
        print('The product with ID : $prdct_id is not Exists !');
        continue;
      }

      if (restuarentProducts.any(
        (element) => element.rst_id == rst_id && element.prdct_id == prdct_id,
      )) {
        clearTerminal();
        print('Same Product Added Already !');
        continue;
      }
      stdout.write('\nEnter Quantity of the Product       : ');
      int quantity = int.parse(stdin.readLineSync()!);

      stdout.write('Enter the Price : ');
      double price = double.parse(stdin.readLineSync()!);
      clearTerminal();
      restuarentProducts.add(
        RestuarentProduct(
          rst_id: rst_id,
          prdct_id: prdct_id,
          quantity: quantity,
          price: price,
        ),
      );
      var product = Product(
        prdct_id: 0,
        prdct_name: '',
        status: Status.NonActive,
      );
      var checkProduct = getProductByID(prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }
      product.status = Status.Active;
    } catch (e) {
      clearTerminal();
      return;
    }
  }
}

//loging restuarent ✅
void loginRestuarent() {
  while (true) {
    try {
      print('=== $restuarentHeader ===\n');
      stdout.write('Enter ID : ');
      int rst_id = int.parse(stdin.readLineSync()!);
      clearTerminal();
      if (!restuarents.any((element) => element.rst_id == rst_id)) {
        print('Restuarent not found at ID : $rst_id');
        continue;
      }
      restuarentLoggedPage(rst_id);
      return;
    } catch (e) {
      clearTerminal();
      return;
    }
  }
}

//Edit restuarent ✅
void editRestuarent(int rst_id) {
  var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
  var checkrestuarent = getRestuarentByID(rst_id);
  if (checkrestuarent != null) {
    restuarent = checkrestuarent;
  }
  print('=== $restuarentHeader ===\n');
  print('''
- ID   : ${restuarent.rst_id}
- Name : ${restuarent.rst_name}
''');
  stdout.write('\nEnter New Name : ');
  String rst_name = stdin.readLineSync()!;
  clearTerminal();
  if (rst_name.isEmpty) {
    return;
  }
  restuarent.rst_name = rst_name;
  printRestuarentbyID(rst_id);
  pressEnterBack();
  return;
}

//delete Restuarent ✅
void deleteRestuarent(int rst_id) {
  if (orders.any(
    (element) =>
        element.rst_id == rst_id &&
        element.orderStatus != Status.Deliveried &&
        element.orderStatus != Status.Canceled,
  )) {
    clearTerminal();
    print(
      'You Cant Delete Your Resturent Currently ! ,Some Orders Are Pending',
    );
    return;
  }
  restuarents.removeWhere((element) => element.rst_id == rst_id);
  customerCart.removeWhere((element) => element.rst_id == rst_id);
  restuarentProducts.removeWhere((element) => element.rst_id == rst_id);
}

// Restaurant Reports
void restuarentreports(int rst_id) {
  int noOfSales = 0;
  double totalSaleAmount = 0;
  int totalOrder = 0;
  int order_id_check = 0;
  int productSale = 0;
  int canceledOrders = 0;
  int onGoingOrders = 0;

  var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
  var checkrestuarent = getRestuarentByID(rst_id);
  if (checkrestuarent != null) {
    restuarent = checkrestuarent;
  }
  var rstProducts = restuarentProducts
      .where((p) => p.rst_id == rst_id)
      .toList();

  for (var order in orders) {
    if (order.rst_id == rst_id) {
      var restuarentProduct = rstProducts.firstWhere(
        (element) => element.prdct_id == order.prdct_id,
      );

      totalOrder++;

      if (order_id_check != order.order_id) {
        noOfSales++;
      }

      if (order.orderStatus == Status.Deliveried) {
        totalSaleAmount += restuarentProduct.price * order.quantity;
        productSale++;
      } else if (order.orderStatus == Status.Canceled) {
        canceledOrders++;
      } else if (order.orderStatus == Status.OnGoing) {
        onGoingOrders++;
      }

      order_id_check = order.order_id;
    }
  }
  print('=== ${restuarent.rst_name} - REPORT ===\n');
  print('= Menu =');
  printAllProductsOfRestuarent(rst_id);

  print('\nTotal Orders        : $totalOrder');
  print('Total Sales         : $noOfSales');
  print('Total Product Sale  : $productSale');
  print('Total Collection    : ₹${totalSaleAmount.toStringAsFixed(2)}');
  print('Canceled Orders     : $canceledOrders');
  print('Orders Ongoing      : $onGoingOrders');

  pressEnterBack();
}

//restuarent orders✅
void resturaentOrders(int rst_id) {
  while (true) {
    print('=== $restuarentHeader ===\n');
    print('''
1 - Pending Orders
2 - Ongoing Orders
3 - Delivered Orders
3 - Canceled Orders
  - press enter to back 
''');
    stdout.write('Enter you choice : ');
    String choice = stdin.readLineSync()!;
    clearTerminal();
    switch (choice) {
      case '1':
        printPendingRestuarentOrders(rst_id);
        break;
      case '2':
        printOngoingRestuarentOrders(rst_id);
        break;
      case '3':
        printDeliveredRestuarentOrders(rst_id);
        break;
      case '4':
        printCanceledRestuarentOrders(rst_id);
        break;
      case '':
        return;
      default:
        print('Entered Invaid Choice !');
        continue;
    }
    pressEnterBack();
  }
}

//
