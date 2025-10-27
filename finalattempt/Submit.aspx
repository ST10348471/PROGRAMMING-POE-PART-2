<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Submit.aspx.cs" Inherits="finalattempt.Submit" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Submit Claim</title>
    <link href="Styles/site.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server" enctype="multipart/form-data">

        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
            <div class="container-fluid">
                <a class="navbar-brand" href="Default.aspx">Claims System</a>
                <div>
                    <a class="nav-link d-inline text-white" href="Default.aspx">Home</a>
                    <a class="nav-link d-inline text-white fw-bold" href="Submit.aspx">Submit Claim</a>
                    <a class="nav-link d-inline text-white" href="MyClaims.aspx">My Claims</a>
                    <a class="nav-link d-inline text-white" href="Pending.aspx">Coordinator View</a>
                </div>
            </div>
        </nav>

        <!-- Claim Form -->
        <div class="container">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white">
                    <h4 class="mb-0">Submit Claim</h4>
                </div>
                <div class="card-body">

                    <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>

                    <div class="mb-3">
                        <label for="txtName" class="form-label">Lecturer Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                            ErrorMessage="Lecturer name is required." CssClass="text-danger" />
                    </div>

                    <div class="mb-3">
                        <label for="txtHours" class="form-label">Hours Worked</label>
                        <asp:TextBox ID="txtHours" runat="server" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvHours" runat="server" ControlToValidate="txtHours"
                            ErrorMessage="Hours worked are required." CssClass="text-danger" />
                    </div>

                    <div class="mb-3">
                        <label for="txtRate" class="form-label">Hourly Rate (R)</label>
                        <asp:TextBox ID="txtRate" runat="server" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvRate" runat="server" ControlToValidate="txtRate"
                            ErrorMessage="Hourly rate is required." CssClass="text-danger" />
                    </div>

                    <div class="mb-3">
                        <label for="txtNotes" class="form-label">Notes</label>
                        <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
                    </div>

                    <div class="mb-3">
                        <label for="fuUpload" class="form-label">Upload Supporting Document (.pdf, .docx, .xlsx) - Optional</label>
                        <asp:FileUpload ID="fuUpload" runat="server" CssClass="form-control" />
                    </div>

                    <asp:Button ID="btnSubmit" runat="server" Text="Submit Claim"
                        CssClass="btn btn-primary" OnClick="btnSubmit_Click" />

                </div>
            </div>
        </div>

    </form>
</body>
</html>

