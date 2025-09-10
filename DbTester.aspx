<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DbTester.aspx.cs" Inherits="DbTester" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>Database Tester</title>
    <style>
        body { font-family: Segoe UI, Arial, sans-serif; margin: 20px; }
        .status { margin-bottom: 10px; color: #333; }
        .results { white-space: pre-wrap; background:#f9f9f9; padding:10px; border:1px solid #ddd; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Database Tester</h2>
        <div class="status">
            <asp:Label ID="lblStatus" runat="server" Text="Ready"></asp:Label>
        </div>

            <asp:Button ID="btnCreateTable" runat="server" Text="Create Table" OnClick="btnCreateTable_Click" />
        &nbsp;
        <asp:Button ID="btnInsert" runat="server" Text="Insert Row" OnClick="btnInsert_Click" />
        &nbsp;
            <asp:Button ID="btnQuery" runat="server" Text="Query Rows" OnClick="btnQuery_Click" />
        &nbsp;
            <asp:Button ID="btnDelete" runat="server" Text="Delete Rows" OnClick="btnDelete_Click" />
            &nbsp;
            <asp:Button ID="btnCheckConnection" runat="server" Text="Check Connection" OnClick="btnCheckConnection_Click" />

        <br /><br />
        <asp:Literal ID="litResults" runat="server" EnableViewState="false"></asp:Literal>

        <p style="color:gray; font-size:smaller;">WARNING: This page contains plaintext DB credentials and executes SQL directly. Use only in a trusted test environment.</p>
    </form>
</body>
</html>
