<%@ Page Title="Proponer intercambio" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProponerIntercambio.aspx.cs" Inherits="LibroTrueque.ProponerIntercambio" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="tarjeta" style="max-width: 680px; margin: 0 auto;">
        <h2>Proponer intercambio</h2>

        <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alerta alerta-error">
            <asp:Literal ID="litMensaje" runat="server" />
        </asp:Panel>

        <asp:Panel ID="pnlDetalle" runat="server">
            <div class="alerta alerta-info">
                <strong>Libro que solicitas:</strong> <asp:Literal ID="litLibroSolicitado" runat="server" /><br />
                <span>Materia: <asp:Literal ID="litMateria" runat="server" /> &middot; Grado: <asp:Literal ID="litGrado" runat="server" /> &middot; Estado: <asp:Literal ID="litEstado" runat="server" /></span><br />
                <span>Publicado por: <strong><asp:Literal ID="litDueno" runat="server" /></strong></span>
            </div>

            <asp:Panel ID="pnlSinLibros" runat="server" Visible="false" CssClass="alerta alerta-error">
                No tienes libros disponibles para ofrecer a cambio.
                <a href="<%= ResolveUrl("~/MisLibros.aspx") %>">Sube un libro primero aquí</a>.
            </asp:Panel>

            <asp:Panel ID="pnlFormulario" runat="server">
                <div class="form-grupo">
                    <label for="<%= ddlMisLibros.ClientID %>">Elige cuál de tus libros ofreces a cambio</label>
                    <asp:DropDownList ID="ddlMisLibros" runat="server" CssClass="control" />
                </div>

                <asp:Button ID="btnEnviarPropuesta" runat="server" Text="Enviar propuesta de intercambio"
                    CssClass="btn btn-exito" OnClick="btnEnviarPropuesta_Click" />
                <a href="<%= ResolveUrl("~/Catalogo.aspx") %>" class="btn btn-secundario">Volver al catálogo</a>
            </asp:Panel>
        </asp:Panel>
    </div>
</asp:Content>
