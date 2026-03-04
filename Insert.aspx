<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/MainPage.Master"
    CodeBehind="Insert.aspx.cs"
    Inherits="AspProject1.Insert" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    html, body, form {
        height: 100%;
        margin: 0;
        padding: 0;
        overflow: hidden;
    }

    .pageWrapper {
        height: 100%;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .formBox {
        width: 400px;
        max-width: 95%;
        background: white;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 0 15px #ccc;
    }

    .formBox h2 {
        text-align: center;
        color: #0078D7;
        margin-bottom: 20px;
    }

    .label {
        font-weight: bold;
        display: block;
        margin-top: 12px;
        margin-bottom: 5px;
    }

    .txtBox {
        width: 100%;
        padding: 8px;
        border-radius: 6px;
        border: 1px solid #aaa;
        box-sizing: border-box;
    }

    .btnSubmit {
        width: 100%;
        padding: 12px;
        margin-top: 20px;
        background: #0078D7;
        color: white;
        border: none;
        border-radius: 25px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
    }

    .btnBackSmall {
        background: #444;
        color: white;
        border: none;
        padding: 6px 14px;
        font-size: 13px;
        border-radius: 14px;
        cursor: pointer;
        font-weight: 600;
        margin-top: 15px;
    }

    .error {
        color: red;
        font-size: 12px;
        display: block;
    }
    .messageLabel {
        display: block;
        margin-top: 10px;
        font-weight: bold;
        text-align: center;
    }
    .success {
        color: green;
    }
    .errorMsg {
        color: red;
    }

</style>

<div class="pageWrapper">
    <div class="formBox">
        <h2>Create Doctor Details</h2>

        <asp:ValidationSummary ID="ValidationSummary1" runat="server"
            ForeColor="Red" HeaderText="Please fix the following:" />

       
        <asp:Panel ID="pnlInsert" runat="server" DefaultButton="btnSave">

            <label class="label">Doctor ID</label>
            <asp:TextBox ID="txtId" runat="server" CssClass="txtBox" placeholder="Enter Doctor ID" />
            <!--validation-->
            <asp:RequiredFieldValidator ControlToValidate="txtId" runat="server"
                ErrorMessage="ID required" CssClass="error" Display="Dynamic" />
            <asp:RegularExpressionValidator ControlToValidate="txtId" runat="server"
                ValidationExpression="^\d+$" ErrorMessage="Numbers only" CssClass="error" />

            <label class="label">Doctor Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="txtBox" placeholder="Enter Doctor Name" />
            <!--validation-->
            <asp:RequiredFieldValidator ControlToValidate="txtName" runat="server"
                ErrorMessage="Name required" CssClass="error" Display="Dynamic" />
            <asp:RegularExpressionValidator ControlToValidate="txtName" runat="server"
                ValidationExpression="^[a-zA-Z\s]+$" ErrorMessage="Only alphabets allowed" CssClass="error" />

            <label class="label">Qualification</label>
            <asp:TextBox ID="txtQualification" runat="server" CssClass="txtBox" placeholder="Enter Qualification" />
            <!--validation-->
            <asp:RequiredFieldValidator ControlToValidate="txtQualification" runat="server"
                ErrorMessage="Qualification required" CssClass="error" Display="Dynamic" ></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ControlToValidate="txtQualification" runat="server"
            ValidationExpression="^[a-zA-Z\s]+$" ErrorMessage="Only alphabets allowed" CssClass="error" />

            <label class="label">Experience (Years)</label>
            <asp:TextBox ID="txtExperience" runat="server" CssClass="txtBox" placeholder="Enter Experience" />
            <!--validation-->
            <asp:RequiredFieldValidator ControlToValidate="txtExperience" runat="server"
                ErrorMessage="Experience required" CssClass="error" Display="Dynamic" />
            <asp:RegularExpressionValidator ControlToValidate="txtExperience" runat="server"
                ValidationExpression="^\d+$" ErrorMessage="Numbers only" CssClass="error" />

            <asp:Button ID="btnSave" runat="server" Text="Save Details"
                CssClass="btnSubmit" OnClick="btnSave_Click" />

          <asp:Label ID="lblMessage" runat="server" CssClass="messageLabel" />
            <asp:Button ID="btnBack" runat="server" Text="⬅ Back"
                CssClass="btnBackSmall"
                CausesValidation="false"
                OnClick="btnBack_Click" />

        </asp:Panel>
    </div>
</div>

</asp:Content>
