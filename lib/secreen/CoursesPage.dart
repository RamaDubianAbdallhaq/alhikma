

import 'package:alhikma/blocs/book/book_cubit.dart';
import 'package:alhikma/blocs/book/book_state.dart';
import 'package:alhikma/blocs/cubit_app/statues.dart';
import 'package:alhikma/config/AppColors.dart';
import 'package:alhikma/secreen/HadithListPage.dart';
import 'package:alhikma/secreen/HadithListpageser.dart';
import 'package:alhikma/secreen/ProfilePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BookCubit()..fetchBooks(),
      child: BlocBuilder<BookCubit, BookStates>(
        builder: (context, state) {
          final cubit = BookCubit.get(context);

          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              backgroundColor: AppColors.primary,
              title: const Text(
                'المقررات',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: true,
              actions: [
                Builder(
                  builder: (context) {
                    return IconButton(
                      icon: const Icon(
                        Icons.person_outline,
                        color: Colors.white,
                        size: 30,
                      ),
                      onPressed: () {
                        Scaffold.of(context).openEndDrawer();
                      },
                    );
                  },
                ),
              ],
            ),
            endDrawer: const Drawer(child: ProfilePage()),
            body: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 24.0,
              ),
              child:
                  state is LoadingState
                      ? const Center(child: CircularProgressIndicator())
                      : Column(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => const HadithListPage(),
                                  ),
                                );
                              },
                              child: _buildCourseCard(
                                number: '40',
                                title: 'الأربعون النووية',
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // const SizedBox(height: 24),
                          ...cubit.books.map((book) {
                            return Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) =>
                                          // HadithListScreen(bookId: book.id),
                                          Hadithlistpageser(book: book),
                                    ),
                                  );
                                },
                                child: _buildCourseCard(
                                  number: book.id.toString(),
                                  title: book.title,
                                ),
                              ),
                            );
                          }).toList(),
                        ],
                      ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCourseCard({required String number, required String title}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.w300,
              color: AppColors.text,
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComingSoonCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.access_time, size: 50, color: AppColors.text),
          const SizedBox(height: 8),
          Text(
            'قريباً',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
        ],
      ),
    );
  }
}
