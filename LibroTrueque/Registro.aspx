<%@ Page Title="Registro" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="LibroTrueque.Registro" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="tarjeta" style="max-width: 560px; margin: 0 auto;">
        <h2>Registro de Padre / Tutor</h2>
        <p>Crea tu cuenta para publicar libros disponibles y proponer intercambios.</p>

        <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alerta alerta-error">
            <asp:Literal ID="litMensaje" runat="server" />
        </asp:Panel>

        <div class="form-grupo">
            <label for="<%= txtNombre.ClientID %>">Nombre completo</label>
            <asp:TextBox ID="txtNombre" runat="server" CssClass="control" MaxLength="100" placeholder="Ej. Juan Rodríguez" />
            <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre"
                ErrorMessage="El nombre es obligatorio." CssClass="error-val" Display="Dynamic" />
        </div>

        <div class="form-grupo">
            <label for="<%= txtCorreo.ClientID %>">Correo electrónico</label>
            <asp:TextBox ID="txtCorreo" runat="server" CssClass="control" TextMode="Email" MaxLength="120" placeholder="correo@ejemplo.com" />
            <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo"
                ErrorMessage="El correo es obligatorio." CssClass="error-val" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="txtCorreo"
                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                ErrorMessage="Ingresa un correo electrónico válido." CssClass="error-val" Display="Dynamic" />
        </div>

        <div class="form-grupo">
            <label for="<%= txtTelefono.ClientID %>">Teléfono (solo se muestra al aceptar un intercambio)</label>
            <asp:TextBox ID="txtTelefono" runat="server" CssClass="control" MaxLength="25" placeholder="Ej. 809-555-1234" />
            <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono"
                ErrorMessage="El teléfono es obligatorio." CssClass="error-val" Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revTelefono" runat="server" ControlToValidate="txtTelefono"
                ValidationExpression="^[0-9+\-\s()]{7,20}$"
                ErrorMessage="Ingresa un número de teléfono válido." CssClass="error-val" Display="Dynamic" />
        </div>

        <div class="form-fila">
            <div class="form-grupo">
                <label for="<%= txtContrasena.ClientID %>">Contraseña</label>
                <asp:TextBox ID="txtContrasena" runat="server" CssClass="control" TextMode="Password" MaxLength="50" />
                <asp:RequiredFieldValidator ID="rfvContrasena" runat="server" ControlToValidate="txtContrasena"
                    ErrorMessage="La contraseña es obligatoria." CssClass="error-val" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revContrasena" runat="server" ControlToValidate="txtContrasena"
                    ValidationExpression="^.{6,50}$"
                    ErrorMessage="Mínimo 6 caracteres." CssClass="error-val" Display="Dynamic" />
            </div>

            <div class="form-grupo">
                <label for="<%= txtConfirmar.ClientID %>">Confirmar contraseña</label>
                <asp:TextBox ID="txtConfirmar" runat="server" CssClass="control" TextMode="Password" MaxLength="50" />
                <asp:RequiredFieldValidator ID="rfvConfirmar" runat="server" ControlToValidate="txtConfirmar"
                    ErrorMessage="Confirma tu contraseña." CssClass="error-val" Display="Dynamic" />
                <asp:CompareValidator ID="cvContrasena" runat="server" ControlToValidate="txtConfirmar"
                    ControlToCompare="txtContrasena" Operator="Equal"
                    ErrorMessage="Las contraseñas no coinciden." CssClass="error-val" Display="Dynamic" />
            </div>
        </div>

        <asp:Button ID="btnRegistrar" runat="server" Text="Crear cuenta" CssClass="btn btn-primario" OnClick="btnRegistrar_Click" />
        <a href="<%= ResolveUrl("~/Login.aspx") %>" class="btn btn-secundario">Ya tengo cuenta</a>
    </div>
</asp:Content>
