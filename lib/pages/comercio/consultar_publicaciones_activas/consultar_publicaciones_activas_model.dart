import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'consultar_publicaciones_activas_widget.dart'
    show ConsultarPublicacionesActivasWidget;
import 'package:flutter/material.dart';

class ConsultarPublicacionesActivasModel
    extends FlutterFlowModel<ConsultarPublicacionesActivasWidget> {
  ///  Local state fields for this page.

  String? nombreBusqueda;

  Estado? estadoFiltro;

  ///  State fields for stateful widgets in this page.

  // State field(s) for searchBar widget.
  FocusNode? searchBarFocusNode;
  TextEditingController? searchBarTextController;
  String? Function(BuildContext, String?)? searchBarTextControllerValidator;
  // State field(s) for DropDownEstado widget.
  String? dropDownEstadoValue;
  FormFieldController<String>? dropDownEstadoValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchBarFocusNode?.dispose();
    searchBarTextController?.dispose();
  }
}
