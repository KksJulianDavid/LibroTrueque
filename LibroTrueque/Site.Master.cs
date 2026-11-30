using System;

namespace LibroTrueque
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            bool estaLogueado = Session["UsuarioId"] != null;
            phMenuLogueado.Visible = estaLogueado;
            phMenuInvitado.Visible = !estaLogueado;

            if (estaLogueado && Session["UsuarioNombre"] != null)
            {
                litNombreUsuario.Text = Server.HtmlEncode(Session["UsuarioNombre"].ToString());
            }
        }
    }
}
