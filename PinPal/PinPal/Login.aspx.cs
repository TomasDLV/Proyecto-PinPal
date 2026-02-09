using System;
using System.Data.SqlClient;
using System.Configuration;

namespace PinPal
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["PinPalConnection"].ConnectionString;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                // Buscamos al usuario por Email y Password
                // NOTA: En un proyecto real, la contraseña debería estar encriptada (Hasheada).
                string sql = "SELECT Id, NombreCompleto, Rol FROM Usuarios WHERE Email = @email AND Password = @pass";

                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@pass", txtPass.Text.Trim());

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    // ¡Login Exitoso! Guardamos datos clave en la memoria del servidor (Session)
                    Session["UsuarioId"] = reader["Id"].ToString();
                    Session["UsuarioNombre"] = reader["NombreCompleto"].ToString();
                    Session["UsuarioRol"] = reader["Rol"].ToString(); // 'Admin' o 'Cliente'

                    // Redireccionamos según el rol
                    if (Session["UsuarioRol"].ToString() == "Admin")
                        Response.Redirect("PanelAdmin.aspx"); // Aún no creada, puedes usar Panel.aspx
                    else
                        Response.Redirect("MisPulseras.aspx");
                }
                else
                {
                    // Login Fallido
                    lblError.Text = "Usuario o contraseña incorrectos.";
                    lblError.Visible = true;
                }
            }
        }
    }
}