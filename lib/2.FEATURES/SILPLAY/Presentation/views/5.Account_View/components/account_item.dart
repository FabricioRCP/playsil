class AccountItem {
  final String label;
  final String subtitle;
  final String iconPath;
  final int id;

  AccountItem({
    required this.label,
    required this.iconPath,
    required this.subtitle,
    required this.id,
  });
}

List<AccountItem> accountItems = [
  AccountItem(
    id: 1,
    label: "Preguntas Frecuentes",
    iconPath: "assets/icons/account_icons/preguntas.svg",
    subtitle: "Respuestas a dudas comunes",
  ),
  AccountItem(
    id: 2,
    label: "Política de Privacidad",
    iconPath: "assets/icons/account_icons/candado.svg",
    subtitle: "Conoce nuestra política de privacidad",
  ),
  AccountItem(
    id: 3,
    label: "Acerca de los Integrantes",
    iconPath: "assets/icons/account_icons/equipo.svg",
    subtitle: "Conoce al equipo detrás",
  ),
  AccountItem(
    id: 4,
    label: "Colabora con el Proyecto",
    iconPath: "assets/icons/account_icons/donacion.svg",
    subtitle: "Apoye esta iniciativa",
  ),
];
