<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PanelAdmin.aspx.cs" Inherits="PinPal.PanelAdmin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Administración | PinPal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&family=Baloo+2:wght@500;700;800&display=swap" rel="stylesheet" />
    <style>
        body { background-color: #F1F5F9; font-family: 'Inter', sans-serif; }
        .navbar-admin { background-color: #0f172a; }
        .card-admin { border: none; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); background: white; }
        .btn-generate { background: #0277BD; color: white; font-weight: bold; width: 100%; padding: 15px; border-radius: 10px; }
        h1, h2, h3, h4 { font-family: 'Baloo 2', cursive; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-dark navbar-admin px-4 mb-4">
            <a class="navbar-brand fw-bold" href="Default.aspx">🛡️ PinPal ADMIN</a>
            <div class="ms-auto">
                <span class="text-white me-3">Admin: <asp:Label ID="lblAdmin" runat="server"></asp:Label></span>
                <asp:Button ID="btnSalir" runat="server" Text="Salir" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnSalir_Click" />
            </div>
        </nav>

        <div class="container">
            <div class="row">
                <div class="col-md-4">
                    <div class="card-admin p-4 mb-4">
                        <h4 class="text-primary mb-3">🏭 Fábrica de Códigos</h4>
                        <p class="text-muted small">Generar código para nuevas tarjetas físicas.</p>
                        
                        <asp:Button ID="btnGenerar" runat="server" Text="GENERAR NUEVO CÓDIGO" CssClass="btn-generate btn mb-3" OnClick="btnGenerar_Click" />
                        
                        <div class="text-center p-3 bg-light rounded">
                            <small class="text-uppercase text-muted fw-bold">Último Generado:</small>
                            <div class="display-6 fw-bold text-dark mt-2"><asp:Label ID="lblNuevoCodigo" runat="server" Text="---"></asp:Label></div>
                            <asp:Label ID="lblMensaje" runat="server" CssClass="text-success fw-bold small"></asp:Label>
                        </div>
                    </div>

                    <div class="card-admin p-4">
                        <h5>📦 Stock Libre</h5>
                        <asp:GridView ID="gridStock" runat="server" CssClass="table table-sm mt-3" AutoGenerateColumns="true"></asp:GridView>
                    </div>
                </div>

                <div class="col-md-8">
                    <div class="card-admin p-4">
                        <h4 class="mb-4 text-dark">🌍 Monitor de Alertas en Tiempo Real</h4>
                        <div class="table-responsive">
                            <asp:GridView ID="gridAlertas" runat="server" CssClass="table table-hover" AutoGenerateColumns="false" EmptyDataText="Sin actividad reciente.">
                                <Columns>
                                    <asp:BoundField DataField="FechaHora" HeaderText="Hora" />
                                    <asp:BoundField DataField="SamaritanoNombre" HeaderText="Quién reportó" />
                                    <asp:TemplateField HeaderText="Ubicación GPS">
                                        <ItemTemplate>
                                            <a href='http://googleusercontent.com/maps.google.com/?q=<%# Eval("Latitud") %>,<%# Eval("Longitud") %>' target="_blank" class="btn btn-sm btn-outline-primary rounded-pill">
                                                📍 Ver Mapa
                                            </a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>