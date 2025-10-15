

// ignore_for_file: constant_identifier_names

enum ChatType{
  Buying,
  Selling
}

enum BannerMediaType {
  Vid,
  Img
}

enum ComeFrom{
  Orders,
  Other,
  Category_Selection,
  Job_Detail,
  MyPosts,
}

enum BannerType{
  T,
  M,
  C
}

enum HiringFor{
  Male,
  Female,
  Both
}

enum CategoryType{
  Employee_Hiring,
  Jobs,
  Products,
  Properties,
  RealEstateID,
  MobileID
}


enum PanelType{
  Jobs,
  Job,
  Product,
  Property,
  Hire_Employees
}

abstract class PanelStringType {
  static String toValue(
      PanelType serviceRequestType) {
    switch (serviceRequestType) {
      case PanelType.Job:
        return "Job";
      case PanelType.Jobs:
        return "Jobs";
      case PanelType.Product:
        return "Product";
      case PanelType.Property:
        return "Property";
      case PanelType.Hire_Employees:
        return "Hire Employees";
      default:
        return "";
    }
  }
}

enum UserType{
  RealEstate,
  Individual,
}

abstract class UserTypeString {
  static String toValue(
      UserType userTypeString) {
    switch (userTypeString) {
      case UserType.RealEstate:
        return "R";
      case UserType.Individual:
        return "I";
      default:
        return "";
    }
  }
}

enum PropertyType{
  Rent,
  Sale,
}

abstract class PropertyTypeString {
  static String toValue(
      PropertyType propertyTypeString) {
    switch (propertyTypeString) {
      case PropertyType.Rent:
        return "R";
      case PropertyType.Sale:
        return "S";
      default:
        return "";
    }
  }
}

enum ConnectivityStatus { NotDetermined, isConnected, isDisonnected }

enum CategoryTypes{
  Search_Jobs,
  Hire_Employees,
  Properties,
  Mobiles,
  Laptops,
  Real_Estate,
  Cars,
  Bikes,
}

enum ChatMessageType{
  Text,
  Image,
}


enum PaymentMethods{
  COD,
  Online,
  Wallet,
  Blank,
  CashInHand,
  BankAccount
}

abstract class PaymentMethodsString {
  static String toValue(
      PaymentMethods paymentMethodString) {
    switch (paymentMethodString) {
      case PaymentMethods.CashInHand:
        return "Cash in Hand";
      case PaymentMethods.BankAccount:
        return "Bank Accounts";
      default:
        return "";
    }
  }
}

enum OrderStatus { 
  Pending,
  Processing,
  Completed,
  Cancelled,
  Delivered,
  Refund,
  Return,
  Reject,
}

enum OrderListGet{
  GetPendingOrders,
  GetCompletedOrders,
  GetRejectOrders,
}

enum BankType{
  Bank,
  UPI,
}

enum PaymentMode{
  NONE,
  CHEQUE_DD,
  NEFT_RTGS_UPI,
}

abstract class PaymentModeString {
  static String toValue(
      PaymentMode paymentModeString) {
    switch (paymentModeString) {
      case PaymentMode.CHEQUE_DD:
        return "Cheque/DD";
      case PaymentMode.NEFT_RTGS_UPI:
        return "NEFT/RTGS/UPI";
      default:
        return "";
    }
  }
}

enum AgreementDuration{
  Month3,
  Month6,
  Year1,
  Custom
}


abstract class AgreementDurationString {
  static String toValue(
      AgreementDuration paymentModeString) {
    switch (paymentModeString) {
      case AgreementDuration.Month3:
        return "3 Months";
      case AgreementDuration.Month6:
        return "6 Months";
      case AgreementDuration.Year1:
        return "1 Year";
      case AgreementDuration.Custom:
        return "Custom";
      default:
        return "";
    }
  }
}