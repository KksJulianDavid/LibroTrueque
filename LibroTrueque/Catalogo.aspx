<%@ Page Title="Catálogo de libros" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Catalogo.aspx.cs" Inherits="LibroTrueque.Catalogo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="tarjeta">
        <h2>Catálogo de libros disponibles</h2>
        <p>Busca libros publicados por otros padres por título o por grado.</p>

        <div class="barra-busqueda">
            <div class="form-grupo">
                <label for="<%= txtBuscarTitulo.ClientID %>">Buscar por título</label>
                <asp:TextBox ID="txtBuscarTitulo" runat="server" CssClass="control" placeholder="Ej. Matemática, Lengua..." />
            </div>

            <div class="form-grupo">
                <label for="<%= txtBuscarGrado.ClientID %>">Filtrar por grado</label>
                <asp:TextBox ID="txtBuscarGrado" runat="server" CssClass="control" placeholder="Ej. 5to Primaria, 1ro Sec..." />
            </div>

            <div>
                <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btn btn-primario" OnClick="btnBuscar_Click" />
                <asp:Button ID="btnLimpiar" runat="server" Text="Ver todos" CssClass="btn btn-secundario" OnClick="btnLimpiar_Click" />
            </div>
        </div>
    </div>

    <asp:Panel ID="pnlVacio" runat="server" Visible="false" CssClass="alerta alerta-info">
        No se encontraron libros disponibles con esos criterios de búsqueda.
    </asp:Panel>

    <div class="catalogo-grid">
        <asp:Repeater ID="rptCatalogo" runat="server">
            <ItemTemplate>
                <div class="libro-card">
                    <div>
                        <div style="display:flex; justify-content:space-between; align-items:flex-start; gap:8px;">
                            <h3><%# Server.HtmlEncode(Eval("Titulo").ToString()) %></h3>
                            <span class='<%# ObtenerClaseEstado(Eval("EstadoFisico").ToString()) %>'>
                                <%# Server.HtmlEncode(Eval("EstadoFisico").ToString()) %>
                            </span>
                        </div>
                        <p class="libro-meta"><strong>Materia:</strong> <%# Server.HtmlEncode(Eval("Materia").ToString()) %></p>
                        <p class="libro-meta"><strong>Grado:</strong> <%# Server.HtmlEncode(Eval("Grado").ToString()) %></p>
                        <p class="libro-meta"><strong>Editorial:</strong> <%# Server.HtmlEncode(Eval("Editorial").ToString()) %></p>
                        <p class="libro-meta"><strong>Publicado por:</strong> <%# Server.HtmlEncode(Eval("NombrePadre").ToString()) %></p>
                    </div>

                    <a class="btn btn-primario"
                       href='<%# ResolveUrl("~/ProponerIntercambio.aspx?libroId=" + Eval("Id")) %>'>
                        Proponer intercambio
                    </a>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
