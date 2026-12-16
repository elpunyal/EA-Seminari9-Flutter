# LOG
Aquest document és la bitàcola del projecte: serveix per registrar el que s'ha fet i quins prompts d'IA s'han fet servir per fer-ho.

## Eines i models d'IA utilitzats
- **Google Gemini**: Model Gemini 3.6 Flash.
- **Copilot de VS Code**: Utilitzat per generar els comentaris necessaris al codi.

## Registre d'usos de la IA

### Ús 1
**Prompt literal:**
"Com puc serialitzar i deserialitzar un camp DateTime en un model de Dart amb fromJson i toJson?"

**Resposta de la IA:** Va explicar com convertir la data amb `toIso8601String()` i `DateTime.parse()`, i va afegir un camp `id` al model sense comprovar nuls al JSON.

**Incoherències detectades:** Va incloure un camp `id` que no demana l'enunciat i accedia a `json['text']` i `json['sender']` sense controlar nuls.

**Solució/adaptació manual:** A `lib/models/message.dart` es van deixar només `text`, `sender` i `date`, fent servir `as String? ?? ''`.

---

### Ús 2
**Prompt literal:**
"Com puc crear un ChangeNotifier amb Provider per guardar una llista de missatges i actualitzar la pantalla quan s'afegeix un missatge nou?"

**Resposta de la IA:** Va mostrar un `ChangeNotifier` amb `List<Message>` buida i `notifyListeners()`, i va proposar llegir-lo amb `context.read<ChatProvider>()`.

**Incoherències detectades:** `context.read` no escolta els canvis del provider i la llista no es repintava; a més, en començar buida no es veia cap missatge a l'esquerra.

**Solució/adaptació manual:** Es va crear `lib/providers/chat_provider.dart` amb un missatge inicial d'`Ana`, es va registrar a `lib/main.dart` i es va fer servir `context.watch<ChatProvider>()` a `lib/screens/chat_screen.dart`.

---

### Ús 3
**Prompt literal:**
"Com puc afegir una nova ruta amb nom '/chat' a GetMaterialApp i obrir-la des d'un FloatingActionButton?"

**Resposta de la IA:** Va indicar que cal afegir `GetPage(name: '/chat', page: () => const ChatScreen())` a `getPages` i cridar `Get.toNamed('/chat')` des del botó.

**Incoherències detectades:** Cap incoherència.

**Solució/adaptació manual:** Es va afegir la ruta `/chat` a `lib/main.dart` i el `FloatingActionButton` a `lib/screens/home_screen.dart`.

---

### Ús 4
**Prompt literal:**
"Com puc desactivar un ElevatedButton a Flutter quan un TextField està buit utilitzant GetX amb .obs i Obx sense fer servir setState?"

**Resposta de la IA:** Va proposar un `StatefulWidget` amb `setState` i, en passar-ho a GetX, va embolcallar tot el `Scaffold` dins d'un `Obx`.

**Incoherències detectades:** L'enunciat prohibeix `setState`, i posar tot el `Scaffold` dins d'`Obx` repinta tota la pantalla a cada lletra.

**Solució/adaptació manual:** Es va fer `ChatScreen` com a `StatelessWidget`, es va crear `lib/controllers/chat_controller.dart` amb `text = ''.obs` i a `lib/screens/chat_screen.dart` només es va embolcallar l'`ElevatedButton` amb `Obx`.

---

### Ús 5
**Prompt literal:**
"Com puc buidar un TextField en enviar un missatge des d'un GetxController i alliberar el TextEditingController correctament?"

**Resposta de la IA:** Va indicar que només cal cridar `textController.clear()` dins del mètode `send()`.

**Incoherències detectades:** `clear()` no dispara `onChanged`, així que `text.value` no es buidava i el botó Enviar quedava activat; tampoc alliberava el controlador.

**Solució/adaptació manual:** A `lib/controllers/chat_controller.dart` es va afegir `text.value = ''` després de `clear()` i `textController.dispose()` dins d'`onClose()`.

---

### Ús 6
**Prompt literal:**
"Com puc alinear els missatges propis a la dreta i els dels altres a l'esquerra dins d'un ListView.builder a Flutter?"

**Resposta de la IA:** Va posar un `ListView.builder` directament dins d'una `Column` amb `Align` per les bombolles i l'hora a cada missatge.

**Incoherències detectades:** Un `ListView.builder` dins d'una `Column` sense `Expanded` dona error de layout, i mostrar l'hora no ho demanava l'enunciat.

**Solució/adaptació manual:** A `lib/screens/chat_screen.dart` es va embolcallar el `ListView.builder` amb `Expanded`, es va deixar només el text a la bombolla i es va alinear segons `m.sender == 'yo'`.
