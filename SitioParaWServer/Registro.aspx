<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="PinPal.Registro" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Crear Cuenta | PinPal</title>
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

        body { 
            background: linear-gradient(135deg, #FAFDFF 0%, #E1F5FE 100%);
            font-family: 'Inter', sans-serif; 
            min-height: 100vh; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            padding: 20px; /* Para que no toque los bordes en celular */
        }

        /* TARJETA DE REGISTRO */
        .register-card {
            width: 100%;
            max-width: 480px; /* Un poco más ancha que el login */
            padding: 40px;
            background: white;
            border-radius: 24px;
            box-shadow: 0 20px 50px rgba(2, 119, 189, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.8);
        }

        /* LOGO CON ESTILO */
        .brand-art {
            font-family: 'Fredoka', sans-serif;
            font-size: 2rem; font-weight: 700; color: var(--azul-profundo);
            text-decoration: none;
            text-shadow: 3px 3px 0px #ffffff, 6px 6px 0px #B3E5FC;
            display: inline-block; margin-left: 10px;
        }
        .logo-container:hover .brand-art { transform: scale(1.05) rotate(-2deg); transition: 0.3s; }

        /* INPUTS */
        .form-control {
            background-color: #F8FAFC; border: 2px solid #EEF2F6;
            border-radius: 12px; padding: 12px 15px; font-size: 0.95rem;
            transition: 0.3s;
        }
        .form-control:focus {
            background-color: #fff; border-color: var(--azul-profundo);
            box-shadow: 0 0 0 4px rgba(2, 119, 189, 0.1);
        }
        .form-label { font-weight: 600; color: var(--texto-gris); font-size: 0.9rem; margin-bottom: 8px; }

        /* BOTÓN */
        .btn-primary-custom {
            background-color: var(--azul-profundo); border: none; color: white;
            padding: 12px; border-radius: 12px; font-weight: 700; font-size: 1rem;
            width: 100%; transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(2, 119, 189, 0.2);
        }
        .btn-primary-custom:hover { 
            background-color: var(--azul-noche); transform: translateY(-2px); 
            box-shadow: 0 8px 20px rgba(2, 119, 189, 0.3);
        }

        .link-custom { color: var(--azul-profundo); text-decoration: none; font-weight: 600; }
        .link-custom:hover { text-decoration: underline; }

    </style>
</head>
<body>
    <form id="form1" runat="server" class="w-100">
        <div class="register-card mx-auto">
            
            <div class="text-center mb-4 logo-container">
                <a href="Default.aspx" class="text-decoration-none d-flex align-items-center justify-content-center">
                    <img src="Images/Logo-PinPal.jpg" alt="PinPal" height="55" class="rounded-circle shadow-sm border border-2 border-white" />
                    <span class="brand-art">PinPal</span>
                </a>
                <p class="text-muted mt-2 mb-0 small">Crea tu cuenta y empieza a proteger.</p>
            </div>

            <div class="mb-3">
                <label class="form-label">Nombre Completo</label>
                <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Ej: María Gomez"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label class="form-label">Correo Electrónico</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="nombre@ejemplo.com"></asp:TextBox>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label">Contraseña</label>
                    <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                </div>
                <div class="col-md-6 mb-4">
                    <label class="form-label">Confirmar</label>
                    <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                </div>
            </div>

            <asp:Button ID="btnRegistrar" runat="server" Text="Crear Cuenta Gratis" CssClass="btn-primary-custom" OnClick="btnRegistrar_Click" />

            <div class="mt-3 text-center">
                <asp:Label ID="lblMensaje" runat="server" CssClass="text-danger small fw-bold" Visible="false"></asp:Label>
            </div>

            <div class="mt-4 text-center border-top pt-3">
                <small class="text-muted">¿Ya tienes una cuenta?</small><br />
                <a href="Login.aspx" class="link-custom">Iniciar sesión</a>
            </div>
        </div>
    </form>
</body>
</html>