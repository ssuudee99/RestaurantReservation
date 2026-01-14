using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RestaurantReservation
{
    public partial class AdminPanel : System.Web.UI.Page
    {
        string cs;

        protected void Page_Load(object sender, EventArgs e)
        {
            cs = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;

            if (!IsPostBack)
            {
                MasalariGetir();
                Listele();
                DashboardYukle();

                YemekDoldur("Kahvaltı", ddlYemekEkle);
                YemekDoldur("Kahvaltı", ddlYemek);
            }
        }

        void MasalariGetir()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("SELECT Id, MasaNo FROM Masalar ORDER BY MasaNo", con);
                con.Open();

                DataTable dt = new DataTable();
                dt.Load(cmd.ExecuteReader());

                ddlMasa.DataSource = dt;
                ddlMasa.DataTextField = "MasaNo";
                ddlMasa.DataValueField = "Id";
                ddlMasa.DataBind();

                ddlMasaEkle.DataSource = dt;
                ddlMasaEkle.DataTextField = "MasaNo";
                ddlMasaEkle.DataValueField = "Id";
                ddlMasaEkle.DataBind();
            }
        }

        void Listele()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter(@"
                    SELECT r.Id, r.AdSoyad, r.Telefon, r.KisiSayisi,
                           r.Tarih, r.Saat, r.MasaId,
                           ISNULL(m.MasaNo,'') AS MasaNo,
                           r.MenuTipi,
                           ISNULL(r.YemekTipi,'') AS YemekTipi
                    FROM Rezervasyonlar r
                    LEFT JOIN Masalar m ON m.Id = r.MasaId
                    ORDER BY r.Tarih, r.Saat", con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gv.DataSource = dt;
                gv.DataBind();
            }
        }

        int ScalarInt(string sql)
        {
            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                con.Open();
                object val = cmd.ExecuteScalar();
                return (val == null || val == DBNull.Value) ? 0 : Convert.ToInt32(val);
            }
        }

        void DashboardYukle()
        {
            string bugun = "CAST(GETDATE() AS date)";

            lblBugunToplam.Text = ScalarInt($@"
                SELECT COUNT(*)
                FROM Rezervasyonlar
                WHERE TRY_CONVERT(date, Tarih) = {bugun}
            ").ToString();

            lblBugunKahvalti.Text = ScalarInt($@"
                SELECT COUNT(*)
                FROM Rezervasyonlar
                WHERE TRY_CONVERT(date, Tarih) = {bugun}
                  AND MenuTipi = 'Kahvaltı'
            ").ToString();

            lblBugunAksam.Text = ScalarInt($@"
                SELECT COUNT(*)
                FROM Rezervasyonlar
                WHERE TRY_CONVERT(date, Tarih) = {bugun}
                  AND MenuTipi = 'Akşam Yemeği'
            ").ToString();

            lblHafta.Text = ScalarInt($@"
                SELECT COUNT(*)
                FROM Rezervasyonlar
                WHERE TRY_CONVERT(date, Tarih) >= {bugun}
                  AND TRY_CONVERT(date, Tarih) < DATEADD(day, 7, {bugun})
            ").ToString();

            lblToplam.Text = ScalarInt(@"
                SELECT COUNT(*) FROM Rezervasyonlar
            ").ToString();
        }

        void YemekDoldur(string menu, DropDownList ddl)
        {
            ddl.Items.Clear();

            if (menu == "Kahvaltı")
            {
                ddl.Items.Add("Omlet Menüsü");
                ddl.Items.Add("Menemen Menüsü");
                ddl.Items.Add("Sucuklu Yumurta Menüsü");
            }
            else if (menu == "Akşam Yemeği")
            {
                ddl.Items.Add("Et Menüsü");
                ddl.Items.Add("Tavuk Menüsü");
                ddl.Items.Add("Balık Menüsü");
            }
        }

        protected void ddlMenuEkle_SelectedIndexChanged(object sender, EventArgs e)
        {
            YemekDoldur(ddlMenuEkle.SelectedValue, ddlYemekEkle);
        }

        protected void ddlMenu_SelectedIndexChanged(object sender, EventArgs e)
        {
            YemekDoldur(ddlMenu.SelectedValue, ddlYemek);

            // Menü değişince modal açık kalsın
            ScriptManager.RegisterStartupScript(
                this, this.GetType(),
                "openModalAgain",
                "var m = new bootstrap.Modal(document.getElementById('guncelleModal')); m.show();",
                true
            );
        }

        protected void btnEkle_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(@"
                    INSERT INTO Rezervasyonlar
                    (AdSoyad, Telefon, KisiSayisi, Tarih, Saat, MasaId, MenuTipi, YemekTipi)
                    VALUES
                    (@ad,@tel,@kisi,@tarih,@saat,@masa,@menu,@yemek)", con);

                cmd.Parameters.AddWithValue("@ad", txtAdEkle.Text.Trim());
                cmd.Parameters.AddWithValue("@tel", txtTelEkle.Text.Trim());
                cmd.Parameters.AddWithValue("@kisi", Convert.ToInt32(txtKisiEkle.Text.Trim()));
                cmd.Parameters.AddWithValue("@tarih", DateTime.Parse(txtTarihEkle.Text));
                cmd.Parameters.AddWithValue("@saat", TimeSpan.Parse(txtSaatEkle.Text));
                cmd.Parameters.AddWithValue("@masa", ddlMasaEkle.SelectedValue);
                cmd.Parameters.AddWithValue("@menu", ddlMenuEkle.SelectedValue);
                cmd.Parameters.AddWithValue("@yemek", ddlYemekEkle.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblEkleMesaj.Text = "Rezervasyon eklendi ✅";
            Listele();
            DashboardYukle();
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int index = Convert.ToInt32(e.CommandArgument);
            int id = Convert.ToInt32(gv.DataKeys[index].Values["Id"]);
            int masaId = Convert.ToInt32(gv.DataKeys[index].Values["MasaId"]);

            if (e.CommandName == "guncelle")
            {
                GridViewRow r = gv.Rows[index];

                hfId.Value = id.ToString();
                txtAd.Text = r.Cells[0].Text;
                txtTel.Text = r.Cells[1].Text;
                txtKisi.Text = r.Cells[2].Text;
                txtTarih.Text = Convert.ToDateTime(r.Cells[3].Text).ToString("yyyy-MM-dd");
                txtSaat.Text = TimeSpan.Parse(r.Cells[4].Text).ToString(@"hh\:mm");

                ddlMasa.SelectedValue = masaId.ToString();

                string menu = r.Cells[6].Text;
                ddlMenu.SelectedValue = menu;

                YemekDoldur(menu, ddlYemek);

                string yemek = r.Cells[7].Text;
                if (ddlYemek.Items.FindByText(yemek) != null)
                    ddlYemek.SelectedValue = yemek;

                ScriptManager.RegisterStartupScript(
                    this, this.GetType(),
                    "openModal",
                    "var m = new bootstrap.Modal(document.getElementById('guncelleModal')); m.show();",
                    true
                );
            }
            else if (e.CommandName == "sil")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM Rezervasyonlar WHERE Id=@id", con);
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                Listele();
                DashboardYukle();
            }
        }

        protected void btnGuncelleKaydet_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(@"
                    UPDATE Rezervasyonlar SET
                        AdSoyad=@ad,
                        Telefon=@tel,
                        KisiSayisi=@kisi,
                        Tarih=@tarih,
                        Saat=@saat,
                        MasaId=@masa,
                        MenuTipi=@menu,
                        YemekTipi=@yemek
                    WHERE Id=@id", con);

                cmd.Parameters.AddWithValue("@ad", txtAd.Text.Trim());
                cmd.Parameters.AddWithValue("@tel", txtTel.Text.Trim());
                cmd.Parameters.AddWithValue("@kisi", Convert.ToInt32(txtKisi.Text.Trim()));
                cmd.Parameters.AddWithValue("@tarih", DateTime.Parse(txtTarih.Text));
                cmd.Parameters.AddWithValue("@saat", TimeSpan.Parse(txtSaat.Text));
                cmd.Parameters.AddWithValue("@masa", ddlMasa.SelectedValue);
                cmd.Parameters.AddWithValue("@menu", ddlMenu.SelectedValue);
                cmd.Parameters.AddWithValue("@yemek", ddlYemek.SelectedValue);
                cmd.Parameters.AddWithValue("@id", hfId.Value);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            Listele();
            DashboardYukle();
        }
    }
}
