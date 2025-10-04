// ignore_for_file: unused_element

import 'dart:io';
import 'dart:typed_data';

import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfPreviewParams {
  PdfPreviewParams({
    required this.fileName,
    this.pdfUrl,
    this.pdfBytes,
  });

  final String fileName;
  final String? pdfUrl;
  final Uint8List? pdfBytes;
}

class PdfPreviewScreen extends ConsumerWidget {
  const PdfPreviewScreen({
    super.key,
    required this.params,
  });

  final PdfPreviewParams params;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future<String?> getDownloadPath() async {
      if (Platform.isAndroid) {
        if (await Permission.storage.request().isGranted) {
          final directory = Directory('/storage/emulated/0/Download');
          if (directory.existsSync()) {
            return directory.path;
          }
        }
      } else if (Platform.isIOS) {
        final directory = await getApplicationDocumentsDirectory();
        return directory.path;
      }
      return null;
    }

    Future<void> downloadPressed() async {
      final downloadPath = await getDownloadPath();
      if (downloadPath == null) {
        return;
      }

      if (!context.mounted) return;

      final file = File(
        '$downloadPath/${params.fileName}.pdf',
      );

      final bytes = params.pdfBytes;

      if (bytes == null) return;

      await file.writeAsBytes(bytes);

      if (!context.mounted) return;

      context.showSuccessSnackBar(context.appLocalizations.pdfDownload);
    }

    Future<void> sharePdf() async {
      try {
        await Share.shareXFiles(
          [
            XFile.fromData(
              Uint8List.fromList(params.pdfBytes!),
              name: params.fileName,
              mimeType: 'application/pdf',
            ),
          ],
          fileNameOverrides: [
            '${params.fileName}.pdf',
          ],
        );
      } catch (e) {
        return;
      }
    }

    return AppScaffold(
      appBar: AppBar(
        title: AppText(text: params.fileName),
        actions: [
          IconButton(
            onPressed: sharePdf,
            icon: Icon(
              Icons.share,
              color: context.appColors.primary,
            ),
          ),
        ],
      ),
      padding: EdgeInsets.zero,
      body: SfPdfViewerTheme(
        data: SfPdfViewerThemeData(
          backgroundColor: context.appColors.primaryBg,
        ),
        child: params.pdfBytes != null
            ? SfPdfViewer.memory(
                Uint8List.fromList(params.pdfBytes!),
              )
            : SfPdfViewer.network(
                params.pdfUrl!,
              ),
      ),
    );
  }
}
