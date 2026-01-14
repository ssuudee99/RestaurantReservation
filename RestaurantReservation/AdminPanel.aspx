<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="AdminPanel.aspx.cs"
    Inherits="RestaurantReservation.AdminPanel" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Panel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    body {
        background: linear-gradient(
            rgba(0, 0, 0, 0.55),
            rgba(0, 0, 0, 0.55)
        ),
        url('/Content/images/restaurant-bg.jpg') no-repeat center center fixed;
        background-size: cover;
    }

    .card {
        background-color: rgba(255, 255, 255, 0.95);
    }
</style>

</head>

<body class="bg-light">
<form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />

    <div class="container mt-4">
        <h2 class="text-center mb-4">🍽 Restoran Rezervasyon Admin Paneli</h2>

        <!-- ================== DASHBOARD ================== -->
        <div class="row g-3 mb-4">

            <div class="col-md-3">
                <div class="card shadow border-0">
                    <div class="card-body">
                        <div class="fw-semibold text-muted">Bugün Toplam</div>
                        <div class="display-6 fw-bold">
                            <asp:Label ID="lblBugunToplam" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card shadow border-0">
                    <div class="card-body">
                        <div class="fw-semibold text-muted">Bugün Kahvaltı</div>
                        <div class="display-6 fw-bold">
                            <asp:Label ID="lblBugunKahvalti" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card shadow border-0">
                    <div class="card-body">
                        <div class="fw-semibold text-muted">Bugün Akşam</div>
                        <div class="display-6 fw-bold">
                            <asp:Label ID="lblBugunAksam" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card shadow border-0">
                    <div class="card-body">
                        <div class="fw-semibold text-muted">Önümüzdeki 7 Gün</div>
                        <div class="display-6 fw-bold">
                            <asp:Label ID="lblHafta" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card shadow border-0">
                    <div class="card-body">
                        <div class="fw-semibold text-muted">Toplam Rezervasyon</div>
                        <div class="display-6 fw-bold">
                            <asp:Label ID="lblToplam" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <!-- ================== EKLE ================== -->
        <div class="card shadow mb-4">
            <div class="card-header bg-success text-white fw-bold">➕ Yeni Rezervasyon Ekle</div>
            <div class="card-body">
                <div class="row g-3">

                    <div class="col-md-6">
                        <label class="form-label">Ad Soyad</label>
                        <asp:TextBox ID="txtAdEkle" runat="server" CssClass="form-control" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Telefon</label>
                        <asp:TextBox ID="txtTelEkle" runat="server" CssClass="form-control" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Kişi Sayısı</label>
                        <asp:TextBox ID="txtKisiEkle" runat="server" CssClass="form-control" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Tarih</label>
                        <asp:TextBox ID="txtTarihEkle" runat="server" TextMode="Date" CssClass="form-control" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Saat</label>
                        <asp:TextBox ID="txtSaatEkle" runat="server" TextMode="Time" CssClass="form-control" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Masa</label>
                        <asp:DropDownList ID="ddlMasaEkle" runat="server" CssClass="form-select" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Menü</label>
                        <asp:DropDownList ID="ddlMenuEkle" runat="server"
                            CssClass="form-select"
                            AutoPostBack="true"
                            OnSelectedIndexChanged="ddlMenuEkle_SelectedIndexChanged">
                            <asp:ListItem>Kahvaltı</asp:ListItem>
                            <asp:ListItem>Akşam Yemeği</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Yemek Seçimi</label>
                        <asp:DropDownList ID="ddlYemekEkle" runat="server" CssClass="form-select" />
                    </div>

                </div>

                <div class="mt-3">
                    <asp:Button ID="btnEkle" runat="server"
                        Text="Rezervasyon Ekle"
                        CssClass="btn btn-success"
                        OnClick="btnEkle_Click" />
                    <asp:Label ID="lblEkleMesaj" runat="server" CssClass="ms-3 fw-bold"></asp:Label>
                </div>
            </div>
        </div>

        <!-- ================== LİSTE ================== -->
        <div class="card shadow">
            <div class="card-header bg-dark text-white fw-bold">📋 Rezervasyon Listesi</div>
            <div class="card-body table-responsive">

                <asp:GridView ID="gv" runat="server"
                    CssClass="table table-bordered table-striped table-hover align-middle"
                    AutoGenerateColumns="False"
                    DataKeyNames="Id,MasaId"
                    OnRowCommand="gv_RowCommand">

                    <Columns>
                        <asp:BoundField DataField="AdSoyad" HeaderText="Ad Soyad" />
                        <asp:BoundField DataField="Telefon" HeaderText="Telefon" />
                        <asp:BoundField DataField="KisiSayisi" HeaderText="Kişi" />
                        <asp:BoundField DataField="Tarih" HeaderText="Tarih" />
                        <asp:BoundField DataField="Saat" HeaderText="Saat" />
                        <asp:BoundField DataField="MasaNo" HeaderText="Masa" />
                        <asp:BoundField DataField="MenuTipi" HeaderText="Menü" />
                        <asp:BoundField DataField="YemekTipi" HeaderText="Yemek" />

                        <asp:TemplateField HeaderText="İşlemler">
                            <ItemTemplate>
                                <asp:LinkButton runat="server"
                                    CssClass="btn btn-warning btn-sm me-1"
                                    CommandName="guncelle"
                                    CommandArgument='<%# Container.DataItemIndex %>'
                                    CausesValidation="false">
                                    Güncelle
                                </asp:LinkButton>

                                <asp:LinkButton runat="server"
                                    CssClass="btn btn-danger btn-sm"
                                    CommandName="sil"
                                    CommandArgument='<%# Container.DataItemIndex %>'
                                    CausesValidation="false">
                                    Sil
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

            </div>
        </div>
    </div>

    <!-- ================== MODAL (GÜNCELLE) ================== -->
    <div class="modal fade" id="guncelleModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">

                <div class="modal-header bg-warning">
                    <h5 class="modal-title">✏ Rezervasyon Güncelle</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <asp:HiddenField ID="hfId" runat="server" />

                    <div class="row g-3">

                        <div class="col-md-6">
                            <label class="form-label">Ad Soyad</label>
                            <asp:TextBox ID="txtAd" runat="server" CssClass="form-control" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Telefon</label>
                            <asp:TextBox ID="txtTel" runat="server" CssClass="form-control" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Kişi</label>
                            <asp:TextBox ID="txtKisi" runat="server" CssClass="form-control" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Tarih</label>
                            <asp:TextBox ID="txtTarih" runat="server" TextMode="Date" CssClass="form-control" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Saat</label>
                            <asp:TextBox ID="txtSaat" runat="server" TextMode="Time" CssClass="form-control" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Masa</label>
                            <asp:DropDownList ID="ddlMasa" runat="server" CssClass="form-select" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Menü</label>
                            <asp:DropDownList ID="ddlMenu" runat="server"
                                CssClass="form-select"
                                AutoPostBack="true"
                                OnSelectedIndexChanged="ddlMenu_SelectedIndexChanged">
                                <asp:ListItem>Kahvaltı</asp:ListItem>
                                <asp:ListItem>Akşam Yemeği</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Yemek Seçimi</label>
                            <asp:DropDownList ID="ddlYemek" runat="server" CssClass="form-select" />
                        </div>

                    </div>
                </div>

                <div class="modal-footer">
                    <asp:Button ID="btnGuncelleKaydet" runat="server"
                        Text="Güncellemeyi Kaydet"
                        CssClass="btn btn-warning"
                        OnClick="btnGuncelleKaydet_Click" />
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Kapat</button>
                </div>

            </div>
        </div>
    </div>

</form>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
