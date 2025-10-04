class ApiUrls {
  static const baseUrl = 'http://motormend.jineecs.in/api/';

  static const auth = 'Auth';
  static const signIn = '$auth/login';
  static const resetPassword = '$auth/reset';

  static const products = 'Product';
  static const searchProducts = '$products/searchProduct';
  static const getProducts = '$products/suggestProduct';
  static const getProductStockRate = '$products/itemRateStock';

  static const masters = 'Master';
  static const getCustomers = '$masters/customer';
  static const getSalesmen = '$masters/salesmen';
  static const getCompanies = '$masters/itemcompany';

  static const order = 'Order';
  static const getCartItems = '$order/cartItem';
  static const addUpdateCartItem = '$order/addItem';
  static const removeCartItem = '$order/removeItem';
  static const placeOrder = '$order/placeOrder';
  static const orders = '$order/orders';

  static const invoices = 'Invoice';
  static const getInvoices = '$invoices/getInvoice';
  static const getInvoicePdf = '$invoices/getInvoicePDF';
  static const getInvoiceDetails = '$invoices/getInvoiceDetail';
  static const getOutstanding = '$invoices/getOutstanding';
  static const getOutstandingPdf = '$invoices/getOutstandingPDF';

  static const ledger = 'Ledger';
  static const getLedgers = '$ledger/data';
  static const getLedgerPdf = '$ledger/GeneratePDF';
}
