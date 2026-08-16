import '../domain/pedido.dart';

abstract class PedidosRepository {
  Future<List<Pedido>> obtenerTodos();

  Future<Pedido?> obtenerPorId(String id);

  /// Pedidos que todavía no llegaron a un estado final (ni entregados ni
  /// cancelados). Es lo que un panel de "por atender" necesita mostrar.
  Future<List<Pedido>> obtenerPendientes();
}
