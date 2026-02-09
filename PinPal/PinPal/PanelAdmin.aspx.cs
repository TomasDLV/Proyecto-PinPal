using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Linq; // Necesario para generar random strings

namespace PinPal
{
    public partial class PanelAdmin : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["PinPalConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. SEGURIDAD: Solo Admins
            if (Session["UsuarioRol"] == null || Session["UsuarioRol"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            lblAdmin.Text = Session["UsuarioNombre"].ToString();

            if (!IsPostBack)
            {
                CargarDatos();
            }
        }

        void CargarDatos()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Cargar Stock Disponible
                SqlDataAdapter daStock = new SqlDataAdapter("SELECT CodigoVinculacion as 'Códigos Libres' FROM Pulseras WHERE Estado = 'Stock'", conn);
                DataTable dtStock = new DataTable();
                daStock.Fill(dtStock);
                gridStock.DataSource = dtStock;
                gridStock.DataBind();

                // Cargar Últimas Alertas
                SqlDataAdapter daAlertas = new SqlDataAdapter("SELECT TOP 20 FechaHora, SamaritanoNombre, Latitud, Longitud FROM Alertas ORDER BY FechaHora DESC", conn);
                DataTable dtAlertas = new DataTable();
                daAlertas.Fill(dtAlertas);
                gridAlertas.DataSource = dtAlertas;
                gridAlertas.DataBind();
            }
        }

        protected void btnGenerar_Click(object sender, EventArgs e)
        {
            // Generar código aleatorio tipo PIN-XXXX
            string nuevoCod = "PIN-" + GenerarRandom(4);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string sql = "INSERT INTO Pulseras (CodigoVinculacion, Estado) VALUES (@cod, 'Stock')";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@cod", nuevoCod);

                try
                {
                    cmd.ExecuteNonQuery();
                    lblNuevoCodigo.Text = nuevoCod;
                    lblMensaje.Text = "¡Código generado y guardado!";
                    CargarDatos(); // Recargar tablas
                }
                catch
                {
                    lblMensaje.Text = "Error al generar. Intente de nuevo.";
                }
            }
        }

        // Función auxiliar para letras y números al azar
        private string GenerarRandom(int length)
        {
            const string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
            Random random = new Random();
            return new string(Enumerable.Repeat(chars, length)
              .Select(s => s[random.Next(s.Length)]).ToArray());
        }

        protected void btnSalir_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("Default.aspx");
        }
    }
}