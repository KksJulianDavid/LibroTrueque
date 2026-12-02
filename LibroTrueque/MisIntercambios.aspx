<%@ Page Title="Mis intercambios" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MisIntercambios.aspx.cs" Inherits="LibroTrueque.MisIntercambios" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alerta">
        <asp:Literal ID="litMensaje" runat="server" />
    </asp:Panel>

    <div class="tarjeta">
        <h2>Propuestas que recibí</h2>
        <p>Otros padres quieren uno de tus libros y te ofrecen uno de los suyos a cambio.</p>

        <asp:Panel ID="pnlSinRecibidas" runat="server" Visible="false" CssClass="alerta alerta-info">
            No has recibido propuestas de intercambio todavía.
        </asp:Panel>

        <div class="tabla-wrap">
            <asp:GridView ID="gvRecibidos" runat="server" AutoGenerateColumns="False" CssClass="tabla"
                GridLines="None" OnRowCommand="gvRecibidos_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                    <asp:BoundField DataField="NombreSolicitante" HeaderText="Padre solicitante" />
                    <asp:BoundField DataField="LibroSolicitado" HeaderText="Tu libro" />
                    <asp:BoundField DataField="LibroOfrecido" HeaderText="Libro que te ofrece" />
                    <asp:TemplateField HeaderText="Estado">
                        <ItemTemplate>
                            <span class='<%# ObtenerClaseEstado(Eval("Estado").ToString()) %>'>
                                <%# Server.HtmlEncode(Eval("Estado").ToString()) %>
                            </span>
                            <asp:Literal ID="litIntercambiadoRec" runat="server"
                                Visible='<%# Eval("Estado").ToString() == "Aceptado" %>'
                                Text=' <span class="badge badge-intercambiado">Intercambiado</span>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Acción / Contacto">
                        <ItemTemplate>
                            <asp:PlaceHolder ID="phBotones" runat="server" Visible='<%# Eval("Estado").ToString() == "Pendiente" %>'>
                                <div class="acciones-celda">
                                    <asp:LinkButton ID="btnAceptar" runat="server" CommandName="AceptarPropuesta"
                                        CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-exito btn-chico"
                                        OnClientClick="return confirm('¿Aceptar este intercambio? Ambos libros pasarán a intercambiado.');">
                                        Aceptar
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnRechazar" runat="server" CommandName="RechazarPropuesta"
                                        CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-peligro btn-chico"
                                        OnClientClick="return confirm('¿Rechazar esta propuesta?');">
                                        Rechazar
                                    </asp:LinkButton>
                                </div>
                            </asp:PlaceHolder>

                            <asp:PlaceHolder ID="phTelefonoRecibido" runat="server" Visible='<%# Eval("Estado").ToString() == "Aceptado" %>'>
                                <span class="telefono-box">📞 <%# Server.HtmlEncode(Eval("TelefonoSolicitante").ToString()) %></span>
                            </asp:PlaceHolder>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <div class="tarjeta">
        <h2>Propuestas que envié</h2>
        <p>Solicitudes de intercambio que enviaste a otros padres.</p>

        <asp:Panel ID="pnlSinEnviadas" runat="server" Visible="false" CssClass="alerta alerta-info">
            Aún no has enviado propuestas. Explora el <a href="<%= ResolveUrl("~/Catalogo.aspx") %>">catálogo</a> para empezar.
        </asp:Panel>

        <div class="tabla-wrap">
            <asp:GridView ID="gvEnviados" runat="server" AutoGenerateColumns="False" CssClass="tabla" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="Fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                    <asp:BoundField DataField="NombreDueno" HeaderText="Dueño del libro" />
                    <asp:BoundField DataField="LibroSolicitado" HeaderText="Libro que pediste" />
                    <asp:BoundField DataField="LibroOfrecido" HeaderText="Libro que ofreciste" />
                    <asp:TemplateField HeaderText="Estado">
                        <ItemTemplate>
                            <span class='<%# ObtenerClaseEstado(Eval("Estado").ToString()) %>'>
                                <%# Server.HtmlEncode(Eval("Estado").ToString()) %>
                            </span>
                            <asp:Literal ID="litIntercambiadoEnv" runat="server"
                                Visible='<%# Eval("Estado").ToString() == "Aceptado" %>'
                                Text=' <span class="badge badge-intercambiado">Intercambiado</span>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Contacto">
                        <ItemTemplate>
                            <asp:PlaceHolder ID="phTelefonoEnviado" runat="server" Visible='<%# Eval("Estado").ToString() == "Aceptado" %>'>
                                <span class="telefono-box">📞 <%# Server.HtmlEncode(Eval("TelefonoDueno").ToString()) %></span>
                            </asp:PlaceHolder>
                            <asp:Literal ID="litEspera" runat="server" Visible='<%# Eval("Estado").ToString() == "Pendiente" %>'
                                Text="En espera de respuesta" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
