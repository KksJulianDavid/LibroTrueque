using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    public partial class LibrosNecesitados : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Seguridad.ObtenerUsuarioIdORedirigir(this);

            if (!IsPostBack)
            {
                CargarLista();
            }
        }

        private void CargarLista()
        {
            int usuarioId = (int)Session["UsuarioId"];
            DataTable dt = ConexionBD.EjecutarConsulta(
                @"SELECT Id, Titulo, Materia, Grado
                  FROM LibrosNecesitados
                  WHERE UsuarioId = @UsuarioId
                  ORDER BY Id DESC",
                new SqlParameter("@UsuarioId", usuarioId));

            gvNecesitados.DataSource = dt;
            gvNecesitados.DataBind();
            pnlVacio.Visible = dt.Rows.Count == 0;
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int usuarioId = (int)Session["UsuarioId"];
            ConexionBD.EjecutarComando(
                @"INSERT INTO LibrosNecesitados (UsuarioId, Titulo, Materia, Grado)
                  VALUES (@UsuarioId, @Titulo, @Materia, @Grado)",
                new SqlParameter("@UsuarioId", usuarioId),
                new SqlParameter("@Titulo", txtTitulo.Text.Trim()),
                new SqlParameter("@Materia", txtMateria.Text.Trim()),
                new SqlParameter("@Grado", txtGrado.Text.Trim()));

            txtTitulo.Text = string.Empty;
            txtMateria.Text = string.Empty;
            txtGrado.Text = string.Empty;

            pnlMensaje.Visible = true;
            pnlMensaje.CssClass = "alerta alerta-exito";
            litMensaje.Text = "Libro agregado a tu lista de búsqueda.";

            CargarLista();
        }

        protected void gvNecesitados_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EliminarNecesitado")
            {
                int usuarioId = (int)Session["UsuarioId"];
                int id = Convert.ToInt32(e.CommandArgument);

                ConexionBD.EjecutarComando(
                    "DELETE FROM LibrosNecesitados WHERE Id = @Id AND UsuarioId = @UsuarioId",
                    new SqlParameter("@Id", id),
                    new SqlParameter("@UsuarioId", usuarioId));

                pnlMensaje.Visible = true;
                pnlMensaje.CssClass = "alerta alerta-exito";
                litMensaje.Text = "Libro eliminado de tu lista.";

                CargarLista();
            }
        }
    }
}
