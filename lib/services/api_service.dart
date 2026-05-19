import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/app_models.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.0.101:8000'; // Your machine's IP
  
  late Dio _dio;
  String? _token;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );
    
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (_token != null) {
            options.headers['Authorization'] = 'Bearer $_token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          if (error.response?.statusCode == 401) {
            // Token expired, need to logout
            logout();
          }
          return handler.next(error);
        },
      ),
    );
    
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('access_token');
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', token);
    _token = token;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    _token = null;
  }

  // ==================== AUTH ENDPOINTS ====================

  Future<LoginResponse> login({
    required String email,
    required String password,
    bool directLogin = true,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );
      
      final loginResponse = LoginResponse.fromJson(response.data);
      await _saveToken(loginResponse.accessToken);
      return loginResponse;
    } catch (e) {
      rethrow;
    }
  }

  Future<LoginResponse> signup({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/signup',
        data: {
          'email': email,
          'password': password,
        },
      );
      
      final loginResponse = LoginResponse.fromJson(response.data);
      await _saveToken(loginResponse.accessToken);
      return loginResponse;
    } catch (e) {
      rethrow;
    }
  }

  Future<User> getCurrentUser() async {
    try {
      final response = await _dio.get('/auth/me');
      return User.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  // ==================== EXPENSE ENDPOINTS ====================

  Future<List<Expense>> getMonthlyExpenses({
    required int year,
    required int month,
  }) async {
    try {
      final response = await _dio.post(
        '/expenses/monthly',
        data: {'year': year, 'month': month},
      );
      
      final expenses = (response.data['expenses'] as List)
          .map((e) => Expense.fromJson(e))
          .toList();
      return expenses;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addExpense({
    required String category,
    required int day,
    required double amount,
    required String paymentSource,
    String? description,
  }) async {
    try {
      await _dio.post(
        '/expenses/add',
        data: {
          'category': category,
          'day': day,
          'amount': amount,
          'payment_source': paymentSource,
          'description': description,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateExpense({
    required int expenseId,
    required String category,
    required int day,
    required double amount,
    required String paymentSource,
    String? description,
  }) async {
    try {
      await _dio.put(
        '/expenses/$expenseId',
        data: {
          'category': category,
          'day': day,
          'amount': amount,
          'payment_source': paymentSource,
          'description': description,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteExpense(int expenseId) async {
    try {
      await _dio.delete('/expenses/$expenseId');
    } catch (e) {
      rethrow;
    }
  }

  // ==================== INCOME ENDPOINTS ====================

  Future<List<Income>> getMonthlyIncome({
    required int year,
    required int month,
  }) async {
    try {
      final response = await _dio.post(
        '/income/monthly',
        data: {'year': year, 'month': month},
      );
      
      final incomes = (response.data['income'] as List)
          .map((i) => Income.fromJson(i))
          .toList();
      return incomes;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addIncome({
    required String source,
    required int day,
    required double amount,
    String? description,
  }) async {
    try {
      await _dio.post(
        '/income/add',
        data: {
          'source': source,
          'day': day,
          'amount': amount,
          'description': description,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  // ==================== BANK ENDPOINTS ====================

  Future<List<Bank>> getBanks() async {
    try {
      final response = await _dio.get('/banks');
      final banks = (response.data['banks'] as List)
          .map((b) => Bank.fromJson(b))
          .toList();
      return banks;
    } catch (e) {
      rethrow;
    }
  }

  Future<Bank> addBank({
    required String name,
    required double balance,
  }) async {
    try {
      final response = await _dio.post(
        '/bank/add',
        data: {
          'name': name,
          'balance': balance,
        },
      );
      return Bank.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteBank(int bankId) async {
    try {
      await _dio.delete('/bank/$bankId');
    } catch (e) {
      rethrow;
    }
  }

  // ==================== SAVING ENDPOINTS ====================

  Future<List<Saving>> getSavings() async {
    try {
      final response = await _dio.get('/savings');
      final savings = (response.data['savings_list'] as List)
          .map((s) => Saving.fromJson(s))
          .toList();
      return savings;
    } catch (e) {
      rethrow;
    }
  }

  Future<Saving> addSaving({
    required String savingType,
    required String name,
    required double amount,
    double? monthlyContribution,
    int? bankId,
    int? sipDay,
    String? description,
  }) async {
    try {
      final response = await _dio.post(
        '/savings/add',
        data: {
          'saving_type': savingType,
          'name': name,
          'amount': amount,
          'monthly_contribution': monthlyContribution,
          'bank_id': bankId,
          'sip_day': sipDay,
          'description': description,
        },
      );
      return Saving.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Saving> updateSaving({
    required int savingId,
    required String savingType,
    required String name,
    required double amount,
    double? monthlyContribution,
    int? bankId,
    int? sipDay,
    String? description,
  }) async {
    try {
      final response = await _dio.put(
        '/savings/$savingId',
        data: {
          'saving_type': savingType,
          'name': name,
          'amount': amount,
          'monthly_contribution': monthlyContribution,
          'bank_id': bankId,
          'sip_day': sipDay,
          'description': description,
        },
      );
      return Saving.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteSaving(int savingId) async {
    try {
      await _dio.delete('/savings/$savingId');
    } catch (e) {
      rethrow;
    }
  }

  // ==================== SIP PAYMENT ENDPOINTS ====================

  Future<SIPPayment> recordSIPPayment({
    required int savingId,
    required int bankId,
    required double amount,
    String? description,
  }) async {
    try {
      final response = await _dio.post(
        '/sip-payment/record',
        data: {
          'saving_id': savingId,
          'bank_id': bankId,
          'amount': amount,
          'description': description,
        },
      );
      return SIPPayment.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<SIPPayment>> getSIPPaymentHistory(int savingId) async {
    try {
      final response = await _dio.get('/sip-payment/history/$savingId');
      final payments = (response.data['payments'] as List)
          .map((p) => SIPPayment.fromJson(p))
          .toList();
      return payments;
    } catch (e) {
      rethrow;
    }
  }

  // ==================== SUMMARY ENDPOINTS ====================

  Future<MonthlySummary> getMonthlySummary({
    required int year,
    required int month,
  }) async {
    try {
      final response = await _dio.post(
        '/summary',
        data: {'year': year, 'month': month},
      );
      return MonthlySummary.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  bool isLoggedIn() => _token != null;
}
