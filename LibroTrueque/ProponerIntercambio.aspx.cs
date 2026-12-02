using System;
using System.Data;
using System.Data.SqlClient;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    public partial class ProponerIntercambio : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Seguridad.ObtenerUsuarioIdORedirigir(this);

            if (!IsPostBack)
            {
                CargarDatos();
            }
        }

        private void CargarDatos()
        {
            int libroSolicitadoId;
            if (!int.TryParse(Request.QueryString["libroId"], out libroSolicitadoId))
            {
                MostrarError("El libro seleccionado no es válido.");
                return;
            }

            int miUsuarioId = (int)Session["UsuarioId"];

            DataTable dtLibro = ConexionBD.EjecutarConsulta(
                @"SELECT l.Id, l.UsuarioId, l.Titulo, l.Materia, l.Grado, l.EstadoFisico, l.Disponible, u.Nombre AS Dueno
                  FROM Libros l
                  INNER JOIN Usuarios u ON l.UsuarioId = u.Id
                  WHERE l.Id = @LibroId",
                new SqlParameter("@LibroId", libroSolicitadoId));

            if (dtLibro.Rows.Count == 0)
            {
                MostrarError("El libro no existe.");
                return;
            }

            DataRow libro = dtLibro.Rows[0];
            if (!Convert.ToBoolean(libro["Disponible"]))
            {
                MostrarError("Este libro ya fue intercambiado.");
                return;
            }

            if (Convert.ToInt32(libro["UsuarioId"]) == miUsuarioId)
            {
                MostrarError("No puedes proponer un intercambio por tu propio libro.");
                return;
            }

            litLibroSolicitado.Text = Server.HtmlEncode(libro["Titulo"].ToString());
            litMateria.Text = Server.HtmlEncode(libro["Materia"].ToString());
            litGrado.Text = Server.HtmlEncode(libro["Grado"].ToString());
            litEstado.Text = Server.HtmlEncode(libro["EstadoFisico"].ToString());
            litDueno.Text = Server.HtmlEncode(libro["Dueno"].ToString());

            // Cargar libros disponibles del usuario actual
            DataTable dtMisLibros = ConexionBD.EjecutarConsulta(
                @"SELECT Id, Titulo + ' (' + Grado + ' - ' + EstadoFisico + ')' AS Descripcion
                  FROM Libros
                  WHERE UsuarioId = @UsuarioId AND Disponible = 1
                  ORDER BY Titulo",
                new SqlParameter("@UsuarioId", miUsuarioId));

            if (dtMisLibros.Rows.Count == 0)
            {
                pnlSinLibros.Visible = true;
                pnlFormulario.Visible = false;
            }
            else
            {
                ddlMisLibros.DataSource = dtMisLibros;
                ddlMisLibros.DataTextField = "Descripcion";
                ddlMisLibros.DataValueField = "Id";
                ddlMisLibros.DataBind();
            }
        }

        protected void btnEnviarPropuesta_Click(object sender, EventArgs e)
        {
            int libroSolicitadoId;
            int libroOfrecidoId;
            if (!int.TryParse(Request.QueryString["libroId"], out libroSolicitadoId) ||
                !int.TryParse(ddlMisLibros.SelectedValue, out libroOfrecidoId))
            {
                MostrarError("Datos de intercambio inválidos.");
                return;
            }

            int miUsuarioId = (int)Session["UsuarioId"];

            // Evitar propuestas duplicadas pendientes
            int duplicada = Convert.ToInt32(ConexionBD.EjecutarEscalar(
                @"SELECT COUNT(*) FROM Intercambios
                  WHERE LibroSolicitadoId = @LibroSolicitadoId
                    AND LibroOfrecidoId = @LibroOfrecidoId
                    AND SolicitanteId = @SolicitanteId
                    AND Estado = 'Pendiente'",
                new SqlParameter("@LibroSolicitadoId", libroSolicitadoId),
                new SqlParameter("@LibroOfrecidoId", libroOfrecidoId),
                new SqlParameter("@SolicitanteId", miUsuarioId)));

            if (duplicada > 0)
            {
                pnlMensaje.Visible = true;
                litMensaje.Text = "Ya enviaste una propuesta pendiente con ese mismo libro.";
                return;
            }

            ConexionBD.EjecutarComando(
                @"INSERT INTO Intercambios (LibroSolicitadoId, LibroOfrecidoId, SolicitanteId, Estado, Fecha)
                  VALUES (@LibroSolicitadoId, @LibroOfrecidoId, @SolicitanteId, 'Pendiente', GETDATE())",
                new SqlParameter("@LibroSolicitadoId", libroSolicitadoId),
                new SqlParameter("@LibroOfrecidoId", libroOfrecidoId),
                new SqlParameter("@SolicitanteId", miUsuarioId));

            Response.Redirect("~/MisIntercambios.aspx?enviado=1");
        }

        private void MostrarError(string texto)
        {
            pnlMensaje.Visible = true;
            litMensaje.Text = Server.HtmlEncode(texto);
            pnlDetalle.Visible = false;
        }
    }
}
