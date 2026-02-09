using System;
using System.Data.SqlClient;
using System.Configuration;

namespace PinPal 
{
    public partial class Alerta : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["PinPalConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                if (id != null) hdnId.Value = id;
                else Response.Write("<h1>Error: Código no válido</h1>");
            }
        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            // 1. VALIDACIÓN PREVIA: ¿Tenemos un ID válido?
            Guid pulseraGuid;
            bool esValido = Guid.TryParse(hdnId.Value, out pulseraGuid);

            if (!esValido)
            {
                // Si el ID está vacío o no es un GUID real, detenemos todo.
                Response.Write("<script>alert('Error Crítico: No se detectó un código de pulsera válido. Escanea el QR nuevamente.');</script>");
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                try
                {
                    conn.Open();

                    // 2. Guardar Alerta
                    string sql = "INSERT INTO Alertas (PulseraId, Latitud, Longitud, SamaritanoNombre, SamaritanoTelefono, DireccionIP) VALUES (@pid, @lat, @lon, @nom, @tel, @ip)";
                    SqlCommand cmd = new SqlCommand(sql, conn);

                    // Usamos la variable 'pulseraGuid' que ya validamos
                    cmd.Parameters.AddWithValue("@pid", pulseraGuid);
                    cmd.Parameters.AddWithValue("@lat", hdnLat.Value);
                    cmd.Parameters.AddWithValue("@lon", hdnLon.Value);
                    cmd.Parameters.AddWithValue("@nom", txtNombre.Text);
                    cmd.Parameters.AddWithValue("@tel", txtTel.Text);
                    cmd.Parameters.AddWithValue("@ip", Request.UserHostAddress);

                    cmd.ExecuteNonQuery(); // <--- Aquí daba el error antes

                    // 3. Obtener Datos (Versión corregida con nombres nuevos)
                    string sql2 = "SELECT * FROM Pulseras WHERE Id = @pid";
                    SqlCommand cmd2 = new SqlCommand(sql2, conn);
                    cmd2.Parameters.AddWithValue("@pid", pulseraGuid);
                    SqlDataReader reader = cmd2.ExecuteReader();

                    if (reader.Read())
                    {
                        lblNombre.Text = reader["NombreBeneficiario"] != DBNull.Value ? reader["NombreBeneficiario"].ToString() : "Sin asignar";
                        lblMedico.Text = reader["MensajeMedico"] != DBNull.Value ? reader["MensajeMedico"].ToString() : "Sin datos";
                        string tel = reader["TelefonoEmergencia"] != DBNull.Value ? reader["TelefonoEmergencia"].ToString() : "";

                        lnkLlamar.NavigateUrl = "tel:" + tel;
                        lnkLlamar.Text = "📞 Llamar al Tutor (" + tel + ")";

                        pnlSolicitud.Visible = false;
                        pnlDatos.Visible = true;
                    }
                    else
                    {
                        Response.Write("<script>alert('Error: Esa pulsera no existe en la base de datos.');</script>");
                    }
                }
                catch (Exception ex)
                {
                    // Mostrar el error en pantalla sin que explote la página
                    Response.Write("<script>alert('Error técnico: " + ex.Message + "');</script>");
                }
            }
        }
    }
}