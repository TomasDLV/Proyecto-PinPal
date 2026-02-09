<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Panel.aspx.cs" Inherits="PinPal.Panel" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Panel Admin</title>
    <style>
        body { font-family: sans-serif; padding: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #4D96FF; color: white; }
        .card { background: #f9f9f9; padding: 20px; border: 1px solid #ddd; margin-bottom: 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Panel de Control - PinPal</h1>
        
        <div class="card">
            <h3>Generar Nueva Pulsera</h3>
            Nombre del Niño: <asp:TextBox ID="txtNuevoNombre" runat="server"></asp:TextBox>
            Teléfono: <asp:TextBox ID="txtNuevoTel" runat="server"></asp:TextBox>
            <asp:Button ID="btnCrear" runat="server" Text="Crear Pulsera" OnClick="btnCrear_Click" />
            <br /><br />
            <strong>Link Generado:</strong> <asp:Label ID="lblLink" runat="server" ForeColor="Green"></asp:Label>
        </div>

        <h3>Historial de Alertas</h3>
        <asp:GridView ID="gridAlertas" runat="server" AutoGenerateColumns="true"></asp:GridView>
    </form>
</body>
</html>