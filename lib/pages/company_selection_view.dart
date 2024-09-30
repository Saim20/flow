import 'package:flutter/material.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/widgets/loading_button.dart';

class CompanySelectionView extends StatefulWidget {
  const CompanySelectionView({super.key});

  @override
  State<CompanySelectionView> createState() => _CompanySelectionViewState();
}

class _CompanySelectionViewState extends State<CompanySelectionView> {
  final TextEditingController companyCodeController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        shrinkWrap: true,
        children: [
          const SizedBox(height: 20),
          Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: defaultPadding, vertical: defaultPadding10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Company Name',
                    style: TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: companyNameController,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'You must enter a name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Company Code',
                    style: TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: companyCodeController,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'You must enter a code';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  LoadingButton(
                      child: const Text('Submit'),
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          String result = await dataController.bindCompany(
                              companyNameController.text,
                              companyCodeController.text);
                          resultProcessor(
                              result: result,
                              successMessage: 'Company assigned successfully',
                              context: context);
                        }
                      }),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
