import 'package:demoo/shared/theme/theme.dart';
import 'package:demoo/shared/theme/util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/jsonplaceholder/presentation/pages/posts_page.dart';
import 'features/jsonplaceholder/presentation/provider/post_provider.dart';
import 'features/jsonplaceholder/di/injection_jsonplaceholder.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = createTextTheme(context, "Montserrat", "Roboto");
    MaterialTheme theme = MaterialTheme(textTheme);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => sl<PostProvider>(),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: theme.light(),
        darkTheme: theme.dark(),
        themeMode: ThemeMode.system,
        home: const PostsPage(),
      ),
    );
  }
}
