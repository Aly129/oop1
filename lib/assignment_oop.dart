
class BankAccount {
  String? accountID;
  double _balance;


  BankAccount.withBalance(this._balance, {this.accountID});


  BankAccount() : _balance = 0.0;

  double get balance => _balance;

  bool withdraw(double amount) {
    if (amount <= 0) {
      print('Withdrawal amount must be positive.');
      return false;
    }
    if (amount > _balance) {
      print('Insufficient balance. Current balance: $_balance');
      return false;
    }
    _balance -= amount;
    return true;
  }

  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit amount must be positive.');
      return;
    }
    _balance += amount;
  }
}


class Holiday {
  String name;
  int day;
  String month;

  Holiday(this.name, this.day, this.month);

  static bool inSameMonth(Holiday h1, Holiday h2) {
    return h1.month.toLowerCase() == h2.month.toLowerCase();
  }

  static double avgDate(List<Holiday> holidays) {
    if (holidays.isEmpty) return 0.0;
    int sum = 0;
    for (final holiday in holidays) {
      sum += holiday.day;
    }
    return sum / holidays.length;
  }

  @override
  String toString() => 'Holiday(name: "$name", day: $day, month: "$month")';
}


class Movie {
  String title;
  String studio;
  String rating;


  Movie(this.title, this.studio, [this.rating = 'PG']);

  static List<Movie> getPG(List<Movie> movies) {
    return movies.where((movie) => movie.rating.contains('PG')).toList();
  }

  @override
  String toString() =>
      'Movie(title: "$title", studio: "$studio", rating: "$rating")';
}


void main() {


  print('=== BankAccount Tests ===');
  final acc1 = BankAccount.withBalance(500.0, accountID: 'ACC-101');
  final acc2 = BankAccount();

  acc1.deposit(150.0);
  acc1.withdraw(200.0);
  print('${acc1.accountID} balance: ${acc1.balance}'); // 450.0

  acc2.deposit(100.0);
  acc2.withdraw(150.0); // Insufficient balance
  print('acc2 balance: ${acc2.balance}'); // 100.0


  print('\n=== Holiday Tests ===');
  final independenceDay = Holiday('Independence Day', 4, 'July');
  final bastilleDay = Holiday('Bastille Day', 14, 'July');
  final newYear = Holiday("New Year's Day", 1, 'January');

  print(independenceDay);
  print(
    'Same month (July & July)? ${Holiday.inSameMonth(independenceDay, bastilleDay)}',
  );
  print(
    'Same month (July & January)? ${Holiday.inSameMonth(independenceDay, newYear)}',
  );

  final holidays = [independenceDay, bastilleDay, newYear];
  print(
    'Average day: ${Holiday.avgDate(holidays)}',
  );


  print('\n=== Movie Tests ===');
  final casinoRoyale = Movie('Casino Royale', 'Eon Productions', 'PG13');
  final defaultRatedMovie = Movie('Finding Nemo', 'Pixar'); // Defaults to "PG"
  final otherMovie = Movie('The Matrix', 'Warner Bros', 'R');

  print(casinoRoyale);
  print(defaultRatedMovie);

  final pgMovies = Movie.getPG([casinoRoyale, defaultRatedMovie, otherMovie]);
  print('Movies containing "PG": $pgMovies');
}