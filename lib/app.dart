import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:checkout_app/bloc/transaction/transaction_bloc.dart';
import 'package:checkout_app/data/data_providers/payment_data_provider.dart';
import 'package:checkout_app/data/repositories/payment_repository.dart';
import 'package:checkout_app/view/home_page.dart';
import 'package:checkout_app/network/network_client.dart';
import 'package:checkout_app/utils/bloc_observer.dart';

class HabariPayApp {
  static Widget initialize({
    required String baseUrl,
    required String privateKey,
  }) {
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    Bloc.observer = AppBlocObserver();

    final networkClient = NetworkClient(baseUrl: baseUrl, privateKey: privateKey);

    return RepositoryProvider.value(
      value: PaymentRepository(dataProvider: PaymentDataProvider(client: networkClient)),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => TransactionBloc(
              repository: context.read<PaymentRepository>(),
            ),
          )
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const HomePage(),
        ),
      ),
    );
  }
}
