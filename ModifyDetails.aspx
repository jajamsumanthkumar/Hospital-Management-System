<%@ Page Language="C#" AutoEventWireup="true"
    MasterPageFile="~/MainPage.Master"
    CodeBehind="ModifyDetails.aspx.cs"
    Inherits="AspProject1.ModifyDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .container {
        width: 95%;
        max-width: 1000px;
        margin: 30px auto;
        background: white;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 0 15px #ccc;
    }

    h2 {
        text-align: center;
        color: #0078D7;
        margin-bottom: 20px;
    }

    .searchRow {
        text-align: center;
        margin-bottom: 15px;
    }

    .txtBox {
        padding: 7px;
        width: 220px;
        border-radius: 5px;
        border: 1px solid #aaa;
    }

    .btn {
        padding: 7px 14px;
        margin-left: 5px;
        border-radius: 20px;
        border: none;
        font-weight: bold;
        color: white;
        cursor: pointer;
        transition: 0.3s;
    }

    .btnSearch { background: #0078D7; }
    .btnAll { background: #6f42c1; }

    .btn:hover { transform: scale(1.05); opacity: 0.9; }

    .btnBackSmall {
        background: #444;
        color: white;
        border: none;
        padding: 5px 12px;
        font-size: 12px;
        border-radius: 12px;
        cursor: pointer;
        font-weight: 600;
        transition: 0.3s;
        margin-top: 12px;
    }

    .btnBackSmall:hover { background: black; transform: scale(1.05); }

    .gvstyle {
        width: 100%;
        border-collapse: collapse;
        font-size: 14px;
        margin-top: 15px;
    }

    .gvstyle th {
        background: #0078D7;
        color: white;
        padding: 10px;
        text-align: center;
    }

    .gvstyle td {
        padding: 8px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    .gvstyle tr:nth-child(even) { background-color: #f2f2f2; }
    .gvstyle tr:hover { background-color: #e6f2ff; }

    .gridBtn {
        padding: 5px 12px;
        border-radius: 15px;
        border: none;
        font-size: 12px;
        font-weight: bold;
        color: white !important;
        text-decoration: none;
        margin: 2px;
        display: inline-block;
        transition: 0.3s;
    }

    .editBtn { background: #17a2b8; }
    .deleteBtn { background: #dc3545; }
    .updateBtn { background: #28a745; }
    .cancelBtn { background: #6c757d; }

    .gridBtn:hover { transform: scale(1.08); opacity: 0.9; }
</style>

<div class="container">
    <h2>View & Modify Doctor Details</h2>

    <asp:Panel ID="pnlSearch" runat="server" DefaultButton="btnSearch">
        <div class="searchRow">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="txtBox"
                Placeholder="Enter Doctor ID or Name" />

            <asp:Button ID="btnSearch" runat="server" Text="Search"
                CssClass="btn btnSearch" OnClick="btnSearch_Click" />

            <asp:Button ID="btnViewAll" runat="server" Text="View All"
                CssClass="btn btnAll" OnClick="btnViewAll_Click" />
        </div>
    </asp:Panel>

    <!-- Message Label -->
    <asp:Label ID="lblMessage" runat="server"
        ForeColor="Red" Font-Bold="true"
        Style="display:block; text-align:center; margin-bottom:10px;" />

    <asp:GridView ID="gvdoctor" runat="server" CssClass="gvstyle"
        Visible="false"
        AutoGenerateColumns="false"
        DataKeyNames="Did"
        OnRowCancelingEdit="gvdoctor_RowCancelingEdit"
        OnRowDeleting="gvdoctor_RowDeleting"
        OnRowEditing="gvdoctor_RowEditing"
        OnRowUpdating="gvdoctor_RowUpdating">

        <Columns>
            <asp:TemplateField HeaderText="ID">
                <ItemTemplate><asp:Label ID="lbDid" runat="server" Text='<%#Eval("Did") %>' /></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="tbDid" runat="server" Enabled="false" Text='<%#Eval("Did") %>' /></EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Name">
                <ItemTemplate><asp:Label ID="lbDName" runat="server" Text='<%#Eval("Name") %>' /></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="tbDName" runat="server" Text='<%#Eval("Name") %>' /></EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Qualification">
                <ItemTemplate><asp:Label ID="lbQualification" runat="server" Text='<%#Eval("Qualf") %>' /></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="tbQualification" runat="server" Text='<%#Eval("Qualf") %>' /></EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Experience">
                <ItemTemplate><asp:Label ID="lbExperience" runat="server" Text='<%#Eval("Exp") %>' /></ItemTemplate>
                <EditItemTemplate><asp:TextBox ID="tbExperience" runat="server" Text='<%#Eval("Exp") %>' /></EditItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="gridBtn editBtn" Text="Edit" />
                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="gridBtn deleteBtn"
                        Text="Delete" OnClientClick="return confirm('Are you sure you want to delete this doctor?');" />
                </ItemTemplate> 
                <EditItemTemplate>
                    <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="gridBtn updateBtn" Text="Update" />
                    <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="gridBtn cancelBtn" Text="Cancel" />
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <asp:Button ID="btnBack" runat="server" Text="⬅ Back"
        CssClass="btnBackSmall"
        OnClick="btnBack_Click" />
</div>

</asp:Content>
