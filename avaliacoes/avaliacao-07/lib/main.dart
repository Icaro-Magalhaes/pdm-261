import 'package:material_ui/material_ui.dart';
import 'models/data.dart';
import 'widgets/email_widget.dart';
import 'destinations.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reply',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  void selectDestination(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Widget buildContent(BuildContext context) {
    if (selectedIndex == 0) {
      return ListView.builder(
        key: const ValueKey(0),
        itemCount: emails.length,
        itemBuilder: (context, index) {
          return EmailWidget(
            email: emails[index],
          );
        },
      );
    }

    return Center(
      key: ValueKey(selectedIndex),
      child: Text(
        destinations[selectedIndex].label,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isWide =
        MediaQuery.sizeOf(context).width >= 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reply'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            width: isWide ? 100 : 0,
            child: ClipRect(
              child: OverflowBox(
                alignment: Alignment.centerLeft,
                minWidth: 100,
                maxWidth: 100,
                child: NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: selectDestination,
                  labelType: NavigationRailLabelType.all,
                  destinations: destinations.map((destination) {
                    return NavigationRailDestination(
                      icon: Icon(destination.icon),
                      label: Text(destination.label),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: buildContent(context),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.edit),
      ),
      bottomNavigationBar: AnimatedSize(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        child: isWide
            ? const SizedBox(
                width: double.infinity,
                height: 0,
              )
            : NavigationBar(
                selectedIndex: selectedIndex,
                onDestinationSelected: selectDestination,
                destinations: destinations.map((destination) {
                  return NavigationDestination(
                    icon: Icon(destination.icon),
                    label: destination.label,
                  );
                }).toList(),
              ),
      ),
    );
  }
}