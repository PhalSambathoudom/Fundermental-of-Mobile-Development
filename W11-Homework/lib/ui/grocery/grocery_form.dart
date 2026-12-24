import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itenName = "";

  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // Task 2.1 : quantity state + its validation (between 5 and 10)
  int? quantity;

  bool get isQuantityValid =>
      quantity != null && quantity! >= 5 && quantity! <= 10;

  String get quantityMessage =>
      isQuantityValid ? "Valid" : "Quantity must be between 5 and 10";

  Color get quantityColor => isQuantityValid ? Colors.green : Colors.red;

  // Task 2.2 : selected category state
  GroceryCategory itemCategory = GroceryCategory.fruit;

  // Task 2.3 : isFormValid getter (name AND quantity valid)
  bool get isFormValid => isValueValid && isQuantityValid;

  void onCreate() {
    // Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form
    Grocery newGrocery = Grocery(
      name: itenName,
      quantity: quantity!,
      category: itemCategory,
    );
    Navigator.pop<Grocery>(context, newGrocery);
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

  void onQuantityChanged(String newQuantity) {
    setState(() {
      quantity = int.tryParse(newQuantity);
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

          // Task 2.1 : quantity TextField (digits only) + its message
          TextField(
            decoration: InputDecoration(label: Text("Quantity")),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: onQuantityChanged,
          ),
          if (quantity != null)
            Text(quantityMessage, style: TextStyle(color: quantityColor)),

          // Task 2.2 : category DropdownButton
          DropdownButton<GroceryCategory>(
            value: itemCategory,
            items: [
              for (GroceryCategory category in GroceryCategory.values)
                DropdownMenuItem<GroceryCategory>(
                  value: category,
                  child: Row(
                    children: [
                      Container(width: 15, height: 15, color: category.color),
                      SizedBox(width: 10),
                      Text(category.label),
                    ],
                  ),
                ),
            ],
            onChanged: (GroceryCategory? newCategory) {
              if (newCategory == null) return;
              setState(() {
                itemCategory = newCategory;
              });
            },
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // Task 2.3 : disabled (onPressed = null) when the form is invalid
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: Text("Create"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
