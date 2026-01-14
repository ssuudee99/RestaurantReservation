using System;
using System.Web.UI;

namespace RestaurantApp
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnGiris_Click(object sender, EventArgs e)
        {
            string kullanici = txtKullanici.Text.Trim();
            string sifre = txtSifre.Text.Trim();

            // Basit admin kontrolü
            if (kullanici == "admin" && sifre == "1234")
            {
                Session["admin"] = "ok";
                Response.Redirect("AdminPanel.aspx");

            }
            else
            {
                lblMesaj.Text = "Kullanıcı adı veya şifre yanlış ❌";
                lblMesaj.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
