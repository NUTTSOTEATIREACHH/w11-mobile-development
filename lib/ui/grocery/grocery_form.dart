import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  final void Function(Grocery) onCreated;
  const GroceryForm({super.key, required this.onCreated});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itenName = "";
  int? qty;

  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5;

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  bool get qtyNotNull => qty != null;
  bool qtyValid() {
    if (!qtyNotNull) return false;
    return qty! >= 5 && qty! <= 10;
  }

  String get qtyText => qtyValid() ? "Valid" : "Quantity must be between 5 and 10";

  Color get qtyColor => qtyValid() ? Colors.green : Colors.red;

  // TODO Task 2.2 : add the selected category state
  GroceryCategory gcselected = GroceryCategory.vegetables;

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isValueValid && qtyValid();

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form
   Grocery newGrocery = Grocery(name: itenName, quantity: qty!, category: gcselected);
  widget.onCreated(newGrocery);
   Navigator.pop(context);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itenName = newValue;
    });
  }

  void onQtyChanged(String newValue) {
    setState(() {
      qty = int.tryParse(newValue);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          TextField(inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(label: Text("Quantity")),
            onChanged: onQtyChanged,
          ),
          if (qtyNotNull)
            Text(qtyText, style: TextStyle(color: qtyColor),), 

          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<GroceryCategory>(value: gcselected, items: [
            for (GroceryCategory gc in GroceryCategory.values)
              DropdownMenuItem<GroceryCategory>(value: gc, child: Row(spacing: 20, children: [
                Container(width: 20, height: 20, decoration: BoxDecoration(color: gc.color),),
                Text(gc.label)
              ],))
          ], onChanged: (GroceryCategory? newValue) {
            if (newValue == null) return;
            setState(() {
              gcselected = newValue;
            });
          }),

          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid

              ElevatedButton(onPressed: (isFormValid) ? onCreate : null, child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
