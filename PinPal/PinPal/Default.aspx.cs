using System;
using System.Web.UI;

namespace PinPal // <--- Esto debe coincidir con el 'Inherits' de tu HTML
{
    public partial class Default : System.Web.UI.Page // <--- Aquí está la clave: heredar de Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Esta página es mayormente HTML, no necesita lógica compleja aquí.
        }
    }
}