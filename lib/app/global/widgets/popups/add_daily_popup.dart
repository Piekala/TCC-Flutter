import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gotd/app/global/widgets/popups/shared/popup_theme_data.dart';
import 'package:gotd/app/global/widgets/popups/shared/themed_popup_dialog.dart';
import 'package:gotd/app/global/widgets/popups/shared/themed_popup_save_button.dart';
import 'package:gotd/app/global/widgets/popups/shared/themed_popup_text_field.dart';

class AddDailyPopup extends StatefulWidget {
  const AddDailyPopup({
    super.key,
    required this.onSaveRecurrent,
  });

  final Function(String) onSaveRecurrent;

  @override
  State<AddDailyPopup> createState() => _AddDailyPopupState();
}

class _AddDailyPopupState extends State<AddDailyPopup> {
  final _diariaNameCtrl = TextEditingController();

  @override
  void dispose() {
    _diariaNameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeData = PopupThemeData.fromContext(context);

    return ThemedPopupDialog(
      themeData: themeData,
      maxHeightFactor: 0.4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Nova Diária Recorrente',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontFamily: GoogleFonts.ebGaramond().fontFamily,
                  color: themeData.textColor,
                  fontSize: 28,
                ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.track_changes_outlined,
                    size: 50,
                    color: themeData.primaryColor,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Diária',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontFamily: GoogleFonts.ebGaramond().fontFamily,
                          color: themeData.textColor,
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'Este será um hábito ou atividade que você deseja realizar diariamente para seu crescimento pessoal.',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: themeData.hintColor),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ThemedPopupTextField(
                    controller: _diariaNameCtrl,
                    hintText: 'Nome (Ex: Tomar medicação, pagar contas)',
                    themeData: themeData,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          ThemedPopupSaveButton(
            label: 'Salvar Diária',
            backgroundColor: themeData.buttonBackgroundColor,
            textColor: themeData.buttonTextColor,
            onPressed: () => widget.onSaveRecurrent(_diariaNameCtrl.text),
          ),
        ],
      ),
    );
  }
}
