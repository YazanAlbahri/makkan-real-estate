
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/property.dart';
import '../confirm_price_screen.dart';

class PropertySubmissionScreen extends StatefulWidget {
  const PropertySubmissionScreen({super.key});

  @override
  PropertySubmissionScreenState createState() => PropertySubmissionScreenState();
}

class PropertySubmissionScreenState extends State<PropertySubmissionScreen> {
  final _formKey = GlobalKey<FormState>();
  String selectedPropertyType = "House";
  String? selectedFloor = 'Floor 1';
  String selectedFinishType = "Shell";
  String selectedLocation = "Location 1";
  final TextEditingController numberOfRoomsController = TextEditingController();
  final TextEditingController propertySizeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(title: const Center(child: Text("Submit Property")),
          backgroundColor: const Color(0xffefefef),

        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Property Type", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildSelectableButton("House"),
                  _buildSelectableButton("Apartment"),
                  _buildSelectableButton("Office"),
                  _buildSelectableButton("Villa"),
                ],
              ),
              if (selectedPropertyType == "Apartment" || selectedPropertyType == "Office") ...[
                const SizedBox(height: 20),
                const Text("Floor Number", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                _buildDropdownField(
                  selectedFloor!,
                  List.generate(10, (index) => "Floor ${index + 1}"),
                      (value) {
                    setState(() {
                      selectedFloor = value;
                    });
                  },
                ),
              ]else...[
                const SizedBox(height: 20),
                const Text("Floor Number", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                _buildDropdownField(
                  selectedFloor!,
                  List.generate(3, (index) => "Floor ${index + 1}"),
                      (value) {
                    setState(() {
                      selectedFloor = value;
                    });
                  },
                ),
              ],
              const SizedBox(height: 20),
              const Text("Number of Rooms", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              _buildTextField(
                numberOfRoomsController,
                "Enter number of rooms",
                min: 1,
                max: 20,
              ),
              const SizedBox(height: 20),
              const Text("Property Size (m²)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              _buildTextField(
                propertySizeController,
                "Enter property size in m²",
                min: 20,
                max: 2000,
              ),
              const SizedBox(height: 20),
              const Text("Location", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              _buildDropdownField(
                selectedLocation,
                ["Location 1", "Location 2", "Location 3", "Location 4", "Location 5"],
                    (value) {
                  setState(() {
                    selectedLocation = value!;
                  });
                },
              ),

              const SizedBox(height: 20),
              const Text("Finish Type", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildFinishButton("Shell"),
                  _buildFinishButton("Normal"),
                  _buildFinishButton("Super Deluxe"),
                ],
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {

              final property = Property(
                type: selectedPropertyType,
                rooms: int.parse(numberOfRoomsController.text),
                location: selectedLocation,
                area: int.parse(propertySizeController.text),
                propertyFor: "sale", // عدل حسب منطقك
              );

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ConfirmScreen(property: property),
                ),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff14596b),
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: const Text("Price Property", style: TextStyle(fontSize: 18, color: Colors.white)),
        ),
      ),
    );
  }

  Widget _buildSelectableButton(String type) {
    bool isSelected = selectedPropertyType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPropertyType = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff4c97cd) : const Color(0xfff2f6f7),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black54, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(type, style: TextStyle(color: isSelected ? Colors.white : Colors.black,fontSize: 15,fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildFinishButton(String finish) {
    bool isSelected = selectedFinishType == finish;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFinishType = finish;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff4c97cd) : const Color(0xfff2f6f7),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black54, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(finish, style: TextStyle(color: isSelected ? Colors.white : Colors.black,fontSize: 15,fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String hintText, {
        int? min,
        int? max,
      }) {
    return FormField<String>(
      validator: (value) {
        if (controller.text.trim().isEmpty) {
          return "This field is required";
        }

        final number = int.tryParse(controller.text);
        if (number == null) {
          return "Enter a valid number";
        }

        if (min != null && number < min) {
          return "Minimum value is $min";
        }

        if (max != null && number > max) {
          return "Maximum value is $max";
        }

        return null;
      },
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide:
                    const BorderSide(color: Colors.black54, width: 1),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  hintText: hintText,
                ),
                onChanged: (value) {
                  state.didChange(value);
                },
              ),
            ),
            if (state.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 8),
                child: Text(
                  state.errorText!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildDropdownField(String value, List<String> items, ValueChanged<String?> onChanged) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1), // ظل خفيف
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        items: items.map((item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.black54, width: 1),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }


}


