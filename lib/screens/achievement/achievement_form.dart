import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/achievement.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';

class AchievementFormPage extends StatefulWidget {
  const AchievementFormPage({super.key});

  @override
  State<AchievementFormPage> createState() => _AchievementFormPageState();
}

class _AchievementFormPageState extends State<AchievementFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Same fields and types as the Achievement model
  String _award = "";
  String _awardLabel = "";
  String _category = "";
  int _month = 1; // 1 (January) through 12 (December)
  int? _year;
  String _event = "";
  String _organization = "";
  String _description = "";

  final List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  Widget build(BuildContext context) {
    Widget form = Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAwardField(),
            _buildAwardLabelField(),
            _buildCategoryField(),
            _buildMonthField(),
            _buildYearField(),
            _buildEventField(),
            _buildOrganizationField(),
            _buildDescriptionField(),
            _buildSubmitButton(),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Add Achievement Form')),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(20),
            constraints: const BoxConstraints(maxWidth: 600),
            child: form,
          ),
        ),
      ),
    );
  }

  Widget _buildAwardField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: "Example: 1st, Gold, Honorable",
          labelText: "Award",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        onChanged: (String? value) {
          setState(() {
            _award = value!;
          });
        },
        validator: (String? value) {
          if (value == null || value.trim().isEmpty) {
            return "Award must not be empty!";
          }
          return null;
        },
      ),
    );
  }

  Widget _buildAwardLabelField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: "Example: Place, Medal, Mention",
          labelText: "Award Label",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        onChanged: (String? value) {
          setState(() {
            _awardLabel = value!;
          });
        },
        validator: (String? value) {
          if (value == null || value.trim().isEmpty) {
            return "Award label must not be empty!";
          }
          return null;
        },
      ),
    );
  }

  Widget _buildCategoryField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: "Example: Mathematics, English, etc.",
          labelText: "Category",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        onChanged: (String? value) {
          setState(() {
            _category = value!;
          });
        },
        validator: (String? value) {
          if (value == null || value.trim().isEmpty) {
            return "Category must not be empty!";
          }
          return null;
        },
      ),
    );
  }

  Widget _buildMonthField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: DropdownButtonFormField<int>(
        decoration: InputDecoration(
          labelText: "Month",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        initialValue: _month,
        // Shows the month name, but stores its number (January = 1)
        items: [
          for (var number = 1; number <= 12; number++)
            DropdownMenuItem(value: number, child: Text(_months[number - 1])),
        ],
        onChanged: (int? newValue) {
          setState(() {
            _month = newValue!;
          });
        },
      ),
    );
  }

  Widget _buildYearField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: "2026",
          labelText: "Year",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        keyboardType: TextInputType.number,
        onChanged: (String? value) {
          setState(() {
            _year = int.tryParse(value!.trim());
          });
        },
        validator: (String? value) {
          if (value == null || value.trim().isEmpty) {
            return "Year must not be empty!";
          } else {
            final num = int.tryParse(value.trim());

            if (num == null || num < 0) {
              return "Year must be a positive number!";
            }
          }
          return null;
        },
      ),
    );
  }

  Widget _buildEventField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: "Example: Olimpiade Sains Nasional (Optional)",
          labelText: "Event",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        onChanged: (String? value) {
          setState(() {
            _event = value!;
          });
        },
      ),
    );
  }

  Widget _buildOrganizationField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: "Example: Pusat Prestasi Nasional (Optional)",
          labelText: "Organization",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        onChanged: (String? value) {
          setState(() {
            _organization = value!;
          });
        },
      ),
    );
  }

  Widget _buildDescriptionField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        maxLines: 5,
        decoration: InputDecoration(
          hintText: "Achievement Description",
          labelText: "Description",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
        ),
        onChanged: (String? value) {
          setState(() {
            _description = value!;
          });
        },
        validator: (String? value) {
          if (value == null || value.trim().isEmpty) {
            return "Description must not be empty!";
          }
          return null;
        },
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Colors.lightBlue),
          ),
          onPressed: _submit,
          child: const Text("Save", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!await ensureLoggedIn(context)) return;
    if (!mounted) return;
    if (!_formKey.currentState!.validate()) return;

    final token = context.read<AuthState>().token;
    if (token == null) return;

    try {
      await context.read<ApiClient>().createAchievement(
        _buildAchievement(),
        token: token,
      );
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (context) {
          return _buildFormReport();
        },
      );
    } on ApiException catch (e) {
      await _handleApiError(e);
    }
  }

  Achievement _buildAchievement() {
    return Achievement(
      award: _award,
      awardLabel: _awardLabel,
      category: _category,
      month: _month,
      year: _year!,
      event: _event,
      organization: _organization,
      description: _description,
    );
  }

  Future<void> _handleApiError(ApiException e) async {
    if (!mounted) return;

    // An expired or invalid token: log out and ask the user to log in again
    if (e.statusCode == 401) {
      await context.read<AuthState>().logout();
      if (!mounted) return;
      await ensureLoggedIn(context);
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Failed to create achievement: ${e.statusCode}')),
    );
  }

  Widget _buildFormReport() {
    Widget report = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Award: $_award'),
        Text('Award Label: $_awardLabel'),
        Text('Category: $_category'),
        Text('Month: ${_months[_month - 1]}'),
        Text('Year: $_year'),
        Text('Event: $_event'),
        Text('Organization: $_organization'),
        Text('Description: $_description'),
      ],
    );

    return AlertDialog(
      title: const Text('Achievement added successfully!'),
      content: SingleChildScrollView(child: report),
      actions: [
        TextButton(
          child: const Text('OK'),
          onPressed: () {
            Navigator.pop(context);
            _formKey.currentState!.reset();
            // reset() only clears the fields on screen, so clear the saved values too
            setState(() {
              _award = "";
              _awardLabel = "";
              _category = "";
              _year = null;
              _event = "";
              _organization = "";
              _description = "";
            });
          },
        ),
      ],
    );
  }
}
