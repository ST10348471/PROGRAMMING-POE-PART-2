<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Details.aspx.cs" Inherits="finalattempt.Details" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Claim Details</title>
    <link href="Styles/site.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
            <div class="container-fluid">
                <a class="navbar-brand" href="Default.aspx">Claims System</a>
                <div>
                    <a class="nav-link d-inline text-white" href="Default.aspx">Home</a>
                    <a class="nav-link d-inline text-white" href="Submit.aspx">Submit Claim</a>
                    <a class="nav-link d-inline text-white" href="MyClaims.aspx">My Claims</a>
                    <a class="nav-link d-inline text-white fw-bold" href="Pending.aspx">Coordinator View</a>
                </div>
            </div>
        </nav>

        <div class="container">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white">
                    <h4 class="mb-0">Claim Details</h4>
                </div>
                <div class="card-body">
                    <asp:Literal ID="litDetails" runat="server" />

                    <asp:Panel ID="pnlFile" runat="server" Visible="false" CssClass="mt-3">
                        <strong>Attached File: </strong>
                        <asp:HyperLink ID="lnkFile" runat="server" Target="_blank" Text="Download"></asp:HyperLink>
                    </asp:Panel>
                </div>
                <div class="card-footer text-center">
                    <a href="Pending.aspx" class="btn btn-secondary">Back to Pending List</a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>

