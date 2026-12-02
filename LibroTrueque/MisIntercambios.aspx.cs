using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    public partial class MisIntercambios : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Seguridad.ObtenerUsuarioIdORedirigir(this);

            if (!IsPostBack)
            {
                if (Request.QueryString["enviado"] == "1")
                {
                    MostrarMensaje("¡Propuesta de intercambio enviada correctamente!", true);
                }
                CargarIntercambios();
            }
        }

        private void CargarIntercambios()
        {
            int miUsuarioId = (int)Session["UsuarioId"];

            // Propuestas recibidas (alguien quiere un libro mío)
            DataTable dtRecibidos = ConexionBD.EjecutarConsulta(
                @"SELECT i.Id, i.Fecha, i.Estado,
                         uSol.Nombre AS NombreSolicitante, uSol.Telefono AS TelefonoSolicitante,
                         lSol.Titulo AS LibroSolicitado,
                         lOfr.Titulo + ' (' + lOfr.Grado + ' - ' + lOfr.EstadoFisico + ')' AS LibroOfrecido
                  FROM Intercambios i
                  INNER JOIN Libros lSol ON i.LibroSolicitadoId = lSol.Id
                  INNER JOIN Libros lOfr ON i.LibroOfrecidoId = lOfr.Id
                  INNER JOIN Usuarios uSol ON i.SolicitanteId = uSol.Id
                  WHERE lSol.UsuarioId = @MiUsuarioId
                  ORDER BY i.Fecha DESC",
                new SqlParameter("@MiUsuarioId", miUsuarioId));

            gvRecibidos.DataSource = dtRecibidos;
            gvRecibidos.DataBind();
            pnlSinRecibidas.Visible = dtRecibidos.Rows.Count == 0;

            // Propuestas enviadas (yo solicité el libro de otro padre)
            DataTable dtEnviados = ConexionBD.EjecutarConsulta(
                @"SELECT i.Id, i.Fecha, i.Estado,
                         uDueno.Nombre AS NombreDueno, uDueno.Telefono AS TelefonoDueno,
                         lSol.Titulo AS LibroSolicitado,
                         lOfr.Titulo + ' (' + lOfr.Grado + ' - ' + lOfr.EstadoFisico + ')' AS LibroOfrecido
                  FROM Intercambios i
                  INNER JOIN Libros lSol ON i.LibroSolicitadoId = lSol.Id
                  INNER JOIN Libros lOfr ON i.LibroOfrecidoId = lOfr.Id
                  INNER JOIN Usuarios uDueno ON lSol.UsuarioId = uDueno.Id
                  WHERE i.SolicitanteId = @MiUsuarioId
                  ORDER BY i.Fecha DESC",
                new SqlParameter("@MiUsuarioId", miUsuarioId));

            gvEnviados.DataSource = dtEnviados;
            gvEnviados.DataBind();
            pnlSinEnviadas.Visible = dtEnviados.Rows.Count == 0;
        }

        protected void gvRecibidos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int miUsuarioId = (int)Session["UsuarioId"];
            int intercambioId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "AceptarPropuesta")
            {
                AceptarIntercambio(intercambioId, miUsuarioId);
            }
            else if (e.CommandName == "RechazarPropuesta")
            {
                ConexionBD.EjecutarComando(
                    @"UPDATE i
                      SET i.Estado = 'Rechazado'
                      FROM Intercambios i
                      INNER JOIN Libros lSol ON i.LibroSolicitadoId = lSol.Id
                      WHERE i.Id = @Id AND lSol.UsuarioId = @MiUsuarioId AND i.Estado = 'Pendiente'",
                    new SqlParameter("@Id", intercambioId),
                    new SqlParameter("@MiUsuarioId", miUsuarioId));

                MostrarMensaje("Propuesta rechazada.", true);
            }

            CargarIntercambios();
        }

        private void AceptarIntercambio(int intercambioId, int miUsuarioId)
        {
            using (SqlConnection conn = ConexionBD.ObtenerConexion())
            {
                conn.Open();
                SqlTransaction tx = conn.BeginTransaction();

                try
                {
                    int libroSolicitadoId = 0;
                    int libroOfrecidoId = 0;

                    using (SqlCommand cmdBuscar = new SqlCommand(
                        @"SELECT i.LibroSolicitadoId, i.LibroOfrecidoId, lSol.Disponible AS DispSol, lOfr.Disponible AS DispOfr
                          FROM Intercambios i
                          INNER JOIN Libros lSol ON i.LibroSolicitadoId = lSol.Id
                          INNER JOIN Libros lOfr ON i.LibroOfrecidoId = lOfr.Id
                          WHERE i.Id = @Id AND lSol.UsuarioId = @MiUsuarioId AND i.Estado = 'Pendiente'", conn, tx))
                    {
                        cmdBuscar.Parameters.AddWithValue("@Id", intercambioId);
                        cmdBuscar.Parameters.AddWithValue("@MiUsuarioId", miUsuarioId);

                        using (SqlDataReader dr = cmdBuscar.ExecuteReader())
                        {
                            if (!dr.Read())
                            {
                                tx.Rollback();
                                MostrarMensaje("No se pudo aceptar la propuesta porque ya fue procesada.", false);
                                return;
                            }

                            if (!Convert.ToBoolean(dr["DispSol"]) || !Convert.ToBoolean(dr["DispOfr"]))
                            {
                                tx.Rollback();
                                MostrarMensaje("Uno de los dos libros ya no está disponible.", false);
                                return;
                            }

                            libroSolicitadoId = Convert.ToInt32(dr["LibroSolicitadoId"]);
                            libroOfrecidoId = Convert.ToInt32(dr["LibroOfrecidoId"]);
                        }
                    }

                    // 1. Marcar el intercambio como Aceptado
                    using (SqlCommand cmdAceptar = new SqlCommand(
                        "UPDATE Intercambios SET Estado = 'Aceptado' WHERE Id = @Id", conn, tx))
                    {
                        cmdAceptar.Parameters.AddWithValue("@Id", intercambioId);
                        cmdAceptar.ExecuteNonQuery();
                    }

                    // 2. Pasar ambos libros a "intercambiado" (Disponible = 0)
                    using (SqlCommand cmdLibros = new SqlCommand(
                        "UPDATE Libros SET Disponible = 0 WHERE Id IN (@Libro1, @Libro2)", conn, tx))
                    {
                        cmdLibros.Parameters.AddWithValue("@Libro1", libroSolicitadoId);
                        cmdLibros.Parameters.AddWithValue("@Libro2", libroOfrecidoId);
                        cmdLibros.ExecuteNonQuery();
                    }

                    // 3. Rechazar otras propuestas pendientes que usaran alguno de estos dos libros
                    using (SqlCommand cmdOtros = new SqlCommand(
                        @"UPDATE Intercambios
                          SET Estado = 'Rechazado'
                          WHERE Id <> @Id AND Estado = 'Pendiente'
                            AND (LibroSolicitadoId IN (@Libro1, @Libro2) OR LibroOfrecidoId IN (@Libro1, @Libro2))", conn, tx))
                    {
                        cmdOtros.Parameters.AddWithValue("@Id", intercambioId);
                        cmdOtros.Parameters.AddWithValue("@Libro1", libroSolicitadoId);
                        cmdOtros.Parameters.AddWithValue("@Libro2", libroOfrecidoId);
                        cmdOtros.ExecuteNonQuery();
                    }

                    tx.Commit();
                    MostrarMensaje("¡Intercambio aceptado! Ya puedes ver el teléfono del otro padre para ponerse de acuerdo.", true);
                }
                catch
                {
                    tx.Rollback();
                    MostrarMensaje("Ocurrió un error al aceptar el intercambio.", false);
                }
            }
        }

        protected string ObtenerClaseEstado(string estado)
        {
            switch (estado)
            {
                case "Aceptado":
                    return "badge badge-aceptado";
                case "Rechazado":
                    return "badge badge-rechazado";
                default:
                    return "badge badge-pendiente";
            }
        }

        private void MostrarMensaje(string texto, bool exito)
        {
            pnlMensaje.Visible = true;
            pnlMensaje.CssClass = exito ? "alerta alerta-exito" : "alerta alerta-error";
            litMensaje.Text = Server.HtmlEncode(texto);
        }
    }
}
