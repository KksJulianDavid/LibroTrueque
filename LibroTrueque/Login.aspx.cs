using System;
using System.Data;
using System.Data.SqlClient;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioId"] != null)
            {
                Response.Redirect("~/MisLibros.aspx");
            }
        }

        protected void btnEntrar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string correo = txtCorreo.Text.Trim().ToLower();
            string contrasenaHash = Seguridad.EncriptarSHA256(txtContrasena.Text);

            DataTable dt = ConexionBD.EjecutarConsulta(
                @"SELECT Id, Nombre, Correo, Telefono
                  FROM Usuarios
                  WHERE Correo = @Correo AND Contrasena = @Contrasena",
                new SqlParameter("@Correo", correo),
                new SqlParameter("@Contrasena", contrasenaHash));

            if (dt.Rows.Count == 1)
            {
                DataRow fila = dt.Rows[0];
                Session["UsuarioId"] = Convert.ToInt32(fila["Id"]);
                Session["UsuarioNombre"] = fila["Nombre"].ToString();
                Session["UsuarioCorreo"] = fila["Correo"].ToString();
                Session["UsuarioTelefono"] = fila["Telefono"].ToString();

                Response.Redirect("~/MisLibros.aspx");
            }
            else
            {
                pnlError.Visible = true;
                litError.Text = "Correo o contraseña incorrectos.";
            }
        }
    }
}
