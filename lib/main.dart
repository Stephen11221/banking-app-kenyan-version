import 'package:flutter/material.dart';

void main() {
  runApp(const BankingApp());
}

// Safaricom M-PESA Color Scheme
class SafaricomColors {
  static const Color primary = Color(0xFF00B050); // Safaricom Green
  static const Color primaryDark = Color(0xFF008C3A);
  static const Color primaryLight = Color(0xFF4DD366);
  static const Color secondary = Color(0xFFFFB81C); // Safaricom Yellow
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF7F7F7);
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color border = Color(0xFFE5E7EB);
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
}

class BankingApp extends StatelessWidget {
  const BankingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'M-PESA',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: SafaricomColors.primary,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: SafaricomColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: SafaricomColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const MPesaLoginPage(),
    );
  }
}

// LOGIN PAGE
class MPesaLoginPage extends StatefulWidget {
  const MPesaLoginPage({super.key});

  @override
  State<MPesaLoginPage> createState() => _MPesaLoginPageState();
}

class _MPesaLoginPageState extends State<MPesaLoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: SafaricomColors.primary,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: size.height * 0.08),
              const Icon(Icons.mobile_screen_share, size: 64, color: Colors.white),
              const SizedBox(height: 16),
              const Text('M-PESA', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 8),
              const Text('Mobile Money Service', style: TextStyle(fontSize: 14, color: Colors.white70)),
              SizedBox(height: size.height * 0.08),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Welcome to M-PESA', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: SafaricomColors.textPrimary)),
                      const SizedBox(height: 8),
                      const Text('Sign in with your phone number', style: TextStyle(fontSize: 14, color: SafaricomColors.textSecondary)),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          labelText: 'Phone Number',
                          prefixIcon: const Icon(Icons.phone),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: SafaricomColors.primary, width: 2)),
                          hintText: '+254 7XX XXX XXX',
                        ),
                        validator: (value) => (value == null || value.isEmpty) ? 'Please enter phone number' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                            onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                          ),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: SafaricomColors.primary, width: 2)),
                        ),
                        validator: (value) => (value == null || value.isEmpty) ? 'Please enter password' : null,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(onPressed: _login, child: const Text('Sign In')),
                      ),
                      const SizedBox(height: 16),
                      Center(child: TextButton(onPressed: () {}, child: const Text('Forgot Password?'))),
                    ],
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.06),
            ],
          ),
        ),
      ),
    );
  }
}

// M-PESA HOME 

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SafaricomColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Good Morning",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Welcome Back",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor:
                        SafaricomColors.primary,
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                    ),
                  )
                ],
              ),

              const SizedBox(height: 24),

              // Balance Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF00A651),
                      Color(0xFF008C44),
                    ],
                  ),
                  borderRadius:
                      BorderRadius.circular(24),
                ),
                child: const Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      "M-PESA Balance",
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "KES 24,580.00",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Updated just now",
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                "Quick Actions",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.4,
                children: [

                  _buildActionCard(
                    context,
                    Icons.send,
                    "Send Money",
                    SafaricomColors.primary,
                    const SendMoneyPage(),
                  ),

                  _buildActionCard(
                    context,
                    Icons.account_balance,
                    "Withdraw",
                    Colors.blue,
                    const WithdrawPage(),
                  ),

                  _buildActionCard(
                    context,
                    Icons.receipt_long,
                    "Pay Bill",
                    Colors.orange,
                    const PayBillPage(),
                  ),

                  _buildActionCard(
                    context,
                    Icons.phone_android,
                    "Buy Airtime",
                    Colors.purple,
                    const AirtimePage(),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              const Text(
                "Recent Transactions",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              _buildTransactionTile(
                "Sent to John",
                "-KES 1,500",
                Icons.arrow_upward,
              ),

              _buildTransactionTile(
                "Received from Mary",
                "+KES 2,000",
                Icons.arrow_downward,
              ),

              _buildTransactionTile(
                "Airtime Purchase",
                "-KES 100",
                Icons.phone_android,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildActionCard(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => page,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor:
                  color.withOpacity(0.15),
              child: Icon(
                icon,
                color: color,
              ),
            ),
            const SizedBox(height: 10),
            Text(title),
          ],
        ),
      ),
    );
  }

  static Widget _buildTransactionTile(
    String title,
    String amount,
    IconData icon,
  ) {
    return Card(
      margin:
          const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              SafaricomColors.primaryLight,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        title: Text(title),
        subtitle: const Text("Today"),
        trailing: Text(
          amount,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class AirtimePage extends StatelessWidget {
  const AirtimePage({super.key});

  @override
  Widget build(BuildContext context) {
    final amountController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Buy Airtime"),
        backgroundColor: SafaricomColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Enter Airtime Amount",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Ksh 0",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: const Text("Buy Airtime"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class WithdrawPage extends StatelessWidget {
  const WithdrawPage({super.key});

  @override
  Widget build(BuildContext context) {
    final amountController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Withdraw Money"),
        backgroundColor: SafaricomColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Enter Withdrawal Amount",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Ksh 0",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: const Text("Withdraw"),
              ),
            )
          ],
        ),
      ),
    );
  }
}



// PAY BILL PAGE
class PayBillPage extends StatefulWidget {
  const PayBillPage({super.key});

  @override
  State<PayBillPage> createState() => _PayBillPageState();
}

class _PayBillPageState extends State<PayBillPage> {
  final _formKey = GlobalKey<FormState>();
  final _paybillNumberController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _amountController = TextEditingController();
  String? _selectedProvider;
  bool _isLoading = false;

  final List<String> _providers = ['Electricity', 'Water', 'Internet', 'Phone', 'Insurance'];

  @override
  void dispose() {
    _paybillNumberController.dispose();
    _accountNumberController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submitPayment() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      Future.delayed(const Duration(seconds: 2), () {
        setState(() => _isLoading = false);
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Payment Confirmed'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Payment Details:'),
                const SizedBox(height: 12),
                Text('Provider: $_selectedProvider'),
                Text('Paybill: ${_paybillNumberController.text}'),
                Text('Account: ${_accountNumberController.text}'),
                Text('Amount: KES ${_amountController.text}'),
              ],
            ),
            actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
          ),
        );
        _paybillNumberController.clear();
        _accountNumberController.clear();
        _amountController.clear();
        setState(() => _selectedProvider = null);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pay Bill', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: SafaricomColors.textPrimary)),
          const SizedBox(height: 8),
          const Text('Settle your utility bills instantly', style: TextStyle(fontSize: 14, color: SafaricomColors.textSecondary)),
          const SizedBox(height: 28),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Select Provider', style: TextStyle(fontWeight: FontWeight.w600, color: SafaricomColors.textPrimary)),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _selectedProvider,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.business),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: SafaricomColors.primary, width: 2)),
                    hintText: 'Choose a provider',
                  ),
                  items: _providers.map((provider) => DropdownMenuItem(value: provider, child: Text(provider))).toList(),
                  onChanged: (value) => setState(() => _selectedProvider = value),
                  validator: (value) => (value == null) ? 'Please select a provider' : null,
                ),
                const SizedBox(height: 20),
                const Text('Enter Paybill', style: TextStyle(fontWeight: FontWeight.w600, color: SafaricomColors.textPrimary)),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _paybillNumberController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.pin),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: SafaricomColors.primary, width: 2)),
                    hintText: 'Enter paybill number',
                  ),
                  validator: (value) => (value == null || value.isEmpty) ? 'Paybill number is required' : null,
                ),
                const SizedBox(height: 20),
                const Text('Account Number', style: TextStyle(fontWeight: FontWeight.w600, color: SafaricomColors.textPrimary)),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _accountNumberController,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.receipt),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: SafaricomColors.primary, width: 2)),
                    hintText: 'Enter account number',
                  ),
                  validator: (value) => (value == null || value.isEmpty) ? 'Account number is required' : null,
                ),
                const SizedBox(height: 20),
                const Text('Amount (KES)', style: TextStyle(fontWeight: FontWeight.w600, color: SafaricomColors.textPrimary)),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.attach_money),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: SafaricomColors.primary, width: 2)),
                    hintText: 'Enter amount',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Amount is required';
                    if (double.tryParse(value) == null) return 'Please enter a valid amount';
                    return null;
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _isLoading ? null : _submitPayment,
                    child: _isLoading
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)))
                        : const Text('Pay Bill'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// SEND MONEY PAGE
class SendMoneyPage extends StatefulWidget {
  const SendMoneyPage({super.key});

  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}
 
class _MPesaContact {
  final String name;
  final String phone;

  _MPesaContact(this.name, this.phone);
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();

  int selectedTab = 0;

  final List<_MPesaContact> contacts = [
    _MPesaContact("John Kamau", "0712345678"),
    _MPesaContact("Mary Wanjiku", "0723456789"),
    _MPesaContact("Peter Mwangi", "0734567890"),
    _MPesaContact("Jane Achieng", "0745678901"),
  ];

  @override
  void dispose() {
    _phoneController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _continueTransaction() {
    if (_phoneController.text.isNotEmpty &&
        _amountController.text.isNotEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Confirm Transaction"),
          content: Text(
            "Send KES ${_amountController.text} to ${_phoneController.text}?",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Transaction Successful")),
                );
              },
              child: const Text("Confirm"),
            )
          ],
        ),
      );
    }
  }

  void _pickContact(_MPesaContact contact) {
    setState(() {
      _phoneController.text = contact.phone;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SafaricomColors.surface,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Send Money",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: SafaricomColors.textPrimary,
              ),
            ),

            const SizedBox(height: 24),

            // Toggle
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  _buildTab("Mobile Number", 0),
                  _buildTab("Pochi la Biashara", 1),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Favourites
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Favourites",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: const Text("View All"),
                    ),
                    FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.add),
                      label: const Text("Add"),
                    )
                  ],
                )
              ],
            ),

            const SizedBox(height: 16),

            SizedBox(
              height: 90,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: contacts.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, index) {
                  final contact = contacts[index];
                  return GestureDetector(
                    onTap: () => _pickContact(contact),
                    child: Container(
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: SafaricomColors.border,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            backgroundColor:
                                SafaricomColors.primaryLight,
                            child: Text(
                              contact.name[0],
                              style: const TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            contact.name.split(" ")[0],
                            style: const TextStyle(fontSize: 12),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            const Text("Enter phone number"),
            const SizedBox(height: 8),

            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "07XX XXX XXX",
                prefixIcon: const Icon(Icons.phone),
                suffixIcon: const Icon(Icons.contacts),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text("Enter amount"),
            const SizedBox(height: 8),

            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Ksh 0",
                prefixIcon: const Icon(Icons.attach_money),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _continueTransaction,
                child: const Text("Continue"),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    final selected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selected
                ? SafaricomColors.primary
                : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: selected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// TRANSACTION HISTORY PAGE
class TransactionHistoryPage extends StatelessWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Transaction History', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: SafaricomColors.textPrimary)),
          const SizedBox(height: 8),
          const Text('Your recent transactions', style: TextStyle(fontSize: 14, color: SafaricomColors.textSecondary)),
          const SizedBox(height: 28),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.receipt_long_outlined, size: 64, color: SafaricomColors.border),
                const SizedBox(height: 16),
                const Text('No transactions yet', style: TextStyle(fontSize: 16, color: SafaricomColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
