<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="RestaurantApp.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Girişi</title>
    <style>
        body {
            font-family: Arial;
            background: #f5f5f5;
        }
        .login-box {
            width: 350px;
            margin: 100px auto;
            background: white;
            padding: 25px;
            border-radius: 6px;
            box-shadow: 0 0 10px rgba(0,0,0,.1);
        }
        .login-box h2 {
            text-align: center;
        }
        .login-box input {
            width: 100%;
            padding: 8px;
            margin: 6px 0;
        }
        .btn {
            width: 100%;
            padding: 10px;
            background: #007bff;
            color: white;
            border: none;
            cursor: pointer;
        }
        .msg {
            display: block;
            margin-top: 10px;
            text-align: center;
        }
    </style>
</head>
<body>
<form id="form1" runat="server">

    <div class="login-box">
        <h2>Admin Girişi</h2>

        <asp:Label runat="server" Text="Kullanıcı Adı"></asp:Label>
        <asp:TextBox ID="txtKullanici" runat="server"></asp:TextBox>

        <asp:Label runat="server" Text="Şifre"></asp:Label>
        <asp:TextBox ID="txtSifre" runat="server" TextMode="Password"></asp:TextBox>

        <asp:Button ID="btnGiris" runat="server"
            Text="Giriş Yap"
            CssClass="btn"
            OnClick="btnGiris_Click" />

        <asp:Label ID="lblMesaj" runat="server" CssClass="msg"></asp:Label>
    </div>

</form>
</body>
</html>
<!-- first commit -->
