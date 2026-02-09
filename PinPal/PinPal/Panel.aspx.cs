using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

namespace PinPal
{
    public partial class Panel : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["PinPalConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) CargarAlertas();
        }

        void CargarAlertas()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT FechaHora, SamaritanoNombre, Latitud, Longitud FROM Alertas ORDER BY FechaHora DESC", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gridAlertas.DataSource = dt;
                gridAlertas.DataBind();
            }
        }

        protected void btnCrear_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string sql = "INSERT INTO Pulseras (NombreVisible, TelefonoContacto) OUTPUT INSERTED.ID VALUES (@nom, @tel)";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@nom", txtNuevoNombre.Text);
                cmd.Parameters.AddWithValue("@tel", txtNuevoTel.Text);

                string nuevoId = cmd.ExecuteScalar().ToString();
                lblLink.Text = "http://localhost:PON_TU_PUERTO_AQUI/Alerta.aspx?id=" + nuevoId;
            }
        }
    }
}