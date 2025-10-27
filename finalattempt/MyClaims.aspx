<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyClaims.aspx.cs" Inherits="finalattempt.MyClaims" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Claims</title>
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
                    <a class="nav-link d-inline text-white fw-bold" href="MyClaims.aspx">My Claims</a>
                    <a class="nav-link d-inline text-white" href="Pending.aspx">Coordinator View</a>
                </div>
            </div>
        </nav>

        <!-- Main Content -->
        <div class="container">
            <h2 class="mb-4">My Claims</h2>

            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>

            <asp:GridView ID="gvClaims" runat="server" AutoGenerateColumns="false"
                CssClass="table table-striped table-bordered text-center align-middle" 
                EmptyDataText="No claims found.">

                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" />
                    <asp:BoundField DataField="LecturerName" HeaderText="Lecturer" />
                    <asp:BoundField DataField="HoursWorked" HeaderText="Hours" />
                    <asp:BoundField DataField="HourlyRate" HeaderText="Rate" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="Total" HeaderText="Total" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="Status" HeaderText="Status" />
                    <asp:TemplateField HeaderText="File">
                        <ItemTemplate>
                            <asp:HyperLink 
                                ID="lnkFile" 
                                runat="server" 
                                NavigateUrl='<%# Eval("UploadedFileName", "Uploads/{0}") %>' 
                                Text="Download" 
                                Target="_blank"
                                Visible='<%# Eval("UploadedFileName") != null && Eval("UploadedFileName").ToString() != "" %>'>
                            </asp:HyperLink>
                            <asp:Label ID="lblNoFile" runat="server" Text="-" 
                                       Visible='<%# Eval("UploadedFileName") == null || Eval("UploadedFileName").ToString() == "" %>'>
                            </asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

            </asp:GridView>
        </div>

    </form>
</body>
</html>

