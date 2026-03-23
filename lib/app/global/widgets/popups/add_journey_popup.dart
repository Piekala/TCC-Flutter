import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gotd/app/global/widgets/popups/shared/popup_theme_data.dart';
import 'package:gotd/app/global/widgets/popups/shared/themed_popup_dialog.dart';
import 'package:gotd/app/global/widgets/popups/shared/themed_popup_save_button.dart';
import 'package:gotd/app/global/widgets/popups/shared/themed_popup_text_field.dart';

class AddJourneyPopup extends StatefulWidget {
  const AddJourneyPopup({
    super.key,
    required this.onSaveEvolutionary,
  });

  final Function(String, String) onSaveEvolutionary;

  @override
  State<AddJourneyPopup> createState() => _AddJourneyPopupState();
}

class _AddJourneyPopupState extends State<AddJourneyPopup> {
  final _jornadaTitleCtrl = TextEditingController();
  final _jornadaCategoryCtrl = TextEditingController();

  @override
  void dispose() {
    _jornadaTitleCtrl.dispose();
    _jornadaCategoryCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeData = PopupThemeData.fromContext(context);

    return ThemedPopupDialog(
      themeData: themeData,
      maxHeightFactor: 0.55,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Nova Jornada',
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
                  Icon(Icons.map_outlined, size: 50, color: themeData.primaryColor),
                  const SizedBox(height: 10),
                  Text(
                    'Jornada de Longo Prazo',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontFamily: GoogleFonts.ebGaramond().fontFamily,
                          color: themeData.textColor,
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'Um caminho de aprendizado com etapas e um objetivo final claro.',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: themeData.hintColor),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ThemedPopupTextField(
                    controller: _jornadaTitleCtrl,
                    hintText: 'Tema da Jornada (Ex: Mestrado em Computação)',
                    themeData: themeData,
                  ),
                  const SizedBox(height: 10),
                  ThemedPopupTextField(
                    controller: _jornadaCategoryCtrl,
                    hintText: 'Objetivo Final (Ex: Hobby, Profissionalização)',
                    themeData: themeData,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          ThemedPopupSaveButton(
            label: 'Salvar Jornada',
            backgroundColor: themeData.buttonBackgroundColor,
            textColor: themeData.buttonTextColor,
            onPressed: () {
              widget.onSaveEvolutionary(
                _jornadaTitleCtrl.text,
                _jornadaCategoryCtrl.text,
              );
            },
          ),
        ],
      ),
    );
  }
}
