<%@ Page Title="Mis libros disponibles" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MisLibros.aspx.cs" Inherits="LibroTrueque.MisLibros" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alerta">
        <asp:Literal ID="litMensaje" runat="server" />
    </asp:Panel>

    <div class="tarjeta">
        <h2><asp:Literal ID="litTituloFormulario" runat="server" Text="Agregar un libro disponible" /></h2>
        <asp:HiddenField ID="hfLibroId" runat="server" />

        <div class="form-fila">
            <div class="form-grupo">
                <label for="<%= txtTitulo.ClientID %>">Título del libro</label>
                <asp:TextBox ID="txtTitulo" runat="server" CssClass="control" MaxLength="150" placeholder="Ej. Matemática Activa 5to" />
                <asp:RequiredFieldValidator ID="rfvTitulo" runat="server" ControlToValidate="txtTitulo"
                    ValidationGroup="Libro" ErrorMessage="El título es obligatorio." CssClass="error-val" Display="Dynamic" />
            </div>

            <div class="form-grupo">
                <label for="<%= txtMateria.ClientID %>">Materia</label>
                <asp:TextBox ID="txtMateria" runat="server" CssClass="control" MaxLength="100" placeholder="Ej. Matemáticas" />
                <asp:RequiredFieldValidator ID="rfvMateria" runat="server" ControlToValidate="txtMateria"
                    ValidationGroup="Libro" ErrorMessage="La materia es obligatoria." CssClass="error-val" Display="Dynamic" />
            </div>
        </div>

        <div class="form-fila">
            <div class="form-grupo">
                <label for="<%= txtGrado.ClientID %>">Grado</label>
                <asp:TextBox ID="txtGrado" runat="server" CssClass="control" MaxLength="60" placeholder="Ej. 5to Primaria" />
                <asp:RequiredFieldValidator ID="rfvGrado" runat="server" ControlToValidate="txtGrado"
                    ValidationGroup="Libro" ErrorMessage="El grado es obligatorio." CssClass="error-val" Display="Dynamic" />
            </div>

            <div class="form-grupo">
                <label for="<%= txtEditorial.ClientID %>">Editorial</label>
                <asp:TextBox ID="txtEditorial" runat="server" CssClass="control" MaxLength="100" placeholder="Ej. Santillana" />
                <asp:RequiredFieldValidator ID="rfvEditorial" runat="server" ControlToValidate="txtEditorial"
                    ValidationGroup="Libro" ErrorMessage="La editorial es obligatoria." CssClass="error-val" Display="Dynamic" />
            </div>
        </div>

        <div class="form-grupo" style="max-width: 280px;">
            <label for="<%= ddlEstado.ClientID %>">Estado físico</label>
            <asp:DropDownList ID="ddlEstado" runat="server" CssClass="control">
                <asp:ListItem Text="Nuevo" Value="Nuevo" />
                <asp:ListItem Text="Bueno" Value="Bueno" Selected="True" />
                <asp:ListItem Text="Usado" Value="Usado" />
            </asp:DropDownList>
        </div>

        <asp:Button ID="btnGuardar" runat="server" Text="Guardar libro" CssClass="btn btn-primario"
            ValidationGroup="Libro" OnClick="btnGuardar_Click" />
        <asp:Button ID="btnCancelar" runat="server" Text="Cancelar edición" CssClass="btn btn-secundario"
            Visible="false" CausesValidation="false" OnClick="btnCancelar_Click" />
    </div>

    <div class="tarjeta">
        <h2>Mis libros publicados</h2>

        <asp:Panel ID="pnlVacio" runat="server" Visible="false" CssClass="alerta alerta-info">
            Todavía no has subido ningún libro. Usa el formulario de arriba para agregar el primero.
        </asp:Panel>

        <div class="tabla-wrap">
            <asp:GridView ID="gvMisLibros" runat="server" AutoGenerateColumns="False" CssClass="tabla"
                GridLines="None" OnRowCommand="gvMisLibros_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Titulo" HeaderText="Título" />
                    <asp:BoundField DataField="Materia" HeaderText="Materia" />
                    <asp:BoundField DataField="Grado" HeaderText="Grado" />
                    <asp:BoundField DataField="Editorial" HeaderText="Editorial" />
                    <asp:BoundField DataField="EstadoFisico" HeaderText="Estado físico" />
                    <asp:TemplateField HeaderText="Disponibilidad">
                        <ItemTemplate>
                            <span class='<%# Convert.ToBoolean(Eval("Disponible")) ? "badge badge-disponible" : "badge badge-intercambiado" %>'>
                                <%# Convert.ToBoolean(Eval("Disponible")) ? "Disponible" : "Intercambiado" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Acciones">
                        <ItemTemplate>
                            <div class="acciones-celda">
                                <asp:LinkButton ID="btnEditar" runat="server" CommandName="EditarLibro"
                                    CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                                    CssClass="btn btn-secundario btn-chico"
                                    Visible='<%# Convert.ToBoolean(Eval("Disponible")) %>'>Editar</asp:LinkButton>

                                <asp:LinkButton ID="btnEliminar" runat="server" CommandName="EliminarLibro"
                                    CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                                    CssClass="btn btn-peligro btn-chico"
                                    OnClientClick="return confirm('¿Seguro que deseas eliminar este libro?');">Eliminar</asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
