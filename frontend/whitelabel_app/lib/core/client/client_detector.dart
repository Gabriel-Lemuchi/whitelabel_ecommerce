//Faz uma função para verificar se o email termina com "@dev.com" ou "@in8.com".
//Essa captura é feita para definir as cores da aplicação

class ClientDetector {
  //inicialia a string como default
  static String _client = "default";

  static void setClientFromEmail(String email) {
    email = email.trim().toLowerCase();

    //Se o email encerrar com @dev.com, ele define a string "devnology" pro _client
    //Se o email encerrar com @in8.com, ele define a string "in8" pro _client
    if (email.endsWith("@dev.com")) {
      _client = "devnology";
    } else if (email.endsWith("@in8.com")) {
      _client = "in8";
    }
    //Se não for nenhum dos dois casos, ela segue como foi inicializada
    else {
      _client = "default";
    }
  }

  static String getClient() => _client;
}
