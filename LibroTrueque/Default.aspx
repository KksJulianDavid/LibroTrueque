<%@ Page Title="Inicio" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="LibroTrueque.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="hero">
        <h1>Intercambia los libros escolares con otros padres</h1>
        <p>
            ¿Tienes libros del año pasado guardados en casa y necesitas los del nuevo grado?
            Sube tus libros disponibles, indica los que buscas y propón un intercambio directo sin gastar de más.
        </p>
        <div class="acciones-hero">
            <a href="<%= ResolveUrl("~/Catalogo.aspx") %>" class="btn btn-blanco">Explorar catálogo</a>
            <asp:PlaceHolder ID="phBotonesInvitado" runat="server">
                <a href="<%= ResolveUrl("~/Registro.aspx") %>" class="btn btn-exito">Crear cuenta gratis</a>
                <a href="<%= ResolveUrl("~/Login.aspx") %>" class="btn btn-secundario">Iniciar sesión</a>
            </asp:PlaceHolder>
            <asp:PlaceHolder ID="phBotonesLogueado" runat="server" Visible="false">
                <a href="<%= ResolveUrl("~/MisLibros.aspx") %>" class="btn btn-exito">Subir un libro</a>
                <a href="<%= ResolveUrl("~/MisIntercambios.aspx") %>" class="btn btn-secundario">Ver mis intercambios</a>
            </asp:PlaceHolder>
        </div>
    </section>

    <section class="grid-3">
        <div class="tarjeta">
            <h3>1. Sube tus libros</h3>
            <p>Registra los libros escolares que ya no usas indicando su materia, grado, editorial y estado físico.</p>
        </div>
        <div class="tarjeta">
            <h3>2. Busca lo que necesitas</h3>
            <p>Anota los libros que buscas para este año y explora el catálogo de otros padres filtrando por título o grado.</p>
        </div>
        <div class="tarjeta">
            <h3>3. Propón el trueque</h3>
            <p>Elige uno de tus libros para ofrecer a cambio. Cuando el otro padre acepte, ambos verán su teléfono para coordinar.</p>
        </div>
    </section>
</asp:Content>
