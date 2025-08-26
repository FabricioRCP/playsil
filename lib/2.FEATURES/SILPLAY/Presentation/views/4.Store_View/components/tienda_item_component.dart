class TiendaItem {
  final String nombre;
  final String descripcion;
  final String icono;
  final int precio;
  final String tipoMoneda; // "monedas" o "tokens"
  final Function comprar; // Acción que se ejecuta al comprar

  TiendaItem({
    required this.nombre,
    required this.descripcion,
    required this.icono,
    required this.precio,
    required this.tipoMoneda,
    required this.comprar,
  });
}
