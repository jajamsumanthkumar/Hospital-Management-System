 <%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/LoginMasterPage.Master"
    CodeBehind="LoginPage.aspx.cs"
    Inherits="AspProject1.LoginPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


    <div class="page">
        <div class="loginCard">

            <h1 class="title">Login</h1>

            <div class="formGroup">
                <label class="lbl">User Id</label>
                <asp:TextBox ID="tbuserid" runat="server" CssClass="txtBox"
                    placeholder="Enter User Id"></asp:TextBox>
            </div>

            <div class="formGroup">
                <label class="lbl">Password</label>
                <asp:TextBox ID="tbPasword" runat="server" CssClass="txtBox"
                    TextMode="Password" placeholder="Password"></asp:TextBox>
            </div>

            <asp:Button ID="btnsubmit" runat="server" Text="Login"
                CssClass="btnLogin" OnClick="btnsubmit_Click" />

        </div>
    </div>

</asp:Content>
