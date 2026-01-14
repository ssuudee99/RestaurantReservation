<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Rezervasyon.aspx.cs" Inherits="RestaurantApp.Rezervasyon" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Rezervasyon</title>
    <style>
        body { font-family: Arial; background:#f5f5f5; }
        .kutu {
            width:400px;
            margin:50px auto;
            padding:20px;
            background:white;
            border-radius:6px;
            box-shadow:0 0 10px rgba(0,0,0,.1);
        }
        .kutu h2 { text-align:center; }
        .kutu input, .kutu select {
            width:100%;
            padding:8px;
            margin:6px 0;
        }
        .btn {
            background:#28a745;
            color:white;
            border:none;
            padding:10px;
            width:100%;
            cursor:pointer;
        }
    </style>
</head>
<body>
<form id="form1" runat="server">

    <div class="kutu">
        <h2>Rezervasyon Formu</h2>

        <asp:TextBox ID="txtAdSoyad" runat="server" Placeholder="Ad Soyad"></asp:TextBox>

        <asp:TextBox ID="txtTelefon" runat="server" Placeholder="Telefon"></asp:TextBox>

        <asp:TextBox ID="txtKisiSayisi" runat="server" Placeholder="Kişi Sayısı"></asp:TextBox>

        <label>Tarih</label>
        <asp:TextBox ID="txtTarih" runat="server" TextMode="Date"></asp:TextBox>

        <label>Saat</label>
        <asp:TextBox ID="txtSaat" runat="server" TextMode="Time"></asp:TextBox>

        <label>Menü Seçimi</label>
        <asp:DropDownList ID="ddlMenu" runat="server">
            <asp:ListItem Text="Kahvaltı" Value="Kahvaltı"></asp:ListItem>
            <asp:ListItem Text="Akşam Yemeği" Value="Akşam Yemeği"></asp:ListItem>
        </asp:DropDownList>

        <asp:Button ID="btnKaydet" runat="server"
            Text="Rezervasyon Yap"
            CssClass="btn"
            OnClick="btnKaydet_Click" />

        <br /><br />
        <asp:Label ID="lblMesaj" runat="server"></asp:Label>
    </div>

</form>
</body>
</html>
