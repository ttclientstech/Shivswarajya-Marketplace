import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:shivswarajya_marketplace/core/widgets/custom_text_field.dart';
import 'package:shivswarajya_marketplace/features/dashboard/view/dashboard_page.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/profile_setup_bloc.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/profile_setup_event.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/profile_setup_state.dart';

class ProfileSetupPage extends StatelessWidget {
  final String token;

  const ProfileSetupPage({super.key, required this.token});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileSetupBloc(),
      child: ProfileSetupView(token: token),
    );
  }
}

class ProfileSetupView extends StatelessWidget {
  final String token;
  const ProfileSetupView({super.key, required this.token});

  static const _indianStates = [
    'Andhra Pradesh',
    'Arunachal Pradesh',
    'Assam',
    'Bihar',
    'Chhattisgarh',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jharkhand',
    'Karnataka',
    'Kerala',
    'Madhya Pradesh',
    'Maharashtra',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Odisha',
    'Punjab',
    'Rajasthan',
    'Sikkim',
    'Tamil Nadu',
    'Telangana',
    'Tripura',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal',
    'Andaman and Nicobar Islands',
    'Chandigarh',
    'Dadra and Nagar Haveli and Daman and Diu',
    'Delhi',
    'Jammu and Kashmir',
    'Ladakh',
    'Lakshadweep',
    'Puducherry',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Your Profile')),
      body: BlocConsumer<ProfileSetupBloc, ProfileSetupState>(
        listener: (context, state) {
          if (state.status == ProfileSetupStatus.success) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const DashboardPage()),
            );
          } else if (state.status == ProfileSetupStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Submission Failed'),
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Personal Details',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  hintText: 'Full Name',
                  onChanged: (val) => context.read<ProfileSetupBloc>().add(
                    ProfileFullNameChanged(val),
                  ),
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  hintText: 'Phone Number',
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (val) => context.read<ProfileSetupBloc>().add(
                    ProfilePhoneChanged(val),
                  ),
                ),
                const SizedBox(height: 12),
                // Gender Dropdown
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  value: ['MALE', 'FEMALE', 'OTHER'].contains(state.gender)
                      ? state.gender
                      : null,
                  decoration: const InputDecoration(
                    hintText: 'Gender',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'MALE', child: Text('Male')),
                    DropdownMenuItem(value: 'FEMALE', child: Text('Female')),
                    DropdownMenuItem(value: 'OTHER', child: Text('Other')),
                  ],
                  onChanged: (val) {
                    if (val != null) {
                      context.read<ProfileSetupBloc>().add(
                        ProfileGenderChanged(val),
                      );
                    }
                  },
                ),
                const SizedBox(height: 12),
                // DOB Picker
                InkWell(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime(1995, 8, 15),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      context.read<ProfileSetupBloc>().add(
                        ProfileDobChanged(picked),
                      );
                    }
                  },
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      hintText: 'Date of Birth',
                      border: OutlineInputBorder(),
                    ),
                    child: Text(
                      state.dob == null
                          ? 'Select Date of Birth'
                          : state.dob!.toIso8601String().split('T')[0],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Address Details',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  hintText: 'Pincode',
                  keyboardType: TextInputType.number,
                  onChanged: (val) => context.read<ProfileSetupBloc>().add(
                    ProfileAddressChanged('pincode', val),
                  ),
                ),
                const SizedBox(height: 12),
                // State Dropdown (List of Indian States)
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  value:
                      ProfileSetupView._indianStates.contains(
                        state.address['state'],
                      )
                      ? state.address['state']
                      : null,
                  decoration: const InputDecoration(
                    hintText: 'State',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                  ),
                  items: ProfileSetupView._indianStates.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      context.read<ProfileSetupBloc>().add(
                        ProfileAddressChanged('state', val),
                      );
                    }
                  },
                ),
                CustomTextField(
                  hintText: 'City',
                  onChanged: (val) => context.read<ProfileSetupBloc>().add(
                    ProfileAddressChanged('city', val),
                  ),
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  hintText: 'House No / Flat No',
                  onChanged: (val) => context.read<ProfileSetupBloc>().add(
                    ProfileAddressChanged('houseNo', val),
                  ),
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  hintText: 'Area / Colony',
                  onChanged: (val) => context.read<ProfileSetupBloc>().add(
                    ProfileAddressChanged('area', val),
                  ),
                ),
                const SizedBox(height: 12),
                // Address Type
                // Address Type Dropdown
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  value:
                      ['HOME', 'OFFICE'].contains(state.address['addressType'])
                      ? state.address['addressType']
                      : null,
                  decoration: const InputDecoration(
                    hintText: 'Address Type (HOME/WORK)',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'HOME', child: Text('Home')),
                    DropdownMenuItem(value: 'OFFICE', child: Text('Office')),
                  ],
                  onChanged: (val) {
                    if (val != null) {
                      context.read<ProfileSetupBloc>().add(
                        ProfileAddressChanged('addressType', val),
                      );
                    }
                  },
                ),

                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: state.status == ProfileSetupStatus.loading
                        ? null
                        : () {
                            context.read<ProfileSetupBloc>().add(
                              ProfileSubmit(token),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppTheme.primaryColor,
                    ),
                    child: state.status == ProfileSetupStatus.loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Save & Continue',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}
