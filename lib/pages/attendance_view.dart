import 'dart:developer';

import 'package:flow/helpers/calculators.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/check_in.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/location_controller.dart';
import 'package:flow/widgets/error_component.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flutter/material.dart';
import 'package:geocode/geocode.dart';
import 'package:geolocator/geolocator.dart';

class AttendanceView extends StatelessWidget {
  const AttendanceView({super.key});

  static const routeName = '/attendance';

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
            crossAxisAlignment: CrossAxisAlignment.start,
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
                          future: locationController.determineAddress(position),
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
                              String concatenatedAddress =
                                  '${address.streetAddress == null ? '' : '$streetAddress, '}$city, $state, $country';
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
                                            'In range: ${position.accuracy.round()} metres',
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Padding(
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
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  const SizedBox(height: 20),
                                  CheckIns(
                                    position: position,
                                    concatenatedAddress: concatenatedAddress,
                                  ),
                                ],
                              );
                            }
                          },
                        ),
                      ],
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CheckIns extends StatefulWidget {
  const CheckIns({
    super.key,
    required this.position,
    required this.concatenatedAddress,
  });

  final Position position;
  final String concatenatedAddress;

  @override
  State<CheckIns> createState() => _CheckInsState();
}

class _CheckInsState extends State<CheckIns> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: dataController.getTodaysCheckIns(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        } else if (snapshot.hasError) {
          log(snapshot.error.toString());
          return ErrorComponent(
            icon: Icons.error,
            text: 'Could not fetch check-ins!',
          );
        } else {
          final checkIns = snapshot.data as List<CheckIn>;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Today\'s Check-Ins',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: DistanceWidget(
                    lat1: widget.position.latitude,
                    lon1: widget.position.longitude,
                    address: widget.concatenatedAddress,
                    isCheckedIn: checkIns.length % 2 == 1,
                    onCheckIn: () {
                      setState(() {});
                    },
                    lastCheckIn: checkIns.isEmpty ? null : checkIns.first,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              if (checkIns.isEmpty)
                const Text('No check-ins yet!')
              else
                Column(
                  children: checkIns
                      .map(
                        (checkIn) => Card(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Time: ${dateTimeToDDMMMMYYYYWithTimeInAmPm(checkIn.checkInTime)}',
                                    ),
                                    Text(
                                      'Site: ${checkIn.site}',
                                    ),
                                    Text(
                                      'Distance: ${checkIn.distance}',
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          'Type: ',
                                        ),
                                        Text(
                                          checkIn.type == 'checkIn'
                                              ? 'Check In'
                                              : 'Check Out',
                                          style: TextStyle(
                                            color: checkIn.type == 'checkIn'
                                                ? Colors.green
                                                : Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
            ],
          );
        }
      },
    );
  }
}

class DistanceWidget extends StatefulWidget {
  const DistanceWidget({
    super.key,
    required this.lat1,
    required this.lon1,
    required this.isCheckedIn,
    required this.onCheckIn,
    this.lastCheckIn,
    this.address,
  });

  final double lat1;
  final double lon1;
  final String? address;
  final bool isCheckedIn;
  final Function onCheckIn;
  final CheckIn? lastCheckIn;

  @override
  State<DistanceWidget> createState() => _DistanceWidgetState();
}

class _DistanceWidgetState extends State<DistanceWidget> {
  late String selectedSite;

  @override
  void initState() {
    selectedSite = widget.lastCheckIn != null
        ? widget.lastCheckIn!.site
        : dataController.sites.keys.first;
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
                            onChanged: widget.isCheckedIn
                                ? null
                                : (value) {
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
                    Row(
                      children: [
                        // Check in status
                        const Text(
                          'Status: ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.isCheckedIn ? 'Checked In' : 'Checked Out',
                          style: TextStyle(
                            color:
                                widget.isCheckedIn ? Colors.green : Colors.red,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          'Distance from $selectedSite: $distance metres',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              LoadingButton(
                onPressed: () async {
                  final today = DateTime.now();
                  final calculatedToday =
                      DateTime(today.year, today.month, today.day);
                  final checkIn = CheckIn(
                    uid: authController.user!.uid,
                    checkInTime: DateTime.now(),
                    latitude: widget.lat1,
                    longitude: widget.lon1,
                    date: calculatedToday,
                    site: selectedSite,
                    distance: distance.toDouble(),
                    type: widget.isCheckedIn ? 'checkOut' : 'checkIn',
                  );
                  final result = await dataController.checkIn(
                    checkIn: checkIn,
                  );
                  resultProcessor(
                    result: result,
                    successMessage:
                        widget.isCheckedIn ? 'Checked out' : 'Checked in',
                    context: context,
                  );
                  if (result == 'success') {
                    widget.onCheckIn();
                  }
                },
                child: Text(widget.isCheckedIn ? 'Check Out' : 'Check In'),
              ),
            ],
          );
        });
  }
}
