
import 'dart:developer';

import 'package:cellphone_validator/cellphone_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'countries_locations.dart';
import 'location.dart';
class CustomMap extends StatefulWidget{
  PhoneValidator phoneValidator;
  MapController mapController;

  CustomMap({required this.phoneValidator, required this.mapController});

  @override
  State<CustomMap> createState() => _CustomMap();
}
class _CustomMap extends State<CustomMap>{

  List<Marker> markers = [];

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return  ListenableBuilder(listenable: widget.phoneValidator.isValidPhoneNotifier, builder: (context,_){
      Country? selectedIsoCode;
      if(widget.phoneValidator.isValidPhoneNotifier.value){
        selectedIsoCode = widget.phoneValidator.countryNotifier.value;
        updateMarkers(selectedIsoCode,widget.phoneValidator.isValidPhoneNotifier.value);
        log('isValidPhoneNotifier: ${widget.phoneValidator.country}');

      }else{
        if(widget.phoneValidator.phone.isEmpty){
          selectedIsoCode = null;
        }else{
            selectedIsoCode = widget.phoneValidator.countryNotifier.value;
        }
      }
      return FlutterMap(
        mapController: widget.mapController, // Assign the persistent controller
        options:  MapOptions(
          initialCenter: LatLng(20, 0),
          initialZoom: 3.0,
          minZoom: 3,
          initialRotation: 0.0,
          interactionOptions: InteractionOptions(
            rotationWinGestures: MultiFingerGesture.none,
          )
        ),
        children: [
          TileLayer(
            urlTemplate:
            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.decksplayer.wherephone',
          ),
          MarkerLayer(
            markers:markers,
          ),
        ],
      );
    });
  }

 List<Marker> updateMarkers(Country? selectedCountry,bool isValid){
     if(selectedCountry==null){
       return markers;
     }
     Location location =  locations.firstWhere((location)=>location.isoCode == selectedCountry.isoCode);
     Future.delayed(Duration(milliseconds: 200), () =>
         widget.mapController.move(
           LatLng(location.latitude,
               location.longitude),
           5.0, // Zoom level
         ));
     markers.add(
       Marker(
         point: LatLng(location.latitude, location.longitude),
         width: 40,
         height: 40,
         child: IconButton(
           color: Colors.green,
           onPressed: () {
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(
               margin: EdgeInsets.all(10), content: Text('${selectedCountry.countryName}'),
             ));
           }, icon: Icon(Icons.location_on, size: 30,),
         ),
       ),
     );
     return markers;
  }
}