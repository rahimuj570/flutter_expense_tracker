import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  List<Map<String, dynamic>> all_earning = [];
  List<Map<String, dynamic>> all_expense = [];
  int? _earning = 0;
  int? _expense = 0;
  int? _balance = 0;
  final _FormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green.shade300,
          title: Text("Expense Tracker"),
          bottom: TabBar(
            controller: tabController,
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.arrow_upward_sharp), text: 'Earning'),
              Tab(icon: Icon(Icons.arrow_downward_sharp), text: 'Expense'),
            ],
          ),
        ),
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                TopCard(
                  title: 'Earning',
                  amount: _earning,
                  color: Colors.green,
                ),
                TopCard(title: 'Expense', amount: _expense, color: Colors.red),
                TopCard(title: 'Balance', amount: _balance, color: Colors.blue),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: tabController,
                children: [
                  ListView.builder(
                    itemCount: all_earning.length,
                    itemBuilder: (context, index) => ListTile(
                      title: Text(all_earning.elementAt(index)['type']),
                      subtitle: Text(all_earning.elementAt(index)['amount']),
                      leading: Icon(Icons.arrow_upward),
                    ),
                  ),
                  ListView.builder(
                    itemCount: all_expense.length,
                    itemBuilder: (context, index) => ListTile(
                      title: Text(all_expense.elementAt(index)['type']),
                      subtitle: Text(all_expense.elementAt(index)['amount']),
                      leading: Icon(Icons.arrow_downward),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: SizedBox(
          width: 70,
          height: 70,
          child: FloatingActionButton(
            shape: CircleBorder(),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    color: Colors.green,
                  ),
                  padding: EdgeInsets.all(10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade300,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          operateAmount(true);
                        },
                        child: Row(
                          children: [Icon(Icons.add), Text("Add Earning")],
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade300,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                          operateAmount(false);
                        },
                        child: Row(
                          children: [Icon(Icons.remove), Text("Add Earning")],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            child: Icon(Icons.add),
          ),
        ),
      ),
    );
  }

  void operateAmount(bool isEarning) {
    Navigator.pop;
    TextEditingController amount = TextEditingController();
    TextEditingController type = TextEditingController();
    Color color = isEarning ? Colors.green.shade300 : Colors.red.shade300;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: color,
        content: Container(
          color: color,
          child: Form(
            key: _FormKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: type,
                  decoration: InputDecoration(
                    labelStyle: TextStyle(
                      color: isEarning ? Colors.green : Colors.red,
                    ),
                    label: Text(isEarning ? 'Earning Type' : 'Expense Type'),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: amount,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelStyle: TextStyle(
                      color: isEarning ? Colors.green : Colors.red,
                    ),
                    label: Text(
                      isEarning ? 'Earning Amount' : 'Expense Amount',
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (isEarning) {
                        // print(amount.text);
                        _earning = _earning! + int.parse(amount.text);
                        _balance = _balance! + int.parse(amount.text);
                        all_earning.add({
                          'type': type.text,
                          'amount': amount.text,
                        });
                      } else {
                        _expense = _expense! + int.parse(amount.text);
                        _balance = _balance! - int.parse(amount.text);
                        all_expense.add({
                          'type': type.text,
                          'amount': amount.text,
                        });
                      }
                    });
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: isEarning
                        ? Colors.green.shade300
                        : Colors.red.shade300,
                  ),
                  child: Text('Update'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TopCard extends StatelessWidget {
  Color? color;
  String? title;
  int? amount;

  TopCard({super.key, this.color, this.title, this.amount});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: color,
        ),
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(title!, style: TextStyle(color: Colors.white, fontSize: 20)),
            Text(
              amount!.toString(),
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
