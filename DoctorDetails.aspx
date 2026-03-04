<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/MainPage.Master"
    CodeBehind="DoctorDetails.aspx.cs"
    Inherits="AspProject1.DoctorDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .centerPage {
            height: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .box {
            width: 350px;
            padding: 30px;
            border-radius: 15px;
            background: white;
            box-shadow: 0px 0px 15px #ccc;
            text-align: center;
        }

        .box h2 {
            margin-top: 0;
            color: #0078D7;
            margin-bottom: 20px;
        }

        .btn {
            width: 250px;
            padding: 14px;
            margin: 12px 0;
            border: none;
            border-radius: 20px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            color: white;
        }

        .btn:hover {
            transform: scale(1.05);
        }

        .insert { background: #0078D7; }
        .modify { background: #ff9800; }
        .update { background: #28a745; }
        .delete { background: #dc3545; }
        .view   { background: #6f42c1; }
    </style>

    <div class="centerPage">
        <div class="box">
            <h2>Doctor Operactions</h2>

          
            <asp:Button ID="btnInsert" runat="server" Text="Add Doctors Details"
                CssClass="btn insert" OnClick="btnInsert_Click" />

            
            <asp:Button ID="btnModify" runat="server" Text="View & Modify Doctors Details"
                CssClass="btn modify" OnClick="btnModify_Click"/>

           
            <%/* <asp:Button ID="btnUpdate" runat="server" Text="Update"
                CssClass="btn update" OnClick="btnUpdate_Click" />

            
            <asp:Button ID="btnDelete" runat="server" Text="Delete"
                CssClass="btn delete" OnClick="btnDelete_Click" />

            
            <asp:Button ID="btnView" runat="server" Text="View"
                CssClass="btn view" OnClick="btnView_Click" /> */ %>
        </div>
    </div>

</asp:Content>
