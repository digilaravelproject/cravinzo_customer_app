import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  print('Testing StackFood APIs...');
  
  // Test Config API
  try {
    print('\n=== Testing Config API ===');
    var response = await http.get(
      Uri.parse('https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/config'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    );
    
    print('Status Code: ${response.statusCode}');
    if (response.statusCode == 200) {
      print('Full Config Response: ${response.body}');
    }
  } catch (e) {
    print('Config API Error: $e');
  }
  
  // Test Restaurant Details API
  try {
    print('\n=== Testing Restaurant Details API ===');
    var response = await http.get(
      Uri.parse('https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/restaurants/details/1'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    );
    
    print('Status Code: ${response.statusCode}');
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      print('Restaurant Name: ${data['name']}');
      print('Per KM Charge: ${data['per_km_shipping_charge']}');
      print('Minimum Charge: ${data['minimum_shipping_charge']}');
      print('Maximum Charge: ${data['maximum_shipping_charge']}');
      print('Self Delivery: ${data['self_delivery_system']}');
      print('Zone ID: ${data['zone_id']}');
    }
  } catch (e) {
    print('Restaurant API Error: $e');
  }
  
  // Test Distance API
  try {
    print('\n=== Testing Distance API ===');
    var response = await http.get(
      Uri.parse('https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/config/distance-api?origin_lat=26.854036&origin_lng=80.944602&destination_lat=26.860000&destination_lng=80.950000&mode=WALK'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    );
    
    print('Status Code: ${response.statusCode}');
    print('Response: ${response.body}');
  } catch (e) {
    print('Distance API Error: $e');
  }
  
  // Test Vehicle Extra Charge API
  try {
    print('\n=== Testing Vehicle Extra Charge API ===');
    var response = await http.get(
      Uri.parse('https://mediumspringgreen-giraffe-492409.hostingersite.com/api/v1/vehicle/extra_charge?distance=3.5'),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    );
    
    print('Status Code: ${response.statusCode}');
    print('Extra Charge: ${response.body}');
  } catch (e) {
    print('Vehicle API Error: $e');
  }
}