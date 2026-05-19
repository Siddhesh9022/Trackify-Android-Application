import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../services/api_service.dart';

class DashboardProvider extends ChangeNotifier {
  final ApiService _apiService;

  List<Expense> _expenses = [];
  List<Income> _income = [];
  List<Bank> _banks = [];
  List<Saving> _savings = [];
  MonthlySummary? _summary;
  
  bool _isLoading = false;
  String? _error;
  
  int _currentYear = DateTime.now().year;
  int _currentMonth = DateTime.now().month;

  DashboardProvider(this._apiService);

  // Getters
  List<Expense> get expenses => _expenses;
  List<Income> get income => _income;
  List<Bank> get banks => _banks;
  List<Saving> get savings => _savings;
  MonthlySummary? get summary => _summary;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get currentYear => _currentYear;
  int get currentMonth => _currentMonth;

  Future<void> loadDashboardData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _apiService.getMonthlyExpenses(year: _currentYear, month: _currentMonth),
        _apiService.getMonthlyIncome(year: _currentYear, month: _currentMonth),
        _apiService.getBanks(),
        _apiService.getSavings(),
        _apiService.getMonthlySummary(year: _currentYear, month: _currentMonth),
      ]);

      _expenses = results[0] as List<Expense>;
      _income = results[1] as List<Income>;
      _banks = results[2] as List<Bank>;
      _savings = results[3] as List<Saving>;
      _summary = results[4] as MonthlySummary;
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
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
      await _apiService.addExpense(
        category: category,
        day: day,
        amount: amount,
        paymentSource: paymentSource,
        description: description,
      );
      await loadDashboardData();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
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
      await _apiService.addIncome(
        source: source,
        day: day,
        amount: amount,
        description: description,
      );
      await loadDashboardData();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteExpense(int expenseId) async {
    try {
      await _apiService.deleteExpense(expenseId);
      await loadDashboardData();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> addBank({
    required String name,
    required double balance,
  }) async {
    try {
      await _apiService.addBank(name: name, balance: balance);
      await loadDashboardData();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteBank(int bankId) async {
    try {
      await _apiService.deleteBank(bankId);
      await loadDashboardData();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> addSaving({
    required String savingType,
    required String name,
    required double amount,
    double? monthlyContribution,
    int? bankId,
    int? sipDay,
    String? description,
  }) async {
    try {
      await _apiService.addSaving(
        savingType: savingType,
        name: name,
        amount: amount,
        monthlyContribution: monthlyContribution,
        bankId: bankId,
        sipDay: sipDay,
        description: description,
      );
      await loadDashboardData();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteSaving(int savingId) async {
    try {
      await _apiService.deleteSaving(savingId);
      await loadDashboardData();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> recordSIPPayment({
    required int savingId,
    required int bankId,
    required double amount,
    String? description,
  }) async {
    try {
      await _apiService.recordSIPPayment(
        savingId: savingId,
        bankId: bankId,
        amount: amount,
        description: description,
      );
      await loadDashboardData();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  void setMonth(int year, int month) {
    _currentYear = year;
    _currentMonth = month;
    notifyListeners();
    loadDashboardData();
  }

  void previousMonth() {
    if (_currentMonth == 1) {
      _currentMonth = 12;
      _currentYear--;
    } else {
      _currentMonth--;
    }
    notifyListeners();
    loadDashboardData();
  }

  void nextMonth() {
    if (_currentMonth == 12) {
      _currentMonth = 1;
      _currentYear++;
    } else {
      _currentMonth++;
    }
    notifyListeners();
    loadDashboardData();
  }
}
