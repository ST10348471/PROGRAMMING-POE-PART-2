<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Pending.aspx.cs" Inherits="finalattempt.Pending" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pending Claims</title>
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

        <!-- Page Content -->
        <div class="container">
            <h2 class="mb-4">Pending Claims (Coordinator / Manager)</h2>

            <asp:Label ID="lblMsg" runat="server" CssClass="fw-bold mb-3 d-block"></asp:Label>

            <asp:GridView ID="gvPending" runat="server" AutoGenerateColumns="false"
                CssClass="table table-striped table-bordered text-center align-middle"
                EmptyDataText="No pending claims found.">

                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" />
                    <asp:BoundField DataField="LecturerName" HeaderText="Lecturer" />
                    <asp:BoundField DataField="HoursWorked" HeaderText="Hours" />
                    <asp:BoundField DataField="Total" HeaderText="Total" DataFormatString="{0:C}" />

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <a href='<%# "Details.aspx?id=" + Eval("Id") %>' class="btn btn-sm btn-info me-1">Details</a>
                            <asp:Button runat="server" Text="Approve" CssClass="btn btn-sm btn-success me-1"
                                CommandArgument='<%# Eval("Id") %>' OnCommand="Approve_Command" />
                            <asp:Button runat="server" Text="Reject" CssClass="btn btn-sm btn-danger"
                                CommandArgument='<%# Eval("Id") %>' OnCommand="Reject_Command" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>

