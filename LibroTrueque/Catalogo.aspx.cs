using System;
using System.Data;
using System.Data.SqlClient;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    public partial class Catalogo : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!string.IsNullOrEmpty(Request.QueryString["titulo"]))
                {
                    txtBuscarTitulo.Text = Request.QueryString["titulo"];
                }
                CargarCatalogo();
            }
        }

        private void CargarCatalogo()
        {
            int miUsuarioId = Session["UsuarioId"] != null ? (int)Session["UsuarioId"] : 0;
            string titulo = txtBuscarTitulo.Text.Trim();
            string grado = txtBuscarGrado.Text.Trim();

            DataTable dt = ConexionBD.EjecutarConsulta(
                @"SELECT l.Id, l.Titulo, l.Materia, l.Grado, l.Editorial, l.EstadoFisico, u.Nombre AS NombrePadre
                  FROM Libros l
                  INNER JOIN Usuarios u ON l.UsuarioId = u.Id
                  WHERE l.Disponible = 1
                    AND l.UsuarioId <> @MiUsuarioId
                    AND (@Titulo = '' OR l.Titulo LIKE '%' + @Titulo + '%')
                    AND (@Grado = '' OR l.Grado LIKE '%' + @Grado + '%')
                  ORDER BY l.Id DESC",
                new SqlParameter("@MiUsuarioId", miUsuarioId),
                new SqlParameter("@Titulo", titulo),
                new SqlParameter("@Grado", grado));

            rptCatalogo.DataSource = dt;
            rptCatalogo.DataBind();
            pnlVacio.Visible = dt.Rows.Count == 0;
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            CargarCatalogo();
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            txtBuscarTitulo.Text = string.Empty;
            txtBuscarGrado.Text = string.Empty;
            CargarCatalogo();
        }

        protected string ObtenerClaseEstado(string estado)
        {
            switch (estado)
            {
                case "Nuevo":
                    return "badge badge-nuevo";
                case "Bueno":
                    return "badge badge-bueno";
                default:
                    return "badge badge-usado";
            }
        }
    }
}
