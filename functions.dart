import 'back.dart';
import 'database.dart';

//printing
//restuarent
void printRestuarentbyID(int rst_id) {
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

  print('=== $productHeader ===\n');

  if (!restuarentProducts.any((element) => element.rst_id == rst_id)) {
    print('Products Not Added Yet !');
  } else {
    print('ID   | Name                | Qnty');
    print('-----+---------------------+------');

    int i = 0;
    for (var element in restuarentProducts) {
      if (element.rst_id == rst_id) {
        var product = Product(
          prdct_id: 0,
          prdct_name: '',
          status: Status.NonActive,
        );
        var checkProduct = getProductByID(element.prdct_id);
        if (checkProduct != null) {
          product = checkProduct;
        }

        // Format fields with fixed width
        String id = element.prdct_id.toString().padRight(5);
        String name = product.prdct_name.padRight(20);
        String qnty = element.quantity.toString().padRight(5);

        print('$id| $name| $qnty');
        i++;
      }
    }
    print('\nTotal Products : $i');
  }
}

//customer
void printCustomerByID(int cstmr_id) {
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
  print('=== $customerHeader ===\n');
  print('''
- ID   : ${customer.cstmr_id}
- Name : ${customer.cstmr_name}
- Cart : ${customer.cartStatus.name}
''');
}

//product
void printProductByID(int prdct_id) {
  var product = Product(prdct_id: 0, prdct_name: '', status: Status.NonActive);
  var checkProduct = getProductByID(prdct_id);
  if (checkProduct != null) {
    product = checkProduct;
  }
  print('=== $productHeader ===\n');
  print('''
- ID   : ${product.prdct_id}
- Name : ${product.prdct_name}
''');
}

//print restuarent by product
void printRestuarentByProduct(int prdct_id) {
  var product = Product(prdct_id: 0, prdct_name: '', status: Status.NonActive);
  var checkProduct = getProductByID(prdct_id);
  if (checkProduct != null) {
    product = checkProduct;
  }
  print('=== ${product.prdct_name} - Restaurants ===\n');

  print('ID    | Name                  | Price');
  print('------+-----------------------+--------');

  int count = 0;
  for (var element in restuarentProducts) {
    if (element.quantity <= 0) continue;

    if (element.prdct_id == prdct_id) {
      var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
      var checkrestuarent = getRestuarentByID(element.rst_id);
      if (checkrestuarent != null) {
        restuarent = checkrestuarent;
      }

      String id = element.rst_id.toString().padRight(6);
      String name = restuarent.rst_name.padRight(22);
      String price = element.price.toStringAsFixed(2).padLeft(6);

      print('$id| $name| ₹$price');
      count++;
    }
  }

  if (count == 0) {
    print('No restaurants have added this product.');
  } else {
    print('\nTotal Restaurants : $count');
  }
}

//print Cart
void printCartByID(int cstmr_id) {
  CartIsEmpty(cstmr_id);
  print('=== $cartHeader ===\n');

  int i = 0;

  // Table header
  print(
    'ID   | Name                | Restaurant          | Qnty | Unit Price  | Total Price',
  );
  print(
    '-----+---------------------+---------------------+------|-------------|-------------',
  );

  double totalAmount = 0;
  print(customerCart.length.toString());
  for (var cartProduct in customerCart) {
    if (cartProduct.cstmr_id == cstmr_id) {
      var product = Product(
        prdct_id: 0,
        prdct_name: '',
        status: Status.NonActive,
      );
      var checkProduct = getProductByID(cartProduct.prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }
      var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
      var checkrestuarent = getRestuarentByID(cartProduct.rst_id);
      if (checkrestuarent != null) {
        restuarent = checkrestuarent;
      }
      var restuarentProduct = restuarentProducts.firstWhere(
        (element) =>
            element.prdct_id == cartProduct.prdct_id &&
            element.rst_id == cartProduct.rst_id,
      );

      String id = cartProduct.prdct_id.toString().padRight(5);
      String name = product.prdct_name.padRight(20);
      String rst = restuarent.rst_name.padRight(20);
      String qty = cartProduct.quantity.toString().padLeft(4);
      String unitPrice = restuarentProduct.price.toStringAsFixed(2).padLeft(10);
      double itemTotal = restuarentProduct.price * cartProduct.quantity;
      String totalPrice = itemTotal.toStringAsFixed(2).padLeft(11);

      print('$id| $name| $rst| $qty | ₹$unitPrice | ₹$totalPrice');
      totalAmount += itemTotal;
      i++;
    }
  }

  if (i == 0) {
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
    customer.cartStatus = Status.NonActive;
    return;
  } else {
    print('\nTotal Amount to Pay : ₹${totalAmount.toStringAsFixed(2)}');
    print('Total Items Added   : $i');
  }
}

//all products
void printAllProducts() {
  print('ID    -   Name');
  print('--------------------------');

  int count = 0;
  for (var product in products) {
    String id = product.prdct_id.toString().padRight(5);
    String name = product.prdct_name;
    print('$id -   $name');
    count++;
  }

  print('\nTotal Products : $count');
}

//all active products
void printAllActiveProducts() {
  print('ID    -   Name');
  print('--------------------------');
  int count = 0;
  for (var product in products) {
    if (product.status == Status.Active) {
      String id = product.prdct_id.toString().padRight(5);
      String name = product.prdct_name;
      print('$id -   $name');
      count++;
    }
  }

  print('\nTotal Active Products : $count');
}

//all non Active products
void printAllNonActiveProducts() {
  print('=== Out of Stock Products ===\n');

  if (!products.any((element) => element.status == Status.NonActive)) {
    print('No Out of Stock Products!\n');
    return;
  }

  print('ID    -   Name');
  print('--------------------------');

  int count = 0;
  for (var product in products) {
    if (product.status == Status.NonActive) {
      String id = product.prdct_id.toString().padRight(5);
      String name = product.prdct_name;
      print('$id -   $name');
      count++;
    }
  }

  print('\nTotal Out of Stock Products : $count');
}

//print all restuarents
void printAllRestuarents() {
  print('=== All Restaurants ===\n');

  print('ID   | Name');
  print('-----+-------------------------');

  int count = 0;
  for (var restuarent in restuarents) {
    String id = restuarent.rst_id.toString().padRight(5);
    String name = restuarent.rst_name.padRight(25);
    print('$id| $name');
    count++;
  }

  if (count == 0) {
    print('No restaurants found.');
  } else {
    print('\nTotal Restaurants : $count');
  }
}

//checking the cart is empty or not ?
void CartIsEmpty(int cstmr_id) {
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
  if (!customerCart.any((element) => element.cstmr_id == cstmr_id)) {
    customer.cartStatus = Status.NonActive;
  }
}

//printing the items that not added to a resturant
void printAllNonAddedItemOfRestuarent(int rst_id) {
  print('ID    -   Name');
  print('--------------------------');

  int count = 0;
  for (var product in products) {
    if (restuarentProducts.any(
      (element) =>
          element.rst_id == rst_id && element.prdct_id == product.prdct_id,
    )) {
      continue;
    }
    String id = product.prdct_id.toString().padRight(5);
    String name = product.prdct_name;
    print('$id -   $name');
    count++;
  }

  print('\nTotal Products : $count');
}

//printing al products of a resturent by id
void printAllProductsOfRestuarent(int rst_id) {
  if (!restuarentProducts.any((element) => element.rst_id == rst_id)) {
    print('Products Not Added Yet !');
  } else {
    print('ID   | Name                | Qnty');
    print('-----+---------------------+------');

    int i = 0;
    for (var element in restuarentProducts) {
      if (element.rst_id == rst_id) {
        var product = Product(
          prdct_id: 0,
          prdct_name: '',
          status: Status.NonActive,
        );
        var checkProduct = getProductByID(element.prdct_id);
        if (checkProduct != null) {
          product = checkProduct;
        }

        // Format fields with fixed width
        String id = element.prdct_id.toString().padRight(5);
        String name = product.prdct_name.padRight(20);
        String qnty = element.quantity.toString().padRight(5);

        print('$id| $name| $qnty');
        i++;
      }
    }
    print('\nTotal Products : $i');
  }
}

//print th eeach orders of a customer
void printOrdersByID(int cstmr_id) {
  int lastOrderId = -1;
  double orderTotal = 0;
  int itemCount = 0;

  for (var element in orders) {
    if (element.orderStatus == Status.Canceled) {
      continue;
    }
    if (element.cstmr_id == cstmr_id) {
      var product = Product(
        prdct_id: 0,
        prdct_name: '',
        status: Status.NonActive,
      );
      var checkProduct = getProductByID(element.prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }
      var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
      var checkrestuarent = getRestuarentByID(element.rst_id);
      if (checkrestuarent != null) {
        restuarent = checkrestuarent;
      }
      var restuarentProduct = restuarentProducts.firstWhere(
        (p) => p.prdct_id == element.prdct_id && p.rst_id == element.rst_id,
      );

      if (element.order_id != lastOrderId) {
        // Print summary of last order before starting new one
        if (lastOrderId != -1) {
          print(
            '--------------------------------------------------------------------------',
          );
          print('Total Amount to Pay : ₹${orderTotal.toStringAsFixed(2)}');
          print('Total Items         : $itemCount\n');
        }

        lastOrderId = element.order_id;
        orderTotal = 0;
        itemCount = 0;

        print(
          '\n=== Order ID: ${element.order_id} === ${element.orderStatus.name} ===',
        );
        print(
          'ID   | Name                  | Restaurant            | Qnty | Unit Price  | Total Price  ',
        );
        print(
          '-----+-----------------------+-----------------------+------|-------------|--------------',
        );
      }

      double unitPrice = restuarentProduct.price;
      double totalPrice = unitPrice * element.quantity;
      orderTotal += totalPrice;
      itemCount++;

      // Format each column
      String id = product.prdct_id.toString().padRight(5);
      String name = product.prdct_name.padRight(22);
      String rst = restuarent.rst_name.padRight(22);
      String qty = element.quantity.toString().padLeft(4);
      String unit = unitPrice.toStringAsFixed(2).padLeft(10);
      String total = totalPrice.toStringAsFixed(2).padLeft(11);

      print('$id| $name| $rst| $qty | ₹$unit | ₹$total');
    }
  }

  if (lastOrderId != -1) {
    print(
      '--------------------------------------------------------------------------',
    );
    print('Total Amount to Pay : ₹${orderTotal.toStringAsFixed(2)}');
    print('Total Items         : $itemCount');
  } else {
    print('No orders found for this customer.');
  }
}

//print each order by cstmrID and order ID
void printEachOrderByID(int cstmr_id, int order_id) {
  print('=== Order Details for Order ID: $order_id ===');
  var orderdetail = orders.firstWhere(
    (element) => element.cstmr_id == cstmr_id && element.order_id == order_id,
  );
  print('Status : ${orderdetail.orderStatus.name}\n');
  print(
    'ID   | Name                  | Restaurant            | Qnty | Unit Price  | Total Price',
  );
  print(
    '-----+-----------------------+-----------------------+------|-------------|-------------',
  );

  double totalAmount = 0;
  int itemCount = 0;

  for (var element in orders) {
    if (element.cstmr_id == cstmr_id && element.order_id == order_id) {
      var product = Product(
        prdct_id: 0,
        prdct_name: '',
        status: Status.NonActive,
      );
      var checkProduct = getProductByID(element.prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }
      var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
      var checkrestuarent = getRestuarentByID(element.rst_id);
      if (checkrestuarent != null) {
        restuarent = checkrestuarent;
      }
      var restuarentProduct = restuarentProducts.firstWhere(
        (rst) =>
            rst.rst_id == element.rst_id && rst.prdct_id == element.prdct_id,
      );

      double unitPrice = restuarentProduct.price;
      double totalPrice = unitPrice * element.quantity;
      totalAmount += totalPrice;
      itemCount++;

      String id = element.prdct_id.toString().padRight(5);
      String name = product.prdct_name.padRight(22);
      String rstName = restuarent.rst_name.padRight(22);
      String qty = element.quantity.toString().padLeft(4);
      String unit = unitPrice.toStringAsFixed(2).padLeft(10);
      String total = totalPrice.toStringAsFixed(2).padLeft(11);

      print('$id| $name| $rstName| $qty | ₹$unit | ₹$total');
    }
  }

  if (itemCount == 0) {
    print('No items found for this order.');
  } else {
    print('\nTotal Amount to Pay : ₹${totalAmount.toStringAsFixed(2)}');
    print('Total Items         : $itemCount');
  }
}

//print customer orders
void printOrderOfCustomer(int cstmr_id) {
  Map<int, int> orderItemCounts = {};
  print('=== Orders of Customer ID: $cstmr_id ===\n');
  for (var order in orders) {
    if (order.orderStatus == Status.Canceled ||
        order.orderStatus == Status.Deliveried) {
      continue;
    }
    if (order.cstmr_id == cstmr_id) {
      orderItemCounts[order.order_id] =
          (orderItemCounts[order.order_id] ?? 0) + 1;
    }
  }
  orderItemCounts.forEach((orderId, count) {
    print('  ➤ Order ID: $orderId | Items: $count');
  });

  print('\nTotal Orders : ${orderItemCounts.length}');
}

//print restuarent orders
void printPendingRestuarentOrders(int rst_id) {
  print('=== Approved Orders ===');

  int totalItems = 0;
  int lastOrderId = -1;
  int lastCustomerId = -1;

  for (var element in orders) {
    if (element.rst_id == rst_id &&
        (element.orderStatus == Status.Approved ||
            element.orderStatus == Status.Taken)) {
      var customer = Customer(
        cstmr_id: 0,
        cstmr_name: '',
        cartStatus: Status.NonActive,
        orderStatus: Status.NonActive,
      );
      var checkCustomer = getCustomerByID(element.cstmr_id);
      if (checkCustomer != null) {
        customer = checkCustomer;
      }
      var product = Product(
        prdct_id: 0,
        prdct_name: '',
        status: Status.NonActive,
      );
      var checkProduct = getProductByID(element.prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }

      // Print customer header if changed
      if (lastCustomerId != element.cstmr_id) {
        print('\nCustomer : ${customer.cstmr_name}');
        lastCustomerId = element.cstmr_id;
      }

      // Print order header if changed
      if (lastOrderId != element.order_id) {
        print('\nOrder ID : ${element.order_id}');
        lastOrderId = element.order_id;
      }
      if (element.orderStatus == Status.Taken) {
        var deliverBoy = DeliveryBoy(dboy_id: 0, dboy_name: '');
        var checkDeliveryBoy = getDeliveryBoyByID(element.dboy_id);
        if (checkDeliveryBoy != null) {
          deliverBoy = checkDeliveryBoy;
        }
        print('Order Taken By  : ${deliverBoy.dboy_name}');
      }
      // Print item row
      String item = product.prdct_name.padRight(25);
      String qnty = element.quantity.toString().padLeft(2);
      print('  ➤ Item: $item | Qty: $qnty');

      totalItems++;
    }
  }

  if (totalItems == 0) {
    clearTerminal();
    print('No approved orders found.');
  } else {
    print('\nTotal Items : $totalItems');
  }
}

//print restuarent orders
void printOngoingRestuarentOrders(int rst_id) {
  print('=== Ongoing Orders ===\n');

  int totalItems = 0;
  int lastOrderId = -1;
  int lastCustomerId = -1;

  for (var element in orders) {
    if (element.rst_id == rst_id && element.orderStatus == Status.OnGoing) {
      var customer = Customer(
        cstmr_id: 0,
        cstmr_name: '',
        cartStatus: Status.NonActive,
        orderStatus: Status.NonActive,
      );
      var checkCustomer = getCustomerByID(element.cstmr_id);
      if (checkCustomer != null) {
        customer = checkCustomer;
      }
      var product = Product(
        prdct_id: 0,
        prdct_name: '',
        status: Status.NonActive,
      );
      var checkProduct = getProductByID(element.prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }

      // Print customer only if different
      if (lastCustomerId != element.cstmr_id) {
        print('\nCustomer : ${customer.cstmr_name}');
        lastCustomerId = element.cstmr_id;
      }

      // Print order ID and delivery boy only once per order
      if (lastOrderId != element.order_id) {
        print('Order ID : ${element.order_id}');
        var deliverBoy = DeliveryBoy(dboy_id: 0, dboy_name: '');
        var checkDeliveryBoy = getDeliveryBoyByID(element.dboy_id);
        if (checkDeliveryBoy != null) {
          deliverBoy = checkDeliveryBoy;
        }
        print('Order Taken By : ${deliverBoy.dboy_name}');
        lastOrderId = element.order_id;
      }

      // Print item
      String item = product.prdct_name.padRight(25);
      String qty = element.quantity.toString().padLeft(2);
      String status = element.orderStatus.name.padRight(10);

      print('  ➤ Item: $item | Qty: $qty | Status: $status');

      totalItems++;
    }
  }

  if (totalItems == 0) {
    print('No ongoing orders found.');
  } else {
    print('\nTotal Items : $totalItems');
  }
}

//print delivered orders of restuarent
void printDeliveredRestuarentOrders(int rst_id) {
  print('=== Delivered Orders ===\n');

  int totalItems = 0;
  int lastOrderId = -1;
  int lastCustomerId = -1;

  for (var element in orders) {
    if (element.rst_id == rst_id && element.orderStatus == Status.Deliveried) {
      var customer = Customer(
        cstmr_id: 0,
        cstmr_name: '',
        cartStatus: Status.NonActive,
        orderStatus: Status.NonActive,
      );
      var checkCustomer = getCustomerByID(element.cstmr_id);
      if (checkCustomer != null) {
        customer = checkCustomer;
      }
      var product = Product(
        prdct_id: 0,
        prdct_name: '',
        status: Status.NonActive,
      );
      var checkProduct = getProductByID(element.prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }

      // Print customer only if different
      if (lastCustomerId != element.cstmr_id) {
        print('\nCustomer : ${customer.cstmr_name}');
        lastCustomerId = element.cstmr_id;
      }

      // Print order ID and delivery boy only once per order
      if (lastOrderId != element.order_id) {
        print('Order ID : ${element.order_id}');
        var deliverBoy = DeliveryBoy(dboy_id: 0, dboy_name: '');
        var checkDeliveryBoy = getDeliveryBoyByID(element.dboy_id);
        if (checkDeliveryBoy != null) {
          deliverBoy = checkDeliveryBoy;
        }
        print('Order Taken By : ${deliverBoy.dboy_name}');
        lastOrderId = element.order_id;
      }

      // Print item
      String item = product.prdct_name.padRight(25);
      String qty = element.quantity.toString().padLeft(2);
      String status = element.orderStatus.name.padRight(10);

      print('  ➤ Item: $item | Qty: $qty | Status: $status');

      totalItems++;
    }
  }

  if (totalItems == 0) {
    print('No Delivered orders found.');
  } else {
    print('\nTotal Items : $totalItems');
  }
}

//print restuarent orders
void printCanceledRestuarentOrders(int rst_id) {
  print('=== Canceled Orders ===\n');

  int totalItems = 0;
  int lastOrderId = -1;
  int lastCustomerId = -1;

  for (var element in orders) {
    if (element.rst_id == rst_id && element.orderStatus == Status.Canceled) {
      var customer = Customer(
        cstmr_id: 0,
        cstmr_name: '',
        cartStatus: Status.NonActive,
        orderStatus: Status.NonActive,
      );
      var checkCustomer = getCustomerByID(element.cstmr_id);
      if (checkCustomer != null) {
        customer = checkCustomer;
      }
      var product = Product(
        prdct_id: 0,
        prdct_name: '',
        status: Status.NonActive,
      );
      var checkProduct = getProductByID(element.prdct_id);
      if (checkProduct != null) {
        product = checkProduct;
      }

      // Print customer only if different
      if (lastCustomerId != element.cstmr_id) {
        print('Customer : ${customer.cstmr_name}');
        lastCustomerId = element.cstmr_id;
      }

      // Print order ID only if different
      if (lastOrderId != element.order_id) {
        print('Order ID : ${element.order_id}');
        lastOrderId = element.order_id;
      }

      // Print item line
      String item = product.prdct_name.padRight(25);
      String qty = element.quantity.toString().padLeft(2);
      String status = element.orderStatus.name.padRight(10);

      print('  ➤ Item: $item | Qty: $qty | Status: $status');

      totalItems++;
    }
  }

  if (totalItems == 0) {
    clearTerminal();
    print('No ongoing orders found.');
  } else {
    print('\nTotal Items : $totalItems');
  }
}

//printing delivery boy by ID
void printDeliveryBoyByID(int dboy_id) {
  var deliverBoy = DeliveryBoy(dboy_id: 0, dboy_name: '');
  var checkDeliveryBoy = getDeliveryBoyByID(dboy_id);
  if (checkDeliveryBoy != null) {
    deliverBoy = checkDeliveryBoy;
  }
  print('=== $deliveryBoyHeader ===\n');
  print('''
- ID   : ${deliverBoy.dboy_id}
- Name : ${deliverBoy.dboy_name}
''');
}

//print the order details
void printApprovedOrderByID(int order_id) {
  var matchingOrders = orders.where((o) => o.order_id == order_id).toList();

  if (matchingOrders.isEmpty) {
    print('No order found with ID: $order_id');
    return;
  }

  print('=== Order Details ===\n');
  print('Order ID : $order_id\n');

  // Table header
  print(
    'ID   | Name                 | Restaurant           | Qnty | Unit Price  | Total',
  );
  print(
    '-----+----------------------+----------------------+------|-------------|--------',
  );

  int totalItems = 0;
  double totalAmount = 0;

  for (var order in matchingOrders) {
    if (order.orderStatus != Status.Approved) continue;

    var product = Product(
      prdct_id: 0,
      prdct_name: '',
      status: Status.NonActive,
    );
    var checkProduct = getProductByID(order.prdct_id);
    if (checkProduct != null) {
      product = checkProduct;
    }
    var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
    var checkrestuarent = getRestuarentByID(order.rst_id);
    if (checkrestuarent != null) {
      restuarent = checkrestuarent;
    }
    var restuarentProduct = restuarentProducts.firstWhere(
      (e) => e.rst_id == order.rst_id && e.prdct_id == order.prdct_id,
    );

    String id = order.prdct_id.toString().padRight(4);
    String name = product.prdct_name.padRight(20);
    String rst = restuarent.rst_name.padRight(20);
    String qty = order.quantity.toString().padLeft(4);
    String unit = restuarentProduct.price.toStringAsFixed(2).padLeft(10);
    double lineTotal = restuarentProduct.price * order.quantity;
    String total = lineTotal.toStringAsFixed(2).padLeft(6);

    print('$id | $name | $rst | $qty | ₹$unit | ₹$total');

    totalItems++;
    totalAmount += lineTotal;
  }

  if (totalItems == 0) {
    print('\nNo approved items found in this order.');
  } else {
    print('\nTotal Items  : $totalItems');
    print('Total Amount : ₹${totalAmount.toStringAsFixed(2)}');
  }
}

//print a orderdetails
void printOrderDetails(int order_id) {
  var matchingOrders = orders.where((o) => o.order_id == order_id).toList();

  if (matchingOrders.isEmpty) {
    print('No order found with ID: $order_id');
    return;
  }

  print('=== Order Details ===\n');
  print('Order ID : $order_id');
  print('Order Status : ${matchingOrders.first.orderStatus.name}');
  if (matchingOrders.first.orderStatus != Status.Approved &&
      matchingOrders.first.orderStatus != Status.Canceled) {
    var deliverBoy = deliveryBoys.firstWhere(
      (element) => element.dboy_id == matchingOrders.first.dboy_id,
    );
    print('Order Handle By : ${deliverBoy.dboy_name}');
  }

  // Table header
  print(
    '\nID   | Name                 | Restaurant           | Qnty | Unit Price  | Total',
  );
  print(
    '-----+----------------------+----------------------+------|-------------|--------',
  );

  int totalItems = 0;
  double totalAmount = 0;

  for (var order in matchingOrders) {
    var product = Product(
      prdct_id: 0,
      prdct_name: '',
      status: Status.NonActive,
    );
    var checkProduct = getProductByID(order.prdct_id);
    if (checkProduct != null) {
      product = checkProduct;
    }
    var restuarent = Restuarent(rst_id: 0, rst_name: 'rst_name');
    var checkrestuarent = getRestuarentByID(order.rst_id);
    if (checkrestuarent != null) {
      restuarent = checkrestuarent;
    }
    var restuarentProduct = restuarentProducts.firstWhere(
      (e) => e.rst_id == order.rst_id && e.prdct_id == order.prdct_id,
    );

    String id = order.prdct_id.toString().padRight(4);
    String name = product.prdct_name.padRight(20);
    String rst = restuarent.rst_name.padRight(20);
    String qty = order.quantity.toString().padLeft(4);
    String unit = restuarentProduct.price.toStringAsFixed(2).padLeft(10);
    double lineTotal = restuarentProduct.price * order.quantity;
    String total = lineTotal.toStringAsFixed(2).padLeft(6);

    print('$id | $name | $rst | $qty | ₹$unit | ₹$total');

    totalItems++;
    totalAmount += lineTotal;
  }

  print('\nTotal Items  : $totalItems');
  print('Total Amount : ₹${totalAmount.toStringAsFixed(2)}');
}

//printing all approved orders id and no of items
void printAllApprovedOrdersAsList() {
  Map<int, List<Orders>> groupedOrders = {}; // order_id → list of orders

  for (var order in orders) {
    if (order.orderStatus == Status.Approved) {
      groupedOrders.putIfAbsent(order.order_id, () => []);
      groupedOrders[order.order_id]!.add(order);
    }
  }

  if (groupedOrders.isEmpty) {
    print('No approved orders found.');
    return;
  }

  groupedOrders.forEach((orderId, orderList) {
    var customer = Customer(
      cstmr_id: 0,
      cstmr_name: '',
      cartStatus: Status.NonActive,
      orderStatus: Status.NonActive,
    );
    var checkCustomer = getCustomerByID(orderList.first.cstmr_id);
    if (checkCustomer != null) {
      customer = checkCustomer;
    }
    int itemCount = orderList.length;

    print(
      '  ➤ Order ID: $orderId | Customer: ${customer.cstmr_name} | Items: $itemCount',
    );
  });

  print('\nTotal Approved Orders : ${groupedOrders.length}');
}

//printing all approved orders id and no of items
void printAllTakenOrdersAsListOfDeliveryBoy(int dboy_id) {
  Map<int, List<Orders>> groupedOrders = {}; // order_id → list of orders

  for (var order in orders) {
    if ((order.orderStatus == Status.Taken ||
            order.orderStatus == Status.OnGoing) &&
        order.dboy_id == dboy_id) {
      groupedOrders.putIfAbsent(order.order_id, () => []);
      groupedOrders[order.order_id]!.add(order);
    }
  }

  if (groupedOrders.isEmpty) {
    print('No approved orders found.');
    return;
  }

  groupedOrders.forEach((orderId, orderList) {
    var customer = Customer(
      cstmr_id: 0,
      cstmr_name: '',
      cartStatus: Status.NonActive,
      orderStatus: Status.NonActive,
    );
    var checkCustomer = getCustomerByID(orderList.first.cstmr_id);
    if (checkCustomer != null) {
      customer = checkCustomer;
    }
    int itemCount = orderList.length;

    print(
      '  ➤ Order ID: $orderId | Customer: ${customer.cstmr_name} | Items: $itemCount',
    );
  });

  print('\nTotal Taken Orders : ${groupedOrders.length}');
}

//printing all approved orders id and no of items
void printAllDeliveredOrdersAsListOfDeliveryBoy(int dboy_id) {
  Map<int, List<Orders>> groupedOrders = {}; // order_id → list of orders

  for (var order in orders) {
    if (order.orderStatus == Status.Deliveried && order.dboy_id == dboy_id) {
      groupedOrders.putIfAbsent(order.order_id, () => []);
      groupedOrders[order.order_id]!.add(order);
    }
  }

  if (groupedOrders.isEmpty) {
    print('No approved orders found.');
    return;
  }

  groupedOrders.forEach((orderId, orderList) {
    var customer = Customer(
      cstmr_id: 0,
      cstmr_name: '',
      cartStatus: Status.NonActive,
      orderStatus: Status.NonActive,
    );
    var checkCustomer = getCustomerByID(orderList.first.cstmr_id);
    if (checkCustomer != null) {
      customer = checkCustomer;
    }
    int itemCount = orderList.length;

    print(
      '  ➤ Order ID: $orderId | Customer: ${customer.cstmr_name} | Items: $itemCount',
    );
  });

  print('\nTotal Taken Orders : ${groupedOrders.length}');
}

//print taken ordres of a deliveryboy
void printDeliveryBoyTakenOrders() {}

void printAllDeliveredOrders(int cstmr_id) {
  // Filter all delivered orders of the customer
  var deliveredOrders = orders
      .where(
        (o) => o.cstmr_id == cstmr_id && o.orderStatus == Status.Deliveried,
      )
      .toList();

  if (deliveredOrders.isEmpty) {
    print('No delivered orders found for Customer ID: $cstmr_id');
    return;
  }

  // Group orders by order_id
  Map<int, int> orderSummary = {};

  for (var order in deliveredOrders) {
    orderSummary.update(
      order.order_id,
      (value) => value + 1,
      ifAbsent: () => 1,
    );
  }

  print('=== Delivered Orders of Customer ID: $cstmr_id ===\n');
  print('Summary:');

  orderSummary.forEach((orderID, itemCount) {
    print('  ➤ Order ID: $orderID | Items: $itemCount');
  });

  print('\nTotal Delivered Orders : ${orderSummary.length}');
}

//print all delivered orders of customer
void printAllCanceledOrders(int cstmr_id) {
  var deliveredOrders = orders
      .where((o) => o.cstmr_id == cstmr_id && o.orderStatus == Status.Canceled)
      .toList();

  if (deliveredOrders.isEmpty) {
    print('No delivered orders found for Customer ID: $cstmr_id');
    return;
  }

  // Group orders by order_id
  Map<int, int> orderSummary = {};

  for (var order in deliveredOrders) {
    orderSummary.update(
      order.order_id,
      (value) => value + 1,
      ifAbsent: () => 1,
    );
  }

  print('=== Delivered Orders of Customer ID: $cstmr_id ===\n');
  print('Summary:');

  orderSummary.forEach((orderID, itemCount) {
    print('  ➤ Order ID: $orderID | Items: $itemCount');
  });

  print('\nTotal Delivered Orders : ${orderSummary.length}');
}
