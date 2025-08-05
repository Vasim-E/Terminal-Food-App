import 'back.dart';

//Lists of Storing All
//list of products
List<Product> products = [
  Product(prdct_id: 10, prdct_name: '2 Piece Broast', status: Status.Active),
  Product(prdct_id: 11, prdct_name: '4 Piece Broast', status: Status.Active),
  Product(prdct_id: 12, prdct_name: '8 Piece Broast', status: Status.Active),
  Product(prdct_id: 13, prdct_name: '16 Piece Broast', status: Status.Active),
];

//list of restuarents
List<Restuarent> restuarents = [
  Restuarent(rst_id: 1000, rst_name: 'ChickBuck'),
];

//list of customers
List<Customer> customers = [
  Customer(
    cstmr_id: 1000,
    cstmr_name: 'Vasim E',
    cartStatus: Status.NonActive,
    orderStatus: Status.Active,
  ),
];

//List of Delivery boy
List<DeliveryBoy> deliveryBoys = [
  // DeliveryBoy(dboy_id: 1000, dboy_name: 'Rahul K'),
  // DeliveryBoy(dboy_id: 1001, dboy_name: 'Arun P'),
];

//list of products that in resturaents
List<RestuarentProduct> restuarentProducts = [
  RestuarentProduct(rst_id: 1000, prdct_id: 10, quantity: 99, price: 149),
  RestuarentProduct(rst_id: 1000, prdct_id: 11, quantity: 99, price: 289),
  RestuarentProduct(rst_id: 1000, prdct_id: 12, quantity: 99, price: 549),
  RestuarentProduct(rst_id: 1000, prdct_id: 13, quantity: 100, price: 1049),
];

//list of cart items of customers
List<CustomerCart> customerCart = [
  
];

//list of Orders Placed All Time
List<Orders> orders = [];

//list of noitfication /Mail of Customer
List<CustomerMail> customermails = [];
