using System;

namespace LibroTrueque
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            bool logueado = Session["UsuarioId"] != null;
            phBotonesInvitado.Visible = !logueado;
            phBotonesLogueado.Visible = logueado;
        }
    }
}
