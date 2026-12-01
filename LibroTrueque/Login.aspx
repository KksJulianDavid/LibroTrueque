<%@ Page Title="Iniciar sesión" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LibroTrueque.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="tarjeta" style="max-width: 440px; margin: 0 auto;">
        <h2>Iniciar sesión</h2>
        <p>Entra con tu correo y contraseña para administrar tus libros e intercambios.</p>

        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alerta alerta-error">
            <asp:Literal ID="litError" runat="server" />
        </asp:Panel>

        <div class="form-grupo">
            <label for="<%= txtCorreo.ClientID %>">Correo electrónico</label>
            <asp:TextBox ID="txtCorreo" runat="server" CssClass="control" TextMode="Email" placeholder="correo@ejemplo.com" />
            <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo"
                ErrorMessage="Ingresa tu correo." CssClass="error-val" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="txtCorreo"
                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                ErrorMessage="Correo inválido." CssClass="error-val" Display="Dynamic" />
        </div>

        <div class="form-grupo">
            <label for="<%= txtContrasena.ClientID %>">Contraseña</label>
            <asp:TextBox ID="txtContrasena" runat="server" CssClass="control" TextMode="Password" />
            <asp:RequiredFieldValidator ID="rfvContrasena" runat="server" ControlToValidate="txtContrasena"
                ErrorMessage="Ingresa tu contraseña." CssClass="error-val" Display="Dynamic" />
        </div>

        <asp:Button ID="btnEntrar" runat="server" Text="Entrar" CssClass="btn btn-primario" OnClick="btnEntrar_Click" />
        <a href="<%= ResolveUrl("~/Registro.aspx") %>" class="btn btn-secundario">Registrarme</a>

        <div class="alerta alerta-info" style="margin-top: 16px; margin-bottom: 0; font-size: 0.88rem;">
            <strong>Usuarios de prueba:</strong> maria@correo.com, carlos@correo.com o ana@correo.com (clave: <code>123456</code>).
        </div>
    </div>
</asp:Content>
