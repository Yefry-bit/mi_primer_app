# Mi Primer App

Un sistema móvil diseñado para registrar y monitorear reportes de incidencias en tiempo real. Permite gestionar eficientemente el ciclo de vida de los reportes y geolocalizar sus eventos asociados.

## El dominio

- `Reporte` — entidad principal. Identidad: `id`.
- `Ubicacion` — objeto de valor.
- `EstadoReporte` — sellada: Borrador · Enviado · EnRevision · Resuelto · Rechazado.

Decisión: modelo escrito con freezed, porque reduce el código repetitivo, garantiza la inmutabilidad de las entidades y facilita la serialización en el dominio.

## Cómo correrlo

```bash
flutter pub get
flutter test
flutter run