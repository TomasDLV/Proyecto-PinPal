<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MisPulseras.aspx.cs" Inherits="PinPal.MisPulseras" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Mis Pulseras | PinPal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&family=Baloo+2:wght@500;700&family=Fredoka:wght@600;700&display=swap" rel="stylesheet" />
    
    <style>
        :root {
            --azul-profundo: #0277BD;
            --azul-noche: #01579B;
            --celeste-fondo: #E1F5FE;
            --texto-gris: #37474F;
        }

        body { background: linear-gradient(180deg, #FAFDFF 0%, #E1F5FE 100%); font-family: 'Inter', sans-serif; min-height: 100vh; }
        h1, h2, h3, h4, h5 { font-family: 'Baloo 2', cursive; color: var(--azul-profundo); }

        /* NAVBAR */
        .navbar { background: white; box-shadow: 0 4px 20px rgba(2, 119, 189, 0.05); }
        .brand-art { font-family: 'Fredoka', sans-serif; font-size: 1.5rem; color: var(--azul-profundo); text-decoration: none; margin-left: 10px; }

        /* TARJETAS ESTILO GLASS */
        .glass-card {
            background: white; border-radius: 20px; padding: 30px;
            box-shadow: 0 10px 30px rgba(2, 119, 189, 0.05); border: 1px solid rgba(255, 255, 255, 0.8);
            margin-bottom: 30px;
        }

        /* ACORDEÓN PERSONALIZADO */
        .accordion-button { background-color: #F8FAFC; color: var(--azul-profundo); font-weight: 600; border-radius: 15px !important; }
        .accordion-button:not(.collapsed) { background-color: var(--celeste-fondo); color: var(--azul-noche); box-shadow: none; }
        .accordion-item { border: none; border-radius: 15px; overflow: hidden; margin-bottom: 20px; box-shadow: 0 5px 15px rgba(0,0,0,0.03); }

        /* BOTONES */
        .btn-primary-custom {
            background-color: var(--azul-profundo); border: none; color: white;
            padding: 10px 20px; border-radius: 10px; font-weight: 600; transition: 0.3s;
        }
        .btn-primary-custom:hover { background-color: var(--azul-noche); transform: translateY(-2px); color: white; }

        /* TABLA */
        .table-custom th { background-color: #F1F5F9; color: var(--texto-gris); font-weight: 600; border: none; }
        .table-custom td { vertical-align: middle; border-bottom: 1px solid #F1F5F9; }
        
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <nav class="navbar navbar-expand-lg navbar-light mb-5 px-4 sticky-top">
            <a href="Default.aspx" class="d-flex align-items-center text-decoration-none">
                <img src="Images/Logo-PinPal.jpg" alt="PinPal" height="40" class="rounded-circle border" />
                <span class="brand-art">PinPal</span>
            </a>
            <div class="ms-auto d-flex align-items-center gap-3">
                <span class="text-muted d-none d-md-block">Hola, <asp:Label ID="lblUsuario" runat="server" CssClass="fw-bold text-dark"></asp:Label></span>
                <asp:Button ID="btnSalir" runat="server" Text="Cerrar Sesión" CssClass="btn btn-sm btn-outline-danger rounded-pill px-3" OnClick="btnSalir_Click" />
            </div>
        </nav>

        <div class="container">
            
            <div class="accordion" id="accordionVincular">
                <div class="accordion-item">
                    <h2 class="accordion-header">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne">
                            ➕ &nbsp; Vincular Nueva Pulsera
                        </button>
                    </h2>
                    <div id="collapseOne" class="accordion-collapse collapse" data-bs-parent="#accordionVincular">
                        <div class="accordion-body bg-white p-4">
                            <div class="row g-3">
                                <div class="col-md-3">
                                    <label class="form-label small text-muted">Código Tarjeta</label>
                                    <asp:TextBox ID="txtCodigo" runat="server" CssClass="form-control bg-light border-0" placeholder="PIN-XXXX"></asp:TextBox>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label small text-muted">Beneficiario</label>
                                    <asp:TextBox ID="txtBeneficiario" runat="server" CssClass="form-control bg-light border-0" placeholder="Nombre (Ej: Nico)"></asp:TextBox>
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label small text-muted">Tel. Emergencia</label>
                                    <asp:TextBox ID="txtTelEmergencia" runat="server" CssClass="form-control bg-light border-0" placeholder="Ej: 11-555..."></asp:TextBox>
                                </div>
                                <div class="col-md-3 d-flex align-items-end">
                                    <asp:Button ID="btnVincular" runat="server" Text="Activar Pulsera" CssClass="btn btn-success w-100 fw-bold" OnClick="btnVincular_Click" />
                                </div>
                                <div class="col-12">
                                    <label class="form-label small text-muted">Mensaje Médico / Nota (Opcional)</label>
                                    <asp:TextBox ID="txtMensaje" runat="server" CssClass="form-control bg-light border-0" placeholder="Alergias, condiciones, instrucciones..."></asp:TextBox>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblMsjVinculacion" runat="server" CssClass="fw-bold small"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <h3 class="mb-4 mt-5">Mis Protegidos</h3>
            <div class="glass-card p-0 overflow-hidden">
                <div class="table-responsive glass-card p-0 overflow-hidden">
                <asp:GridView ID="gridPulseras" runat="server" CssClass="table table-hover align-middle mb-0 text-nowrap" 
                    AutoGenerateColumns="False" DataKeyNames="Id" OnRowCommand="gridPulseras_RowCommand" GridLines="None">
        
                    <Columns>
                        <asp:BoundField DataField="NombreBeneficiario" HeaderText="Nombre" HeaderStyle-CssClass="ps-4" ItemStyle-CssClass="ps-4 fw-bold" />
                        <asp:BoundField DataField="TelefonoEmergencia" HeaderText="Contacto" />
            
                        <asp:TemplateField HeaderText="Estado">
                            <ItemTemplate>
                                <span class="badge bg-success bg-opacity-10 text-success px-2 py-1 rounded-pill">Activa</span>
                            </ItemTemplate>
                        </asp:TemplateField>
            
                        <asp:TemplateField HeaderText="Acciones" ItemStyle-CssClass="text-end pe-4">
                            <ItemTemplate>
                                <div class="d-flex gap-2 justify-content-end">
                                    <asp:LinkButton ID="btnHistorial" runat="server" CommandName="VerHistorial" 
                                        CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-sm btn-outline-primary">
                                        📜 <span class="d-none d-md-inline">Historial</span> </asp:LinkButton>

                                    <a href='Alerta.aspx?id=<%# Eval("Id") %>' target="_blank" class="btn btn-sm btn-primary-custom">
                                        🔗 <span class="d-none d-md-inline">QR</span>
                                    </a>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
            </div>

            <asp:Panel ID="pnlHistorial" runat="server" Visible="false" CssClass="glass-card border-top border-4 border-primary mt-4">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="mb-0 text-primary">📜 Historial de: <asp:Label ID="lblPulseraSeleccionada" runat="server" CssClass="fw-bold text-dark"></asp:Label></h5>
                    <asp:Button ID="btnCerrarHistorial" runat="server" Text="✖" CssClass="btn btn-sm btn-light rounded-circle" OnClick="btnCerrarHistorial_Click" />
                </div>
                
                <asp:GridView ID="gridHistorial" runat="server" CssClass="table table-custom table-striped align-middle" 
                    AutoGenerateColumns="false" OnRowCommand="gridHistorial_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="FechaHora" HeaderText="Fecha" />
                        
                        <asp:TemplateField HeaderText="Ubicación">
                            <ItemTemplate>
                                <a href='http://googleusercontent.com/maps.google.com/?q=<%# Eval("Latitud") %>,<%# Eval("Longitud") %>' target="_blank" class="text-decoration-none fw-bold small">
                                    📍 Ver Mapa
                                </a>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="SamaritanoNombre" HeaderText="Quien Escaneó" />
                        
                        <asp:TemplateField HeaderText="Clasificación">
                            <ItemTemplate>
                                <div class="btn-group btn-group-sm" role="group">
                                    <asp:Button ID="btnReal" runat="server" Text="Real" CommandName="Clasificar" CommandArgument='<%# Eval("Id") + ",Real" %>' 
                                        CssClass='<%# Eval("EstadoResolucion").ToString() == "Real" ? "btn btn-success disabled" : "btn btn-outline-success" %>' />
                                    <asp:Button ID="btnTest" runat="server" Text="Test" CommandName="Clasificar" CommandArgument='<%# Eval("Id") + ",Test" %>' 
                                        CssClass='<%# Eval("EstadoResolucion").ToString() == "Test" ? "btn btn-secondary disabled" : "btn btn-outline-secondary" %>' />
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="text-center text-muted p-4">No hay alertas registradas todavía.</div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </asp:Panel>

        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>