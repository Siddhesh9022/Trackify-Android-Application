// User & Auth Models
class User {
  final int id;
  final String email;
  final String? name;
  final DateTime createdAt;

  User({
    required this.id,
    required this.email,
    this.name,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class LoginResponse {
  final String accessToken;
  final String tokenType;
  final User? user;

  LoginResponse({
    required this.accessToken,
    required this.tokenType,
    this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json['access_token'] ?? '',
      tokenType: json['token_type'] ?? 'bearer',
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}

class Expense {
  final int id;
  final int userId;
  final String category;
  final double amount;
  final int day;
  final int month;
  final int year;
  final String? description;
  final String paymentSource;
  final DateTime createdAt;

  Expense({
    required this.id,
    required this.userId,
    required this.category,
    required this.amount,
    required this.day,
    required this.month,
    required this.year,
    this.description,
    required this.paymentSource,
    required this.createdAt,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      userId: json['user_id'],
      category: json['category'],
      amount: double.parse(json['amount'].toString()),
      day: json['day'],
      month: json['month'],
      year: json['year'],
      description: json['description'],
      paymentSource: json['payment_source'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class Income {
  final int id;
  final int userId;
  final String source;
  final double amount;
  final int day;
  final int month;
  final int year;
  final String? description;
  final DateTime createdAt;

  Income({
    required this.id,
    required this.userId,
    required this.source,
    required this.amount,
    required this.day,
    required this.month,
    required this.year,
    this.description,
    required this.createdAt,
  });

  factory Income.fromJson(Map<String, dynamic> json) {
    return Income(
      id: json['id'],
      userId: json['user_id'],
      source: json['source'],
      amount: double.parse(json['amount'].toString()),
      day: json['day'],
      month: json['month'],
      year: json['year'],
      description: json['description'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class Bank {
  final int id;
  final int userId;
  final String bankName;
  final String accountNumber;
  final double balance;
  final DateTime createdAt;

  Bank({
    required this.id,
    required this.userId,
    required this.bankName,
    required this.accountNumber,
    required this.balance,
    required this.createdAt,
  });

  factory Bank.fromJson(Map<String, dynamic> json) {
    return Bank(
      id: json['id'],
      userId: json['user_id'],
      bankName: json['bank_name'] ?? json['name'] ?? '',
      accountNumber: json['account_number'] ?? '',
      balance: double.parse(json['balance'].toString()),
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class Saving {
  final int id;
  final int userId;
  final String savingType;
  final String name;
  final double amount;
  final double? monthlyContribution;
  final int? bankId;
  final int? sipDay;
  final DateTime? purchaseDate;
  final String? description;
  final DateTime createdAt;

  Saving({
    required this.id,
    required this.userId,
    required this.savingType,
    required this.name,
    required this.amount,
    this.monthlyContribution,
    this.bankId,
    this.sipDay,
    this.purchaseDate,
    this.description,
    required this.createdAt,
  });

  factory Saving.fromJson(Map<String, dynamic> json) {
    return Saving(
      id: json['id'],
      userId: json['user_id'],
      savingType: json['saving_type'],
      name: json['name'],
      amount: double.parse(json['amount'].toString()),
      monthlyContribution: json['monthly_contribution'] != null
          ? double.parse(json['monthly_contribution'].toString())
          : null,
      bankId: json['bank_id'],
      sipDay: json['sip_day'],
      purchaseDate: json['purchase_date'] != null
          ? DateTime.parse(json['purchase_date'])
          : null,
      description: json['description'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class SIPPayment {
  final int id;
  final int savingId;
  final int bankId;
  final int year;
  final int month;
  final int date;
  final double amount;
  final String status;
  final String? description;
  final DateTime createdAt;

  SIPPayment({
    required this.id,
    required this.savingId,
    required this.bankId,
    required this.year,
    required this.month,
    required this.date,
    required this.amount,
    required this.status,
    this.description,
    required this.createdAt,
  });

  factory SIPPayment.fromJson(Map<String, dynamic> json) {
    return SIPPayment(
      id: json['id'],
      savingId: json['saving_id'],
      bankId: json['bank_id'],
      year: json['year'],
      month: json['month'],
      date: json['date'],
      amount: double.parse(json['amount'].toString()),
      status: json['status'],
      description: json['description'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class MonthlySummary {
  final double totalExpense;
  final double totalIncome;
  final double balance;
  final Map<String, double> expenseByCategory;

  MonthlySummary({
    required this.totalExpense,
    required this.totalIncome,
    required this.balance,
    required this.expenseByCategory,
  });

  factory MonthlySummary.fromJson(Map<String, dynamic> json) {
    return MonthlySummary(
      totalExpense: double.parse(json['total_expense'].toString()),
      totalIncome: double.parse(json['total_income'].toString()),
      balance: double.parse(json['balance'].toString()),
      expenseByCategory: Map<String, double>.from(
        (json['expense_by_category'] as Map).map(
          (key, value) => MapEntry(key, double.parse(value.toString())),
        ),
      ),
    );
  }
}
