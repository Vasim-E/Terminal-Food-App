//Status for the products
import 'dart:io';
import 'database.dart';

//Headers
String mainHeader = 'Zomato';
String loginHeader = 'Zomato LogIn';
String signHeader = 'Zomato SignUp';
String dashboardHeader = 'Zomato Dashboard';
String restuarentHeader = 'Restuarent';
String customerHeader = 'Customer';
String productHeader = 'Product';
String orderHeader = 'Order';
String cartHeader = 'Cart';
String adminHeader = 'Admin';
String deliveryBoyHeader = 'Delivery boy';

//status
enum Status {
  NonActive,
  Active,
  Approved,
  Deliveried,
  Canceled,
  Taken,
  OnGoing,
  Collected,
  CantDeliver,
}

//getting customer
Customer? getCustomerByID(int cstmr_id) {
  try {
    var customer = customers.firstWhere(
      (element) => element.cstmr_id == cstmr_id,
    );
    return customer;
  } catch (e) {
    return null;
  }
}

//getting product
Product? getProductByID(int prdct_id) {
  try {
    var product = products.firstWhere(
      (element) => element.prdct_id == prdct_id,
    );
    return product;
  } catch (e) {
    return null;
  }
}

//getting restuarent
Restuarent? getRestuarentByID(int rst_id) {
  try {
    var restuarent = restuarents.firstWhere(
      (element) => element.rst_id == rst_id,
    );
    return restuarent;
  } catch (e) {
    return null;
  }
}

//getting seliveryboy by id
DeliveryBoy? getDeliveryBoyByID(int dboy_id) {
  try {
    var deliveryBoy = deliveryBoys.firstWhere(
    (element) => element.dboy_id == dboy_id,
  );
  return deliveryBoy;
  } catch (e) {
    return null;
  }
  
}

//get quantity of products
int getQuantityByProductId(int rst_id, int prdct_id) {
  int quantity;
  var Qnty = restuarentProducts.firstWhere(
    (element) => element.prdct_id == prdct_id && element.rst_id == rst_id,
  );
  quantity = Qnty.quantity;
  return quantity;
}

//abstract class Contains id/name this is complusary for all model
abstract class User {
  int id;
  String name;
  User({required this.id, required this.name});
}

//mixin user functions create/update/edit/view
mixin UserFuntions {
  create();
  // edit(int id);
  // delete(int id);
}

//mixin of Customer add product to buy
mixin CustomerFunctions {
  addProductToCart();
}

//mixin for adding products to restuarents
mixin RestuarentFunctions {
  addRestuarentProducts({
    required int rst_id,
    required int prdct_id,
    required int quantity,
    required double price,
  }) {
    var product = products.firstWhere(
      (element) => element.prdct_id == prdct_id,
    );
    restuarentProducts.add(
      RestuarentProduct(
        rst_id: rst_id,
        prdct_id: prdct_id,
        quantity: quantity,
        price: price,
      ),
    );
    product.status = Status.Active;
  }
}

//classes of Restuarent/Customer/Product
class Restuarent extends User with UserFuntions, RestuarentFunctions {
  int rst_id;
  String rst_name;
  Restuarent({required this.rst_id, required this.rst_name})
    : super(id: rst_id, name: rst_name);

  @override
  create() {
    restuarents.add(Restuarent(rst_id: this.rst_id, rst_name: this.rst_name));
  }
}

class Customer extends User with UserFuntions {
  int cstmr_id;
  String cstmr_name;
  Status cartStatus;
  Status orderStatus;
  Customer({
    required this.cstmr_id,
    required this.cstmr_name,
    required this.cartStatus,
    required this.orderStatus,
  }) : super(id: cstmr_id, name: cstmr_name);
  @override
  create() {
    customers.add(
      Customer(
        cstmr_id: this.cstmr_id,
        cstmr_name: this.cstmr_name,
        cartStatus: this.cartStatus,
        orderStatus: this.orderStatus,
      ),
    );
  }
}

class Product extends User with UserFuntions {
  int prdct_id;
  String prdct_name;
  Status status;
  Product({
    required this.prdct_id,
    required this.prdct_name,
    required this.status,
  }) : super(id: prdct_id, name: prdct_name);

  @override
  create() {
    products.add(
      Product(
        prdct_id: this.prdct_id,
        prdct_name: this.prdct_name,
        status: this.status,
      ),
    );
  }
}

class DeliveryBoy extends User with UserFuntions {
  int dboy_id;
  String dboy_name;
  DeliveryBoy({required this.dboy_id, required this.dboy_name})
    : super(id: dboy_id, name: dboy_name);
  @override
  create() {
    deliveryBoys.add(
      DeliveryBoy(dboy_id: this.dboy_id, dboy_name: this.dboy_name),
    );
  }
}

class CustomerMail {
  int cstmr_id;
  int mail_id;
  String mail;
  Status mailStatus;
  CustomerMail({
    required this.mail_id,
    required this.cstmr_id,
    required this.mail,
    required this.mailStatus,
  });
}

//this class is for adding product to restuarent as a model
class RestuarentProduct {
  int rst_id;
  int prdct_id;
  int quantity;
  double price;

  RestuarentProduct({
    required this.rst_id,
    required this.prdct_id,
    required this.quantity,
    required this.price,
  });
}

//this class is for adding product to cart as a model
class CustomerCart with CustomerFunctions {
  int cstmr_id;
  int rst_id;
  int prdct_id;
  int quantity;
  CustomerCart({
    required this.cstmr_id,
    required this.rst_id,
    required this.prdct_id,
    required this.quantity,
  });

  @override
  addProductToCart() {
    {
      for (var restuarent in restuarentProducts) {
        if (restuarent.rst_id == rst_id && restuarent.prdct_id == prdct_id) {
          restuarent.quantity -= quantity;
        }
      }

      customerCart.add(
        CustomerCart(
          cstmr_id: this.cstmr_id,
          rst_id: this.rst_id,
          prdct_id: this.prdct_id,
          quantity: this.quantity,
        ),
      );
    }
  }
}

//order class
class Orders {
  int order_id;
  int cstmr_id;
  int rst_id;
  int prdct_id;
  int quantity;
  Status orderStatus;
  int dboy_id;
  Orders({
    required this.order_id,
    required this.cstmr_id,
    required this.rst_id,
    required this.prdct_id,
    required this.quantity,
    required this.orderStatus,
    required this.dboy_id,
  });
}

//clearterminal
void clearTerminal() {
  //chat gpt
  // ANSI escape code to clear screen and move cursor to top
  print('\x1B[2J\x1B[0;0H');
}

//enter pressing
void pressEnterBack() {
  stdout.write('\nPress Enter To BACK');
  stdin.readLineSync()!;
  clearTerminal();
}

//error message
void errorMessage() {
  print('error');
}

//
