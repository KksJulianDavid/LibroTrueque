using System;
using System.Data.SqlClient;
using LibroTrueque.Datos;

namespace LibroTrueque
{
    public partial class Registro : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioId"] != null)
            {
                Response.Redirect("~/MisLibros.aspx");
            }
        }

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string nombre = txtNombre.Text.Trim();
            string correo = txtCorreo.Text.Trim().ToLower();
            string telefono = txtTelefono.Text.Trim();
            string contrasenaHash = Seguridad.EncriptarSHA256(txtContrasena.Text);

            // Verificar si el correo ya está registrado
            int existe = Convert.ToInt32(ConexionBD.EjecutarEscalar(
                "SELECT COUNT(*) FROM Usuarios WHERE Correo = @Correo",
                new SqlParameter("@Correo", correo)));

            if (existe > 0)
            {
                pnlMensaje.Visible = true;
                litMensaje.Text = "Ya existe una cuenta registrada con ese correo electrónico.";
                return;
            }

            // Insertar nuevo padre y obtener su Id generado
            object nuevoId = ConexionBD.EjecutarEscalar(
                @"INSERT INTO Usuarios (Nombre, Correo, Telefono, Contrasena)
                  VALUES (@Nombre, @Correo, @Telefono, @Contrasena);
                  SELECT SCOPE_IDENTITY();",
                new SqlParameter("@Nombre", nombre),
                new SqlParameter("@Correo", correo),
                new SqlParameter("@Telefono", telefono),
                new SqlParameter("@Contrasena", contrasenaHash));

            Session["UsuarioId"] = Convert.ToInt32(nuevoId);
            Session["UsuarioNombre"] = nombre;
            Session["UsuarioCorreo"] = correo;
            Session["UsuarioTelefono"] = telefono;

            Response.Redirect("~/MisLibros.aspx");
        }
    }
}
