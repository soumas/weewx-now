import 'package:hive_ce/hive_ce.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/entities/app_settings.dart';

@GenerateAdapters([AdapterSpec<AppSettings>()])
part 'hive_adapters.g.dart';
