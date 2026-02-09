using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Drawing;
using System.Web.UI.WebControls;

namespace PinPal
{
    public partial class MisPulseras : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["PinPalConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UsuarioId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }
            lblUsuario.Text = Session["UsuarioNombre"].ToString();

            if (!IsPostBack)
            {
                CargarMisPulseras();
            }
        }

        // ==========================================
        // PARTE 1: GESTIÓN DE PULSERAS (Vincular)
        // ==========================================
        void CargarMisPulseras()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT Id, NombreBeneficiario, TelefonoEmergencia, Estado FROM Pulseras WHERE IdUsuarioPropietario = @uid";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                da.SelectCommand.Parameters.AddWithValue("@uid", Session["UsuarioId"]);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gridPulseras.DataSource = dt;
                gridPulseras.DataBind();
            }
        }

        protected void btnVincular_Click(object sender, EventArgs e)
        {
            string codigoTarjeta = txtCodigo.Text.Trim();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                // Verificar código libre
                string sqlCheck = "SELECT Id FROM Pulseras WHERE CodigoVinculacion = @cod AND IdUsuarioPropietario IS NULL";
                SqlCommand cmdCheck = new SqlCommand(sqlCheck, conn);
                cmdCheck.Parameters.AddWithValue("@cod", codigoTarjeta);

                object resultado = cmdCheck.ExecuteScalar();

                if (resultado != null)
                {
                    // Vincular
                    string sqlUpdate = @"UPDATE Pulseras 
                                         SET IdUsuarioPropietario = @uid, 
                                             NombreBeneficiario = @nom, 
                                             TelefonoEmergencia = @tel,
                                             MensajeMedico = @msj,
                                             Estado = 'Activa'
                                         WHERE CodigoVinculacion = @cod";

                    SqlCommand cmdUpd = new SqlCommand(sqlUpdate, conn);
                    cmdUpd.Parameters.AddWithValue("@uid", Session["UsuarioId"]);
                    cmdUpd.Parameters.AddWithValue("@nom", txtBeneficiario.Text);
                    cmdUpd.Parameters.AddWithValue("@tel", txtTelEmergencia.Text);
                    cmdUpd.Parameters.AddWithValue("@msj", txtMensaje.Text);
                    cmdUpd.Parameters.AddWithValue("@cod", codigoTarjeta);

                    cmdUpd.ExecuteNonQuery();

                    lblMsjVinculacion.Text = "¡Pulsera vinculada!";
                    lblMsjVinculacion.ForeColor = Color.Green;
                    txtCodigo.Text = "";
                    CargarMisPulseras(); // Recargar la lista
                }
                else
                {
                    lblMsjVinculacion.Text = "Error: Código inválido o en uso.";
                    lblMsjVinculacion.ForeColor = Color.Red;
                }
            }
        }

        // ==========================================
        // PARTE 2: HISTORIAL Y CLASIFICACIÓN
        // ==========================================

        // Al hacer clic en "Ver Historial" en la lista de arriba
        protected void gridPulseras_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "VerHistorial")
            {
                string pulseraId = e.CommandArgument.ToString();
                ViewState["PulseraSeleccionada"] = pulseraId; // Guardar ID temporalmente

                CargarHistorial(pulseraId);
                pnlHistorial.Visible = true; // Mostrar panel inferior
            }
        }

        void CargarHistorial(string pulseraId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                // Traer alertas + Nombre para el título
                string sql = "SELECT Id, FechaHora, Latitud, Longitud, SamaritanoNombre, SamaritanoTelefono, EstadoResolucion FROM Alertas WHERE PulseraId = @pid ORDER BY FechaHora DESC";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                da.SelectCommand.Parameters.AddWithValue("@pid", pulseraId);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gridHistorial.DataSource = dt;
                gridHistorial.DataBind();

                // Poner el nombre en el título del panel
                SqlCommand cmdName = new SqlCommand("SELECT NombreBeneficiario FROM Pulseras WHERE Id = @pid", conn);
                conn.Open();
                cmdName.Parameters.AddWithValue("@pid", pulseraId);
                lblPulseraSeleccionada.Text = cmdName.ExecuteScalar().ToString();
            }
        }

        // Al hacer clic en Real/Test/Error en la lista de abajo
        protected void gridHistorial_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Clasificar")
            {
                string[] args = e.CommandArgument.ToString().Split(',');
                string alertaId = args[0];
                string nuevoEstado = args[1]; // Real, Test o Error

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string sql = "UPDATE Alertas SET EstadoResolucion = @est WHERE Id = @id";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@est", nuevoEstado);
                    cmd.Parameters.AddWithValue("@id", alertaId);
                    cmd.ExecuteNonQuery();
                }

                // Recargar para actualizar los colores de los botones
                CargarHistorial(ViewState["PulseraSeleccionada"].ToString());
            }
        }

        protected void btnCerrarHistorial_Click(object sender, EventArgs e)
        {
            pnlHistorial.Visible = false;
        }

        protected void btnSalir_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("Default.aspx");
        }
    }
}