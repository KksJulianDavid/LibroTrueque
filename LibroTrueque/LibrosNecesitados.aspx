<%@ Page Title="Libros que necesito" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="LibrosNecesitados.aspx.cs" Inherits="LibroTrueque.LibrosNecesitados" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alerta">
        <asp:Literal ID="litMensaje" runat="server" />
    </asp:Panel>

    <div class="tarjeta">
        <h2>Agregar libro que necesito</h2>
        <p>Anota los libros escolares que estás buscando para este año.</p>

        <div class="form-fila">
            <div class="form-grupo">
                <label for="<%= txtTitulo.ClientID %>">Título del libro</label>
                <asp:TextBox ID="txtTitulo" runat="server" CssClass="control" MaxLength="150" placeholder="Ej. Matemática 6to Primaria" />
                <asp:RequiredFieldValidator ID="rfvTitulo" runat="server" ControlToValidate="txtTitulo"
                    ValidationGroup="Necesitado" ErrorMessage="El título es obligatorio." CssClass="error-val" Display="Dynamic" />
            </div>

            <div class="form-grupo">
                <label for="<%= txtMateria.ClientID %>">Materia</label>
                <asp:TextBox ID="txtMateria" runat="server" CssClass="control" MaxLength="100" placeholder="Ej. Matemáticas" />
                <asp:RequiredFieldValidator ID="rfvMateria" runat="server" ControlToValidate="txtMateria"
                    ValidationGroup="Necesitado" ErrorMessage="La materia es obligatoria." CssClass="error-val" Display="Dynamic" />
            </div>
        </div>

        <div class="form-grupo" style="max-width: 320px;">
            <label for="<%= txtGrado.ClientID %>">Grado</label>
            <asp:TextBox ID="txtGrado" runat="server" CssClass="control" MaxLength="60" placeholder="Ej. 6to Primaria" />
            <asp:RequiredFieldValidator ID="rfvGrado" runat="server" ControlToValidate="txtGrado"
                ValidationGroup="Necesitado" ErrorMessage="El grado es obligatorio." CssClass="error-val" Display="Dynamic" />
        </div>

        <asp:Button ID="btnAgregar" runat="server" Text="Agregar a mi lista" CssClass="btn btn-primario"
            ValidationGroup="Necesitado" OnClick="btnAgregar_Click" />
    </div>

    <div class="tarjeta">
        <h2>Mi lista de libros que necesito</h2>

        <asp:Panel ID="pnlVacio" runat="server" Visible="false" CssClass="alerta alerta-info">
            Aún no has agregado libros a tu lista de búsqueda.
        </asp:Panel>

        <div class="tabla-wrap">
            <asp:GridView ID="gvNecesitados" runat="server" AutoGenerateColumns="False" CssClass="tabla"
                GridLines="None" OnRowCommand="gvNecesitados_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Titulo" HeaderText="Título" />
                    <asp:BoundField DataField="Materia" HeaderText="Materia" />
                    <asp:BoundField DataField="Grado" HeaderText="Grado" />
                    <asp:TemplateField HeaderText="Acciones">
                        <ItemTemplate>
                            <div class="acciones-celda">
                                <a class="btn btn-secundario btn-chico"
                                   href='<%# ResolveUrl("~/Catalogo.aspx?titulo=" + Server.UrlEncode(Eval("Titulo").ToString())) %>'>
                                    Buscar en catálogo
                                </a>
                                <asp:LinkButton ID="btnEliminar" runat="server" CommandName="EliminarNecesitado"
                                    CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                                    CssClass="btn btn-peligro btn-chico"
                                    OnClientClick="return confirm('¿Eliminar este libro de tu lista?');">Eliminar</asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
