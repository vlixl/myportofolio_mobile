import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyApp(apiClient: ApiClient()));
}

// Inter for normal text, Plus Jakarta Sans for headings and titles
TextTheme buildTextTheme(TextTheme base) {
  final body = GoogleFonts.interTextTheme(base);
  final headers = GoogleFonts.plusJakartaSansTextTheme(base);

  // Start with Inter everywhere, then swap the header styles to Jakarta
  return body.copyWith(
    displayLarge: headers.displayLarge,
    displayMedium: headers.displayMedium,
    displaySmall: headers.displaySmall,
    headlineLarge: headers.headlineLarge,
    headlineMedium: headers.headlineMedium,
    headlineSmall: headers.headlineSmall,
    titleLarge: headers.titleLarge,
    titleMedium: headers.titleMedium,
    titleSmall: headers.titleSmall,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({required this.apiClient, super.key});

  final ApiClient apiClient;

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.indigo,
        secondary: Colors.amber[700],
      ),
      useMaterial3: true,
    );

    // MultiProvider wraps the app and injects a collection of Provider objects.
    // We usually use Provider object to pass one or more frequently reused objects such as API client or authentication state to the widgets in the tree.
    return MultiProvider(
      providers: [
        Provider.value(value: apiClient),
        ChangeNotifierProvider(create: (context) => AuthState(apiClient)),
      ],
      child: MaterialApp(
        title: 'MyPortfolio',
        debugShowCheckedModeBanner: false,
        theme: base.copyWith(textTheme: buildTextTheme(base.textTheme)),
        home: MyHomePage(),
      ),
    );
  }
}
