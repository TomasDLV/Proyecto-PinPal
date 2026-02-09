using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Drawing; // Para colores de error/éxito

namespace PinPal
{
    public partial class Registro : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["PinPalConnection"].ConnectionString;

        protected void btnRegistrar_Click(object sender, EventArgs e)
        {
            // 1. Validaciones Básicas
            if (txtPass.Text != txtConfirm.Text)
            {
                MostrarError("Las contraseñas no coinciden.");
                return;
            }
            if (string.IsNullOrWhiteSpace(txtNombre.Text) || string.IsNullOrWhiteSpace(txtEmail.Text))
            {
                MostrarError("Todos los campos son obligatorios.");
                return;
            }

            // 2. Intentar Guardar en Base de Datos
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                try
                {
                    conn.Open();
                    // INSERTAMOS y de paso pedimos el ID generado (OUTPUT INSERTED.ID) para loguearlo de una vez
                    string sql = @"INSERT INTO Usuarios (NombreCompleto, Email, Password, Rol) 
                                   OUTPUT INSERTED.ID
                                   VALUES (@nom, @email, @pass, 'Cliente')";

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@nom", txtNombre.Text);
                    cmd.Parameters.AddWithValue("@email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@pass", txtPass.Text); // Nota: En prod usar Hash

                    // Ejecutamos y obtenemos el nuevo ID
                    int nuevoId = (int)cmd.ExecuteScalar();

                    // 3. ¡Éxito! Iniciamos sesión automáticamente (Creamos las cookies de sesión)
                    Session["UsuarioId"] = nuevoId;
                    Session["UsuarioNombre"] = txtNombre.Text;
                    Session["UsuarioRol"] = "Cliente";

                    // 4. Redirigimos al panel de pulseras
                    Response.Redirect("MisPulseras.aspx");
                }
                catch (SqlException ex)
                {
                    // El error 2627 o 2601 significa "Violación de UNIQUE" (Email repetido)
                    if (ex.Number == 2627 || ex.Number == 2601)
                    {
                        MostrarError("Ese correo electrónico ya está registrado.");
                    }
                    else
                    {
                        MostrarError("Error de base de datos: " + ex.Message);
                    }
                }
            }
        }

        private void MostrarError(string mensaje)
        {
            lblMensaje.Text = mensaje;
            lblMensaje.ForeColor = Color.Red;
            lblMensaje.Visible = true;
        }
    }
}