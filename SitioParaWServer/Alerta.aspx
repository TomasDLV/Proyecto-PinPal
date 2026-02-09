<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Alerta.aspx.cs" Inherits="PinPal.Alerta" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ayuda a encontrarme | PinPal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&family=Baloo+2:wght@600;700;800&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" />

    <style>
        :root {
            --azul-profundo: #0277BD;
            --celeste-fondo: #E1F5FE;
            --texto-gris: #37474F;
            --coral-alerta: #FF8A65; /* Un color cálido suave para el botón de acción */
        }

        body { 
            background: linear-gradient(135deg, #FAFDFF 0%, #E1F5FE 100%);
            font-family: 'Inter', sans-serif; 
            display: flex; align-items: center; justify-content: center; 
            min-height: 100vh; padding: 20px;
        }

        /* TARJETA PRINCIPAL */
        .alert-card {
            background: white; 
            padding: 40px 30px; 
            border-radius: 30px;
            box-shadow: 0 15px 40px rgba(2, 119, 189, 0.15);
            width: 100%; 
            max-width: 420px; 
            text-align: center;
            border: 1px solid rgba(255,255,255,0.8);
        }

        /* LOGO DEL OSO */
        .bear-icon { 
            width: 100px; height: 100px; 
            object-fit: cover; 
            border-radius: 50%;
            border: 4px solid white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            margin-bottom: 20px; 
        }

        h1 { font-family: 'Baloo 2', cursive; color: var(--azul-profundo); line-height: 1.1; margin-bottom: 10px; }
        p { color: var(--texto-gris); }

        /* INPUTS */
        .form-control {
            background-color: #F1F5F9; border: none;
            border-radius: 12px; padding: 15px; font-size: 1rem;
            color: var(--texto-gris);
        }
        .form-control:focus { box-shadow: 0 0 0 3px rgba(2, 119, 189, 0.1); background: white; }
        .form-label { font-weight: 700; font-size: 0.75rem; letter-spacing: 1px; color: #90A4AE; }

        /* BOTÓN DE ACCIÓN (Notificar) */
        .btn-notify {
            background: linear-gradient(45deg, var(--azul-profundo), #0288D1);
            border: none; padding: 15px; width: 100%; border-radius: 15px;
            color: white; font-weight: 700; font-size: 1.1rem;
            box-shadow: 0 8px 20px rgba(2, 119, 189, 0.25);
            margin-top: 20px; transition: 0.2s;
        }
        .btn-notify:active { transform: scale(0.98); }

        /* TARJETA DE ÉXITO (Cuando ya se envió) */
        .success-icon { font-size: 4rem; color: #66BB6A; margin-bottom: 10px; }
        
        .data-box {
            background-color: #F8FAFC; border-radius: 15px; padding: 20px;
            text-align: left; margin-top: 20px; border-left: 5px solid var(--azul-profundo);
        }

        .btn-call { 
            background-color: #66BB6A; color: white; text-decoration: none; 
            display: block; padding: 15px; border-radius: 15px; 
            font-weight: bold; font-size: 1.2rem; margin-top: 20px; 
            box-shadow: 0 5px 15px rgba(102, 187, 106, 0.3);
            transition: 0.2s;
        }
        .btn-call:hover { color: white; transform: translateY(-2px); }

    </style>

    <script type="text/javascript">
        function obtenerUbicacion() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(mostrarPosicion, mostrarError);
            }
        }
        function mostrarPosicion(pos) {
            document.getElementById('<%= hdnLat.ClientID %>').value = pos.coords.latitude;
            document.getElementById('<%= hdnLon.ClientID %>').value = pos.coords.longitude;
        }
        function mostrarError() { console.log("Ubicación no permitida"); }

        // Pedir ubicación apenas carga la página para ganar tiempo
        window.onload = obtenerUbicacion;
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="alert-card">
            
            <asp:HiddenField ID="hdnLat" runat="server" />
            <asp:HiddenField ID="hdnLon" runat="server" />
            <asp:HiddenField ID="hdnId" runat="server" />

            <asp:Panel ID="pnlSolicitud" runat="server">
                <img src="Images/Logo-PinPal.jpg" alt="Ayuda" class="bear-icon" />
                
                <h1>¡Hola! Me perdí.</h1>
                <p class="small mb-4">
                    Ayúdame a contactar a mi familia.<br>
                    Al presionar el botón, les enviaremos mi ubicación.
                </p>
                
                <div class="text-start mb-3">
                    <label class="form-label text-uppercase">Tu Nombre (Quien ayuda)</label>
                    <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Ej: Juan Pérez"></asp:TextBox>
                </div>
                <div class="text-start">
                    <label class="form-label text-uppercase">Tu Teléfono (Opcional)</label>
                    <asp:TextBox ID="txtTel" runat="server" CssClass="form-control" placeholder="Para que te llamen"></asp:TextBox>
                </div>

                <asp:Button ID="btnEnviar" runat="server" Text="🔔 Notificar a la Familia" CssClass="btn-notify" OnClientClick="obtenerUbicacion();" OnClick="btnEnviar_Click" />
            </asp:Panel>

            <asp:Panel ID="pnlDatos" runat="server" Visible="false">
                <div class="mb-3">
                    <i class="bi bi-check-circle-fill success-icon"></i>
                    <h2 style="font-family: 'Baloo 2'; color: #37474F;">¡Gracias!</h2>
                    <p class="small text-muted">La familia ha recibido la alerta con tu ubicación.</p>
                </div>

                <div class="data-box shadow-sm">
                    <label class="small text-muted fw-bold mb-1 d-block">ME LLAMO:</label>
                    <h3 class="mb-3 fw-bold text-dark"><asp:Label ID="lblNombre" runat="server"></asp:Label></h3>
                    
                    <label class="small text-muted fw-bold mb-1 d-block">NOTA IMPORTANTE:</label>
                    <p class="mb-0 fw-bold text-danger"><asp:Label ID="lblMedico" runat="server"></asp:Label></p>
                </div>

                <asp:HyperLink ID="lnkLlamar" runat="server" CssClass="btn-call">
                    <i class="bi bi-telephone-fill me-2"></i> Llamar Ahora
                </asp:HyperLink>
            </asp:Panel>

        </div>
    </form>
</body>
</html>