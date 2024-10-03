import 'dart:developer';

import 'package:flow/helpers/calculators.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/location_controller.dart';
import 'package:flow/widgets/error_component.dart';
import 'package:flutter/material.dart';
import 'package:geocode/geocode.dart';
import 'package:geolocator/geolocator.dart';

class AttendanceView extends StatefulWidget {
  const AttendanceView({super.key});

  static const routeName = '/attendance';

  @override
  State<AttendanceView> createState() => _AttendanceViewState();
}

class _AttendanceViewState extends State<AttendanceView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding, vertical: defaultPadding10),
          child: Column(
            children: [
              const SizedBox(height: 20),
              FutureBuilder(
                  future: locationController.determinePosition(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    } else if (snapshot.hasError) {
                      log(snapshot.error.toString());
                      return ErrorComponent(
                        icon: Icons.error,
                        text: 'Could not determine location!',
                      );
                    } else {
                      final position = snapshot.data as Position;
                      log('Latitude: ${position.latitude}');
                      log('Longitude: ${position.longitude}');
                      return Column(
                        children: [
                          FutureBuilder(
                            future:
                                locationController.determineAddress(position),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const CircularProgressIndicator();
                              } else if (snapshot.hasError) {
                                log(snapshot.error.toString());
                                return ErrorComponent(
                                  icon: Icons.error,
                                  text: 'Could not determine address!',
                                );
                              } else {
                                final Address address = snapshot.data!;
                                String streetAddress =
                                    '${address.streetNumber ?? ''} ${address.streetAddress ?? 'N/A'}'
                                        .trim();
                                String city = address.city ?? 'N/A';
                                String state = address.region ?? 'N/A';
                                String country = address.countryName ?? 'N/A';
                                Color accuracyColor = Colors.green;
                                if (position.accuracy > 200) {
                                  accuracyColor = Colors.yellow;
                                }
                                if (position.accuracy > 500) {
                                  accuracyColor = Colors.red;
                                }
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Card(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 10),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 30,
                                              height: 30,
                                              decoration: BoxDecoration(
                                                color: accuracyColor,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                              'Deviation: ${position.accuracy.round()} metres',
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Card(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 10),
                                        child: Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Street Address',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Text(
                                                  'City',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Text(
                                                  'State',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Text(
                                                  'Country',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(width: 20),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  ': $streetAddress',
                                                ),
                                                Text(
                                                  ': $city',
                                                ),
                                                Text(
                                                  ': $state',
                                                ),
                                                Text(
                                                  ': $country',
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Card(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 10),
                                        child: DistanceWidget(
                                          lat1: position.latitude,
                                          lon1: position.longitude,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ],
                      );
                    }
                  }),
              const SizedBox(height: 20),
              const Text('No attendance data available'),
            ],
          ),
        ),
      ),
    );
  }
}

class DistanceWidget extends StatefulWidget {
  const DistanceWidget({
    super.key,
    required this.lat1,
    required this.lon1,
  });

  final double lat1;
  final double lon1;

  @override
  State<DistanceWidget> createState() => _DistanceWidgetState();
}

class _DistanceWidgetState extends State<DistanceWidget> {
  late String selectedSite;

  @override
  void initState() {
    selectedSite = dataController.sites.keys.first;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final lat2 = dataController.sites[selectedSite]!.latitude;
    final lon2 = dataController.sites[selectedSite]!.longitude;
    final distance = distanceBetweenTwoPoints(
        lat1: widget.lat1, lon1: widget.lon1, lat2: lat2, lon2: lon2);
    return ListenableBuilder(
        listenable: dataController,
        builder: (context, child) {
          return Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Site: ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                        Expanded(
                          child: DropdownButton(
                            value: selectedSite,
                            items: dataController.sites.keys
                                .map(
                                  (site) => DropdownMenuItem(
                                    value: site,
                                    child: Text(site),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedSite = value as String;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Distance from site
                    Text(
                      'Distance from $selectedSite: $distance metres',
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Check In'),
              ),
            ],
          );
        });
  }
}
