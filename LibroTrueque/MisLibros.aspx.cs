using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    public partial class MisLibros : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Seguridad.ObtenerUsuarioIdORedirigir(this);

            if (!IsPostBack)
            {
                CargarMisLibros();
            }
        }

        private void CargarMisLibros()
        {
            int usuarioId = (int)Session["UsuarioId"];
            DataTable dt = ConexionBD.EjecutarConsulta(
                @"SELECT Id, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible
                  FROM Libros
                  WHERE UsuarioId = @UsuarioId
                  ORDER BY Disponible DESC, Id DESC",
                new SqlParameter("@UsuarioId", usuarioId));

            gvMisLibros.DataSource = dt;
            gvMisLibros.DataBind();
            pnlVacio.Visible = dt.Rows.Count == 0;
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int usuarioId = (int)Session["UsuarioId"];
            string titulo = txtTitulo.Text.Trim();
            string materia = txtMateria.Text.Trim();
            string grado = txtGrado.Text.Trim();
            string editorial = txtEditorial.Text.Trim();
            string estado = ddlEstado.SelectedValue;

            if (string.IsNullOrEmpty(hfLibroId.Value))
            {
                // Agregar libro nuevo
                ConexionBD.EjecutarComando(
                    @"INSERT INTO Libros (UsuarioId, Titulo, Materia, Grado, Editorial, EstadoFisico, Disponible)
                      VALUES (@UsuarioId, @Titulo, @Materia, @Grado, @Editorial, @EstadoFisico, 1)",
                    new SqlParameter("@UsuarioId", usuarioId),
                    new SqlParameter("@Titulo", titulo),
                    new SqlParameter("@Materia", materia),
                    new SqlParameter("@Grado", grado),
                    new SqlParameter("@Editorial", editorial),
                    new SqlParameter("@EstadoFisico", estado));

                MostrarMensaje("Libro agregado correctamente.", true);
            }
            else
            {
                // Actualizar libro existente (solo si pertenece al usuario y sigue disponible)
                int libroId = Convert.ToInt32(hfLibroId.Value);
                ConexionBD.EjecutarComando(
                    @"UPDATE Libros
                      SET Titulo = @Titulo,
                          Materia = @Materia,
                          Grado = @Grado,
                          Editorial = @Editorial,
                          EstadoFisico = @EstadoFisico
                      WHERE Id = @Id AND UsuarioId = @UsuarioId AND Disponible = 1",
                    new SqlParameter("@Titulo", titulo),
                    new SqlParameter("@Materia", materia),
                    new SqlParameter("@Grado", grado),
                    new SqlParameter("@Editorial", editorial),
                    new SqlParameter("@EstadoFisico", estado),
                    new SqlParameter("@Id", libroId),
                    new SqlParameter("@UsuarioId", usuarioId));

                MostrarMensaje("Libro actualizado correctamente.", true);
            }

            LimpiarFormulario();
            CargarMisLibros();
        }

        protected void gvMisLibros_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int usuarioId = (int)Session["UsuarioId"];
            int libroId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditarLibro")
            {
                DataTable dt = ConexionBD.EjecutarConsulta(
                    @"SELECT Id, Titulo, Materia, Grado, Editorial, EstadoFisico
                      FROM Libros
                      WHERE Id = @Id AND UsuarioId = @UsuarioId AND Disponible = 1",
                    new SqlParameter("@Id", libroId),
                    new SqlParameter("@UsuarioId", usuarioId));

                if (dt.Rows.Count == 1)
                {
                    DataRow fila = dt.Rows[0];
                    hfLibroId.Value = fila["Id"].ToString();
                    txtTitulo.Text = fila["Titulo"].ToString();
                    txtMateria.Text = fila["Materia"].ToString();
                    txtGrado.Text = fila["Grado"].ToString();
                    txtEditorial.Text = fila["Editorial"].ToString();
                    ddlEstado.SelectedValue = fila["EstadoFisico"].ToString();

                    litTituloFormulario.Text = "Editar libro";
                    btnGuardar.Text = "Guardar cambios";
                    btnCancelar.Visible = true;
                    pnlMensaje.Visible = false;
                }
            }
            else if (e.CommandName == "EliminarLibro")
            {
                // Comprobar si el libro participa en algún intercambio antes de borrar
                int enIntercambios = Convert.ToInt32(ConexionBD.EjecutarEscalar(
                    @"SELECT COUNT(*) FROM Intercambios
                      WHERE LibroSolicitadoId = @Id OR LibroOfrecidoId = @Id",
                    new SqlParameter("@Id", libroId)));

                if (enIntercambios > 0)
                {
                    MostrarMensaje("No se puede eliminar este libro porque ya tiene intercambios o propuestas asociadas.", false);
                    return;
                }

                ConexionBD.EjecutarComando(
                    "DELETE FROM Libros WHERE Id = @Id AND UsuarioId = @UsuarioId",
                    new SqlParameter("@Id", libroId),
                    new SqlParameter("@UsuarioId", usuarioId));

                if (hfLibroId.Value == libroId.ToString())
                {
                    LimpiarFormulario();
                }

                MostrarMensaje("Libro eliminado.", true);
                CargarMisLibros();
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            LimpiarFormulario();
            pnlMensaje.Visible = false;
        }

        private void LimpiarFormulario()
        {
            hfLibroId.Value = string.Empty;
            txtTitulo.Text = string.Empty;
            txtMateria.Text = string.Empty;
            txtGrado.Text = string.Empty;
            txtEditorial.Text = string.Empty;
            ddlEstado.SelectedValue = "Bueno";
            litTituloFormulario.Text = "Agregar un libro disponible";
            btnGuardar.Text = "Guardar libro";
            btnCancelar.Visible = false;
        }

        private void MostrarMensaje(string texto, bool exito)
        {
            pnlMensaje.Visible = true;
            pnlMensaje.CssClass = exito ? "alerta alerta-exito" : "alerta alerta-error";
            litMensaje.Text = Server.HtmlEncode(texto);
        }
    }
}
