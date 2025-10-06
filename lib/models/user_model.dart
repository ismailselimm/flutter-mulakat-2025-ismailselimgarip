class UserModel {
  final String name;
  final double balance;
  final double monthlySalary;
  final double yearlySalary;
  final List<String> recentTransfers;
  final String monthlySubscriptionsName;
  final double monthlySubscriptionsPrice;
  final String profilePicUrl;
  final List<double> topMovers;
  final String choseCardSalaryNumber;
  final String choseCardFamilyNumber;
  final double choseCardSalaryPrice;
  final double choseCardFamilyPrice;

  UserModel({
    required this.name,
    required this.balance,
    required this.monthlySalary,
    required this.yearlySalary,
    required this.recentTransfers,
    required this.monthlySubscriptionsName,
    required this.monthlySubscriptionsPrice,
    required this.profilePicUrl,
    required this.topMovers,
    required this.choseCardSalaryNumber,
    required this.choseCardFamilyNumber,
    required this.choseCardSalaryPrice,
    required this.choseCardFamilyPrice,
  });

  factory UserModel.fromFirestore(Map<String, dynamic> data) {
    return UserModel(
      name: data['name'] ?? '',
      balance: (data['balance'] ?? 0).toDouble(),
      monthlySalary: (data['monthly_salary'] ?? 0).toDouble(),
      yearlySalary: (data['yearly_salary'] ?? 0).toDouble(),
      recentTransfers: List<String>.from(data['recent_transfers'] ?? []),
      monthlySubscriptionsName: data['monthly_subscriptions_name'] ?? '',
      monthlySubscriptionsPrice: (data['monthly_subscriptions_price'] ?? 0).toDouble(),
      profilePicUrl: data['profile_pic_url'] ?? '',
      topMovers: [
        (data['top_movers']?[0] ?? 0).toDouble(),
        (data['top_movers']?[1] ?? 0).toDouble(),
      ],
      choseCardSalaryNumber: data['chose_card_salary_number']?.toString() ?? '',
      choseCardFamilyNumber: data['chose_card_family_number']?.toString() ?? '',
      choseCardSalaryPrice: (data['chose_card_salary_price'] ?? 0).toDouble(),
      choseCardFamilyPrice: (data['chose_card_family_price'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'balance': balance,
      'monthly_salary': monthlySalary,
      'yearly_salary': yearlySalary,
      'recent_transfers': recentTransfers,
      'monthly_subscriptions_name': monthlySubscriptionsName,
      'monthly_subscriptions_price': monthlySubscriptionsPrice,
      'profile_pic_url': profilePicUrl,
      'top_movers': topMovers,
      'chose_card_salary_number': choseCardSalaryNumber,
      'chose_card_family_number': choseCardFamilyNumber,
      'chose_card_salary_price': choseCardSalaryPrice,
      'chose_card_family_price': choseCardFamilyPrice,
    };
  }
}
