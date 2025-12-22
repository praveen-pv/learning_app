import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/totdo_provider/todo_provider.dart';
import '../../widgets/drawer_widget.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchCtrl = TextEditingController();
  final ScrollController _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ToDoProvider>().fetchTodos(isRefresh: true);
    });

    _scrollCtrl.addListener(() {
      if (_scrollCtrl.position.pixels ==
          _scrollCtrl.position.maxScrollExtent) {
        context.read<ToDoProvider>().loadMore();
      }
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final textColor = Theme.of(context).textTheme.bodyMedium!.color;

    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      backgroundColor: bgColor,

      body: Column(
        children: [
          /// 🔹 CUSTOM APP BAR (ALWAYS VISIBLE)
          Container(
            height: 80,
            decoration: const BoxDecoration(
              color: Color(0xff5B86E5),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () =>
                          _scaffoldKey.currentState?.openDrawer(),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          "To-Do List",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications_none,
                          color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// 🔹 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: "Search tasks...",
                prefixIcon:
                Icon(Icons.search, color: Colors.grey.shade600),
                filled: true,
                fillColor: Theme.of(context).cardColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: context.read<ToDoProvider>().searchTodos,
            ),
          ),

          /// 🔹 BODY (STATE HANDLING)
          Expanded(
            child: Consumer<ToDoProvider>(
              builder: (context, todoProvider, _) {
                /// LOADING
                if (todoProvider.isLoading &&
                    todoProvider.todos.isEmpty) {
                  return const Center(
                    child: SpinKitFadingCircle(
                        color: Color(0xff5B86E5)),
                  );
                }

                /// ERROR
                if (todoProvider.error != null &&
                    todoProvider.todos.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline,
                            size: 60, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(todoProvider.error!,
                            style: TextStyle(color: textColor)),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () =>
                              todoProvider.refresh(),
                          child: const Text("Retry"),
                        ),
                      ],
                    ),
                  );
                }

                /// EMPTY STATE (AFTER CLEAR CACHE)
                if (todoProvider.todos.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox_outlined,
                            size: 70, color: Colors.grey),
                        const SizedBox(height: 12),
                        Text(
                          "No To-Dos Found",
                          style: TextStyle(
                              color: textColor,
                              fontSize: 16),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () =>
                              todoProvider.fetchTodos(
                                  isRefresh: true),
                          child: const Text("Reload"),
                        ),
                      ],
                    ),
                  );
                }

                /// TODO LIST
                return RefreshIndicator(
                  onRefresh: todoProvider.refresh,
                  child: ListView.builder(
                    controller: _scrollCtrl,
                    itemCount: todoProvider.todos.length +
                        (todoProvider.isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index ==
                          todoProvider.todos.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(
                              child:
                              CircularProgressIndicator()),
                        );
                      }

                      final todo = todoProvider.todos[index];

                      return Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius:
                          BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Checkbox(
                              value: todo.completed,
                              activeColor:
                              const Color(0xff5B86E5),
                              onChanged: (_) =>
                                  todoProvider
                                      .toggleCompleted(todo),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    todo.title,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight:
                                      FontWeight.w500,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    "Task ID: ${todo.id}",
                                    style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () =>
                                  todoProvider
                                      .toggleFavorite(todo),
                              icon: Icon(
                                todo.favorite
                                    ? Icons.favorite
                                    : Icons
                                    .favorite_border_outlined,
                                color: todo.favorite
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
