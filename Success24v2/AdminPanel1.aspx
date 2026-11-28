<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="AdminPanel1.aspx.cs" Inherits="Success24v2.AdminPanel1" %>
<asp:Content ID="HeadContent" ContentPlaceHolderID="Head" runat="server">
    <style>
        .dashboard-container {
            padding: 20px;
        }

        .dashboard-heading {
            font-size: 26px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 20px;
        }

        .filter-panel {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            align-items: end;
            background: #fff;
            padding: 18px;
            border-radius: 12px;
            margin-bottom: 22px;
            box-shadow: 0 2px 10px rgba(0,0,0,.05);
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
            min-width: 180px;
        }

        .filter-group label {
            font-size: 13px;
            font-weight: 600;
            color: #475569;
        }

        .filter-control {
            height: 40px;
            padding: 7px 10px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            min-width: 180px;
            background: #fff;
        }

        .btn-search, .btn-export {
            border: 0;
            border-radius: 7px;
            padding: 10px 20px;
            color: #fff;
            background: #f97316;
            font-weight: 600;
            cursor: pointer;
            height: 40px;
        }

        .btn-search:hover, .btn-export:hover {
            background: #ea580c;
            color: #fff;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 16px;
            margin-bottom: 25px;
        }

        a.stat-card {
            display: block;
            text-decoration: none !important;
            color: inherit !important;
            background: #fff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,.06);
            border: 1px solid #f1f5f9;
            transition: .2s ease;
        }

        a.stat-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 7px 18px rgba(0,0,0,.10);
        }

        .stat-title {
            font-size: 14px;
            color: #64748b;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .stat-number {
            font-size: 28px;
            font-weight: 700;
            color: #0f172a;
        }

        .section-panel {
            background: #fff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,.05);
            margin-bottom: 24px;
        }

        .section-heading {
            font-size: 19px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 15px;
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        .dashboard-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
        }

        .dashboard-table th {
            background: #fff7ed;
            color: #9a3412;
            padding: 12px;
            text-align: left;
            white-space: nowrap;
            border: 1px solid #fed7aa;
        }

        .dashboard-table td {
            padding: 11px 12px;
            border: 1px solid #e2e8f0;
            color: #334155;
        }

        .dashboard-table tr:nth-child(even) {
            background: #f8fafc;
        }

        .details-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 15px;
        }

        .details-count {
            color: #64748b;
            font-size: 13px;
            margin-top: 4px;
        }

        @media(max-width: 600px) {
            .dashboard-container {
                padding: 12px;
            }

            .filter-group, .filter-control {
                width: 100%;
            }

            .btn-search {
                width: 100%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="dashboard-container">

        <h2 class="dashboard-heading">Admin Dashboard</h2>

        <!-- Filters -->
        <div class="filter-panel">

            <div class="filter-group">
                <label>Caller</label>
                <asp:DropDownList ID="ddlCaller" runat="server"
                    CssClass="filter-control"
                    AutoPostBack="true"
                    OnSelectedIndexChanged="ddlCaller_SelectedIndexChanged">
                </asp:DropDownList>
            </div>

            <div class="filter-group">
                <label>Report Type</label>
                <asp:DropDownList ID="ddlReportType" runat="server"
                    CssClass="filter-control"
                    AutoPostBack="true"
                    OnSelectedIndexChanged="ddlReportType_SelectedIndexChanged">
                    <asp:ListItem Text="All Dates" Value="All" />
                    <asp:ListItem Text="Specific Date" Value="Date" />
                </asp:DropDownList>
            </div>

            <div class="filter-group">
                <label>Report Date</label>
                <asp:TextBox ID="txtReportDate" runat="server"
                    CssClass="filter-control" TextMode="Date">
                </asp:TextBox>
            </div>

            <div class="filter-group">
                <label>Course</label>
               <asp:DropDownList
                    ID="ddlCourse"
                    runat="server"
                    CssClass="filter-control">

                    <asp:ListItem Value="" Text="Select Course"></asp:ListItem>
                    <asp:ListItem Value="Data Engineer" Text="Data Engineer"></asp:ListItem>
                    <asp:ListItem Value="Data Scientist" Text="Data Scientist"></asp:ListItem>
                    <asp:ListItem Value="Cyber Security" Text="Cyber Security"></asp:ListItem>
                    <asp:ListItem Value="Cloud Computing" Text="Cloud Computing"></asp:ListItem>
                    <asp:ListItem Value="DevOps Engineer" Text="DevOps Engineer"></asp:ListItem>
                    <asp:ListItem Value="Software Test Engineer" Text="Software Testing"></asp:ListItem>

                </asp:DropDownList>
            </div>
                 <div class="filter-group">
                <label>Batch No</label>
               <asp:DropDownList
                    ID="ddlBatchNo"
                    runat="server"
                    CssClass="filter-control">

                    <asp:ListItem Value="" Text="Select Batch No"></asp:ListItem>
                    <asp:ListItem Value="109" Text="109"></asp:ListItem>
                    <asp:ListItem Value="118" Text="118"></asp:ListItem>
                    <asp:ListItem Value="127" Text="127"></asp:ListItem>
                    <asp:ListItem Value="136" Text="136"></asp:ListItem>
                   
                </asp:DropDownList>
            </div>

            <div class="filter-group">
                <label>&nbsp;</label>
                <asp:Button ID="btnFilter" runat="server"
                    Text="Search"
                    CssClass="btn-search"
                    OnClick="btnFilter_Click" />
            </div>

        </div>

        <!-- Dashboard Cards -->
        <div class="stats-grid">

            <asp:LinkButton ID="cardTotal" runat="server" CssClass="stat-card"
                CommandArgument="All" OnCommand="Card_Command">
                <div class="stat-title">Total Leads</div>
                <div class="stat-number">
                    <asp:Label ID="lblTotal" runat="server" Text="0" />
                </div>
            </asp:LinkButton>

            <asp:LinkButton ID="cardAssigned" runat="server" CssClass="stat-card"
                CommandArgument="Assigned" OnCommand="Card_Command">
                <div class="stat-title">Assigned</div>
                <div class="stat-number">
                    <asp:Label ID="lblAssigned" runat="server" Text="0" />
                </div>
            </asp:LinkButton>

            <asp:LinkButton ID="cardFollowUp" runat="server" CssClass="stat-card"
                CommandArgument="Follow Up" OnCommand="Card_Command">
                <div class="stat-title">Follow Up</div>
                <div class="stat-number">
                    <asp:Label ID="lblFollowUp" runat="server" Text="0" />
                </div>
            </asp:LinkButton>

            <asp:LinkButton ID="cardWorking" runat="server" CssClass="stat-card"
                CommandArgument="Working" OnCommand="Card_Command">
                <div class="stat-title">Working</div>
                <div class="stat-number">
                    <asp:Label ID="lblWorking" runat="server" Text="0" />
                </div>
            </asp:LinkButton>

            <asp:LinkButton ID="cardInterested" runat="server" CssClass="stat-card"
                CommandArgument="Interested" OnCommand="Card_Command">
                <div class="stat-title">Interested</div>
                <div class="stat-number">
                    <asp:Label ID="lblInterested" runat="server" Text="0" />
                </div>
            </asp:LinkButton>

            <asp:LinkButton ID="cardNotInterested" runat="server" CssClass="stat-card"
                CommandArgument="Not Interested" OnCommand="Card_Command">
                <div class="stat-title">Not Interested</div>
                <div class="stat-number">
                    <asp:Label ID="lblNotInterested" runat="server" Text="0" />
                </div>
            </asp:LinkButton>

            <asp:LinkButton ID="cardConverted" runat="server" CssClass="stat-card"
                CommandArgument="Converted" OnCommand="Card_Command">
                <div class="stat-title">Converted</div>
                <div class="stat-number">
                    <asp:Label ID="lblConverted" runat="server" Text="0" />
                </div>
            </asp:LinkButton>

            <asp:LinkButton ID="cardStudents" runat="server" CssClass="stat-card"
                CommandArgument="Students" OnCommand="Card_Command">
                <div class="stat-title">Registered Students</div>
                <div class="stat-number">
                    <asp:Label ID="lblStudents" runat="server" Text="0" />
                </div>
            </asp:LinkButton>

        </div>

        <!-- Caller Summary -->
        <div class="section-panel">
            <div class="section-heading">Caller Performance</div>

            <div class="table-responsive">
                <asp:GridView ID="gvCallerSummary" runat="server"
                    AutoGenerateColumns="true"
                    CssClass="dashboard-table"
                    EmptyDataText="No caller records found."
                    GridLines="None">
                </asp:GridView>
            </div>
        </div>

        <!-- Selected Card Details -->
        <div class="section-panel">

            <div class="details-header">
                <div>
                    <div class="section-heading" style="margin-bottom:0;">
                        <asp:Label ID="lblDetailsHeading" runat="server"
                            Text="Lead Details" />
                    </div>
                    <div class="details-count">
                        <asp:Label ID="lblDetailsCount" runat="server" Text="0 records" />
                    </div>
                </div>

                <asp:Button ID="btnExportCSV" runat="server"
                    Text="Export CSV"
                    CssClass="btn-export"
                    OnClick="btnExportCSV_Click" />
            </div>

            <div class="table-responsive">
                <asp:GridView ID="gvDetails" runat="server"
                    AutoGenerateColumns="true"
                    CssClass="dashboard-table"
                    EmptyDataText="No records found."
                    GridLines="None">
                </asp:GridView>
            </div>

        </div>

    </div>

</asp:Content>