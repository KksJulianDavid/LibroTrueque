using System.Security.Cryptography;
using System.Text;
using System.Web.UI;

namespace LibroTrueque.Datos
{
    /// <summary>
    /// Métodos sencillos de ayuda para contraseñas y control de sesión.
    /// </summary>
    public static class Seguridad
    {
        /// <summary>
        /// Convierte una contraseña en texto a su hash SHA-256 en minúsculas.
        /// </summary>
        public static string EncriptarSHA256(string texto)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(texto ?? string.Empty));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in bytes)
                {
                    sb.Append(b.ToString("x2"));
                }
                return sb.ToString();
            }
        }

        /// <summary>
        /// Verifica si hay un padre con sesión iniciada; si no, lo redirige a Login.aspx.
        /// </summary>
        public static int ObtenerUsuarioIdORedirigir(Page pagina)
        {
            if (pagina.Session["UsuarioId"] == null)
            {
                pagina.Response.Redirect("~/Login.aspx", true);
                return 0;
            }
            return (int)pagina.Session["UsuarioId"];
        }
    }
}
