<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="finalattempt.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Claims Dashboard</title>
    <link href="Styles/site.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container-fluid">
                <a class="navbar-brand" href="Dashboard.aspx">Claims System</a>
                <div>
                    <a class="nav-link d-inline text-white" href="Submit.aspx">Submit Claim</a>
                    <a class="nav-link d-inline text-white" href="MyClaims.aspx">My Claims</a>
                    <a class="nav-link d-inline text-white" href="Pending.aspx">Coordinator View</a>
                    <asp:LinkButton ID="btnLogout" runat="server" CssClass="nav-link d-inline text-white" OnClick="btnLogout_Click">Logout</asp:LinkButton>
                </div>
            </div>
        </nav>

        <!-- Dashboard Content -->
        <div class="container mt-4">
            <h2>Welcome, <asp:Label ID="lblUser" runat="server" Text=""></asp:Label>!</h2>
            <p class="text-muted mb-4">Here’s a quick overview of your claims activity.</p>

            <!-- Dashboard summary cards -->
            <div class="row text-center">
                <div class="col-md-4 mb-3">
                    <div class="card border-info shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title">Total Claims Submitted</h5>
                            <asp:Label ID="lblTotalClaims" runat="server" CssClass="display-6 text-primary"></asp:Label>
                        </div>
                    </div>
                </div>

                <div class="col-md-4 mb-3">
                    <div class="card border-warning shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title">Pending Claims</h5>
                            <asp:Label ID="lblPending" runat="server" CssClass="display-6 text-warning"></asp:Label>
                        </div>
                    </div>
                </div>

                <div class="col-md-4 mb-3">
                    <div class="card border-success shadow-sm">
                        <div class="card-body">
                            <h5 class="card-title">Approved Claims</h5>
                            <asp:Label ID="lblApproved" runat="server" CssClass="display-6 text-success"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Claims Table -->
            <div class="mt-5">
                <h3 class="mb-3">Claims Overview</h3>
                <asp:GridView ID="gvClaims" runat="server" CssClass="table table-striped table-bordered"
                              AutoGenerateColumns="true" GridLines="None">
                </asp:GridView>
            </div>

            <!-- Navigation buttons -->
            <div class="text-center mt-4">
                <a href="Submit.aspx" class="btn btn-primary btn-lg">Submit New Claim</a>
                <a href="MyClaims.aspx" class="btn btn-outline-secondary btn-lg">View My Claims</a>
            </div>
        </div>
    </form>
</body>
</html>


