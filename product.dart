import 'dart:io';
import 'back.dart';
import 'database.dart';
import 'functions.dart';

//main product✅
void product(int rst_id) {
  while (true) {
    try {
      print('=== $productHeader ===\n');
      printAllProductsOfRestuarent(rst_id);
      print('''
\n1 - Add item to menu
2 - Create New Product
3 - Remove item
4 - Edit 
  - press enter to back 
''');
      stdout.write('Enter Your Choice : ');
      String choice = stdin.readLineSync()!;
      clearTerminal();
      switch (choice) {
        case '1':
          addItemToMenu(rst_id);
          break;
        case '2':
          createProduct();
          break;
        case '3':
          deleteProductFromResturentProducts(rst_id);
          break;
        case '4':
          editProduct(rst_id);
          break;
        case '':
          return;
        default:
      }
    } catch (e) {}
  }
}

//create product ✅
void createProduct() {
  while (true) {
    print('=== $productHeader ===\n');
    stdout.write('Enter Product Name  : ');
    String prdct_name = stdin.readLineSync()!;
    clearTerminal();
    if (prdct_name.isEmpty) {
      return;
    }
    int prdct_id = 10;
    if (products.isNotEmpty) {
      prdct_id = products.last.prdct_id + 1;
    }
    final data = Product(
      prdct_id: prdct_id,
      prdct_name: prdct_name,
      status: Status.NonActive,
    );
    data.create();
    printProductByID(products.last.prdct_id);
    pressEnterBack();
    return;
  }
}

//add product to menu✅
void addItemToMenu(int rst_id) {
  while (true) {
    if (!products.any((element) => element.status == Status.NonActive)) {
      print('Sorry There Is No Product to Add !, You need To create One');
      return;
    }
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

//edit product✅
void editProduct(int rst_id) {
  while (true) {
    print('=== $productHeader ===\n');
    printAllProductsOfRestuarent(rst_id);
    stdout.write('Enter ID Of Product : ');
    int prdct_id;
    try {
      prdct_id = int.parse(stdin.readLineSync()!);
    } catch (e) {
      clearTerminal();
      return;
    }
    if (!restuarentProducts.any(
      (element) => element.rst_id == rst_id && element.prdct_id == prdct_id,
    )) {
      clearTerminal();
      print('Product Not found ! at ID : $prdct_id');
      continue;
    }
    if (orders.any(
      (element) =>
          element.prdct_id == prdct_id &&
          element.rst_id == rst_id &&
          element.orderStatus != Status.Canceled &&
          element.orderStatus != Status.Deliveried,
    )) {
      clearTerminal();
      print('This Product Cant Edit NOW !, it is Ordered by Customer.');
      return;
    }
    clearTerminal();
    bool exit = true;
    while (exit) {
      print('=== $productHeader ===\n');
      var restuarentProduct = restuarentProducts.firstWhere(
        (element) => element.prdct_id == prdct_id && element.rst_id == rst_id,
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
      print('''
  - ID    : ${restuarentProduct.prdct_id}
  - Name  : ${product.prdct_name} 
1 - Qnty  : ${restuarentProduct.quantity}
2 - Price : ${restuarentProduct.price}
''');
      stdout.write('Enter Choice : ');
      String choice = stdin.readLineSync()!;
      clearTerminal();
      switch (choice) {
        case '1':
          print('=== $productHeader ===\n');
          print('Current Qnty   : ${restuarentProduct.quantity}');
          stdout.write('Enter New Qnty : ');
          int quantity;
          try {
            quantity = int.parse(stdin.readLineSync()!);
          } catch (e) {
            continue;
          }
          restuarentProduct.quantity = quantity;
          clearTerminal();
          break;
        case '2':
          print('=== $productHeader ===\n');
          print('Current price   : ${restuarentProduct.price}');
          stdout.write('Enter New price : ');
          double price;
          try {
            price = double.parse(stdin.readLineSync()!);
          } catch (e) {
            continue;
          }
          restuarentProduct.price = price;
          clearTerminal();
          break;
        case '':
          clearTerminal();
          exit = false;
        default:
          clearTerminal();
          print('invalid choice !');
      }
    }
  }
}

//remove product from list
void deleteProductFromResturentProducts(int rst_id) {
  while (true) {
    if (!restuarentProducts.any((element) => element.rst_id == rst_id)) {
      clearTerminal();
      print('There is No Products Added !,You Need To Add item from Add Menu');
      return;
    }
    try {
      print('=== $productHeader ===\n');
      printAllProductsOfRestuarent(rst_id);
      stdout.write('\nEnter ID of Product You Want To Remove : ');
      int prdct_id;
      try {
        prdct_id = int.parse(stdin.readLineSync()!);
      } catch (e) {
        clearTerminal();
        return;
      }
      if (!restuarentProducts.any(
        (element) => element.prdct_id == prdct_id && element.rst_id == rst_id,
      )) {
        clearTerminal();
        print('The product with ID : $prdct_id is not Exists !');
        continue;
      }
      if (orders.any(
        (element) =>
            element.prdct_id == prdct_id &&
            element.orderStatus != Status.Deliveried &&
            element.orderStatus != Status.Canceled,
      )) {
        clearTerminal();
        print('You Cant Remove Product !, it is Ordered BY Customers');
        continue;
      }
      restuarentProducts.removeWhere(
        (element) => element.prdct_id == prdct_id && element.rst_id == rst_id,
      );
      clearTerminal();
    } catch (e) {
      clearTerminal();
      return;
    }
  }
}
