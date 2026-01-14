using System;
using System.Data.SqlClient;
using System.Configuration;

namespace RestaurantApp
{
    public partial class Rezervasyon : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnKaydet_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand(@"
                        INSERT INTO Rezervasyonlar
                        (AdSoyad, Telefon, KisiSayisi, Tarih, Saat, MenuTipi)
                        VALUES
                        (@AdSoyad, @Telefon, @KisiSayisi, @Tarih, @Saat, @MenuTipi)", con);

                    cmd.Parameters.AddWithValue("@AdSoyad", txtAdSoyad.Text);
                    cmd.Parameters.AddWithValue("@Telefon", txtTelefon.Text);
                    cmd.Parameters.AddWithValue("@KisiSayisi", txtKisiSayisi.Text);
                    cmd.Parameters.AddWithValue("@Tarih", txtTarih.Text);
                    cmd.Parameters.AddWithValue("@Saat", txtSaat.Text);
                    cmd.Parameters.AddWithValue("@MenuTipi", ddlMenu.SelectedValue);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMesaj.Text = "Rezervasyonunuz alındı ✔";
                lblMesaj.ForeColor = System.Drawing.Color.Green;

                Temizle();
            }
            catch (Exception ex)
            {
                lblMesaj.Text = "Hata: " + ex.Message;
                lblMesaj.ForeColor = System.Drawing.Color.Red;
            }
        }

        void Temizle()
        {
            txtAdSoyad.Text = "";
            txtTelefon.Text = "";
            txtKisiSayisi.Text = "";
            txtTarih.Text = "";
            txtSaat.Text = "";
            ddlMenu.SelectedIndex = 0;
        }
    }
}
