
using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Success24v2
{
    public partial class AdminPanel1 : System.Web.UI.Page
    {
        // ----------------------------------------------------
        // SELECTED DASHBOARD CARD
        // ----------------------------------------------------

        private string SelectedCard
        {
            get
            {
                return ViewState["SelectedCard"] == null
                    ? "All"
                    : ViewState["SelectedCard"].ToString();
            }
            set
            {
                ViewState["SelectedCard"] = value;
            }
        }

        // ----------------------------------------------------
        // PAGE LOAD
        // ----------------------------------------------------

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null ||
                Session["Role"] == null ||
                Session["Role"].ToString().Trim().ToLower() != "admin")
            {
                Response.Redirect("~/AdminLogin.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                SelectedCard = "All";

                LoadCallers();

                LoadDashboard();

                LoadDetails();
            }
        }

        // ----------------------------------------------------
        // DATABASE HELPER USING YOUR UTILITY CLASS
        // ----------------------------------------------------

        private DataTable GetDataTable(
            string query,
            params SqlParameter[] parameters)
        {
            return Utility._GetDataTable24(query, parameters);
        }

        private int GetInt(object value)
        {
            if (value == null || value == DBNull.Value)
                return 0;

            int result;

            return int.TryParse(value.ToString(), out result)
                ? result
                : 0;
        }

        // ----------------------------------------------------
        // LOAD CALLERS
        // ----------------------------------------------------

        private void LoadCallers()
        {
            string query = @"
                SELECT ID, Name
                FROM dbo.Members
                WHERE Role = 'Caller'
                ORDER BY Name";

            DataTable dt = GetDataTable(query);

            ddlCaller.Items.Clear();

            ddlCaller.Items.Add(
                new ListItem("All Callers", "0")
            );

            foreach (DataRow row in dt.Rows)
            {
                ddlCaller.Items.Add(
                    new ListItem(
                        Convert.ToString(row["Name"]),
                        Convert.ToString(row["ID"])
                    )
                );
            }

            ddlCaller.SelectedValue = "0";
        }

        // ----------------------------------------------------
        // GET FILTER VALUES
        // ----------------------------------------------------

        private int GetSelectedCaller()
        {
            int callerId;

            if (int.TryParse(
                ddlCaller.SelectedValue,
                out callerId))
            {
                return callerId;
            }

            return 0;
        }

        private string GetSelectedCourse()
        {
            string course = ddlCourse.SelectedValue;

            if (string.IsNullOrWhiteSpace(course))
                return "All";

            return course.Trim();
        }

        private string GetSelectedBatchNo()
        {
            string batchNo = ddlBatchNo.SelectedValue;

            if (string.IsNullOrWhiteSpace(batchNo))
                return "All";

            return batchNo.Trim();
        }

        private bool IsDateFilterEnabled()
        {
            return ddlReportType.SelectedValue == "Date";
        }

        private DateTime GetSelectedDate()
        {
            DateTime selectedDate;

            if (!DateTime.TryParseExact(
                txtReportDate.Text,
                "yyyy-MM-dd",
                CultureInfo.InvariantCulture,
                DateTimeStyles.None,
                out selectedDate))
            {
                throw new Exception(
                    "Please select a valid report date."
                );
            }

            return selectedDate.Date;
        }

        // ----------------------------------------------------
        // COMMON LEAD FILTER PARAMETERS
        // ----------------------------------------------------

        private SqlParameter[] GetLeadFilterParameters()
        {
            DateTime reportDate = DateTime.MinValue;

            if (IsDateFilterEnabled())
            {
                reportDate = GetSelectedDate();
            }

            return new SqlParameter[]
            {
                new SqlParameter("@CallerID", SqlDbType.Int)
                {
                    Value = GetSelectedCaller()
                },

                new SqlParameter("@Course", SqlDbType.NVarChar, 250)
                {
                    Value = GetSelectedCourse()
                },

                new SqlParameter("@UseDate", SqlDbType.Bit)
                {
                    Value = IsDateFilterEnabled()
                },

                new SqlParameter("@ReportDate", SqlDbType.Date)
                {
                    Value = reportDate == DateTime.MinValue
                        ? (object)DBNull.Value
                        : reportDate
                }
            };
        }

        // ----------------------------------------------------
        // COMMON LEAD QUERY
        // ----------------------------------------------------

        private string GetLeadBaseQuery()
        {
            return @"
                SELECT
                    ROW_NUMBER() OVER (ORDER BY LA.AssignedOn DESC, L.ID DESC) AS [S.No.],
                    L.Name,
                    L.Email,
                    L.Phone,
                    L.Qualification,
                    L.Stream AS Course,
                    L.PassingYear,
                    L.Status,
                    M.Name AS CallerName,
                    LA.AssignedOn,
                    LA.AssignedTo

                FROM dbo.Leads L

                OUTER APPLY
                (
                    SELECT TOP 1
                        A.AssignedTo,
                        A.AssignedOn

                    FROM dbo.LeadAssignment A

                    WHERE A.LeadID = L.ID
                      AND A.IsActive = 1

                    ORDER BY A.AssignedOn DESC

                ) LA

                LEFT JOIN dbo.Members M
                    ON M.ID = LA.AssignedTo

                WHERE

                    (@CallerID = 0 OR LA.AssignedTo = @CallerID)

                    AND
                    (
                        @Course = 'All'
                        OR L.Stream = @Course
                    )

                    AND
                    (
                        @UseDate = 0
                        OR
                        (
                            LA.AssignedOn >= @ReportDate
                            AND LA.AssignedOn < DATEADD(DAY, 1, @ReportDate)
                        )
                    )";
        }

        // ----------------------------------------------------
        // LOAD COMPLETE DASHBOARD
        // ----------------------------------------------------

        private void LoadDashboard()
        {
            LoadDashboardStatistics();

            LoadStudentCount();

            LoadCallerSummary();
        }

        // ----------------------------------------------------
        // DASHBOARD STATISTICS
        // ----------------------------------------------------

        private void LoadDashboardStatistics()
        {
            string query = @"
                SELECT
                    COUNT(*) AS TotalLeads,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Assigned'
                        THEN 1 ELSE 0
                    END) AS AssignedCount,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Follow Up'
                        THEN 1 ELSE 0
                    END) AS FollowUpCount,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Working'
                        THEN 1 ELSE 0
                    END) AS WorkingCount,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Interested'
                        THEN 1 ELSE 0
                    END) AS InterestedCount,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Not Interested'
                        THEN 1 ELSE 0
                    END) AS NotInterestedCount,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Converted'
                        THEN 1 ELSE 0
                    END) AS ConvertedCount

                FROM dbo.Leads L

                OUTER APPLY
                (
                    SELECT TOP 1
                        A.AssignedTo,
                        A.AssignedOn

                    FROM dbo.LeadAssignment A

                    WHERE A.LeadID = L.ID
                      AND A.IsActive = 1

                    ORDER BY A.AssignedOn DESC

                ) LA

                WHERE

                    (@CallerID = 0 OR LA.AssignedTo = @CallerID)

                    AND
                    (
                        @Course = 'All'
                        OR L.Stream = @Course
                    )

                    AND
                    (
                        @UseDate = 0
                        OR
                        (
                            LA.AssignedOn >= @ReportDate
                            AND LA.AssignedOn < DATEADD(DAY, 1, @ReportDate)
                        )
                    )";

            DataTable dt = GetDataTable(
                query,
                GetLeadFilterParameters()
            );

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];

                lblTotal.Text =
                    GetInt(row["TotalLeads"]).ToString();

                lblAssigned.Text =
                    GetInt(row["AssignedCount"]).ToString();

                lblFollowUp.Text =
                    GetInt(row["FollowUpCount"]).ToString();

                lblWorking.Text =
                    GetInt(row["WorkingCount"]).ToString();

                lblInterested.Text =
                    GetInt(row["InterestedCount"]).ToString();

                lblNotInterested.Text =
                    GetInt(row["NotInterestedCount"]).ToString();

                lblConverted.Text =
                    GetInt(row["ConvertedCount"]).ToString();
            }
        }

        // ----------------------------------------------------
        // STUDENT COUNT WITH BATCH FILTER
        // ----------------------------------------------------

        private void LoadStudentCount()
        {
            string query = @"
                SELECT COUNT(*)

                FROM dbo.StudentRegistration

                WHERE
                    (@Course = 'All' OR Course = @Course)

                    AND
                    (
                        @BatchNo = 'All'
                        OR CONVERT(NVARCHAR(50), BatchNo) = @BatchNo
                    )";

            DataTable dt = GetDataTable(
                query,

                new SqlParameter(
                    "@Course",
                    SqlDbType.NVarChar,
                    250
                )
                {
                    Value = GetSelectedCourse()
                },

                new SqlParameter(
                    "@BatchNo",
                    SqlDbType.NVarChar,
                    50
                )
                {
                    Value = GetSelectedBatchNo()
                }
            );

            lblStudents.Text =
                dt.Rows.Count > 0
                    ? GetInt(dt.Rows[0][0]).ToString()
                    : "0";
        }

        // ----------------------------------------------------
        // CALLER PERFORMANCE SUMMARY
        // ----------------------------------------------------

        private void LoadCallerSummary()
        {
            string query = @"
                SELECT
                    ISNULL(M.Name, 'Unassigned') AS CallerName,

                    COUNT(*) AS Total,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Assigned'
                        THEN 1 ELSE 0
                    END) AS Assigned,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Follow Up'
                        THEN 1 ELSE 0
                    END) AS FollowUp,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Working'
                        THEN 1 ELSE 0
                    END) AS Working,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Interested'
                        THEN 1 ELSE 0
                    END) AS Interested,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Not Interested'
                        THEN 1 ELSE 0
                    END) AS NotInterested,

                    SUM(CASE
                        WHEN ISNULL(L.Status, '') = 'Converted'
                        THEN 1 ELSE 0
                    END) AS Converted

                FROM dbo.Leads L

                OUTER APPLY
                (
                    SELECT TOP 1
                        A.AssignedTo,
                        A.AssignedOn

                    FROM dbo.LeadAssignment A

                    WHERE A.LeadID = L.ID
                      AND A.IsActive = 1

                    ORDER BY A.AssignedOn DESC

                ) LA

                LEFT JOIN dbo.Members M
                    ON M.ID = LA.AssignedTo

                WHERE

                    (@CallerID = 0 OR LA.AssignedTo = @CallerID)

                    AND
                    (
                        @Course = 'All'
                        OR L.Stream = @Course
                    )

                    AND
                    (
                        @UseDate = 0
                        OR
                        (
                            LA.AssignedOn >= @ReportDate
                            AND LA.AssignedOn < DATEADD(DAY, 1, @ReportDate)
                        )
                    )

                GROUP BY M.Name

                ORDER BY M.Name";

            DataTable dt = GetDataTable(
                query,
                GetLeadFilterParameters()
            );

            gvCallerSummary.DataSource = dt;

            gvCallerSummary.DataBind();
        }

        // ----------------------------------------------------
        // REPORT TYPE CHANGE
        // ----------------------------------------------------

        protected void ddlReportType_SelectedIndexChanged(
            object sender,
            EventArgs e)
        {
            txtReportDate.Enabled =
                IsDateFilterEnabled();

            if (!IsDateFilterEnabled())
            {
                txtReportDate.Text = "";
            }

            SelectedCard = "All";

            try
            {
                LoadDashboard();

                LoadDetails();
            }
            catch (Exception ex)
            {
                ShowMessage(ex.Message);
            }
        }

        // ----------------------------------------------------
        // CALLER FILTER CHANGE
        // ----------------------------------------------------

        protected void ddlCaller_SelectedIndexChanged(
            object sender,
            EventArgs e)
        {
            SelectedCard = "All";

            try
            {
                LoadDashboard();

                LoadDetails();
            }
            catch (Exception ex)
            {
                ShowMessage(ex.Message);
            }
        }

        // ----------------------------------------------------
        // SEARCH BUTTON
        // ----------------------------------------------------

        protected void btnFilter_Click(
            object sender,
            EventArgs e)
        {
            try
            {
                if (IsDateFilterEnabled())
                {
                    DateTime selectedDate;

                    if (!DateTime.TryParseExact(
                        txtReportDate.Text,
                        "yyyy-MM-dd",
                        CultureInfo.InvariantCulture,
                        DateTimeStyles.None,
                        out selectedDate))
                    {
                        ShowMessage(
                            "Please select a valid report date."
                        );

                        return;
                    }
                }

                SelectedCard = "All";

                LoadDashboard();

                LoadDetails();
            }
            catch (Exception ex)
            {
                ShowMessage(ex.Message);
            }
        }

        // ----------------------------------------------------
        // CLICKABLE DASHBOARD CARDS
        // ----------------------------------------------------

        protected void Card_Command(
            object sender,
            CommandEventArgs e)
        {
            SelectedCard =
                Convert.ToString(e.CommandArgument);

            try
            {
                LoadDetails();
            }
            catch (Exception ex)
            {
                ShowMessage(ex.Message);
            }
        }

        // ----------------------------------------------------
        // LOAD DETAILS GRID
        // ----------------------------------------------------

        private void LoadDetails()
        {
            if (SelectedCard == "Students")
            {
                LoadStudentDetails();

                return;
            }

            string query = GetLeadBaseQuery();

            if (SelectedCard != "All")
            {
                query += " AND L.Status = @Status";
            }

            query +=
                " ORDER BY LA.AssignedOn DESC, L.ID DESC";

            SqlParameter[] parameters =
                GetLeadFilterParameters();

            if (SelectedCard != "All")
            {
                Array.Resize(
                    ref parameters,
                    parameters.Length + 1
                );

                parameters[parameters.Length - 1] =
                    new SqlParameter(
                        "@Status",
                        SqlDbType.NVarChar,
                        100
                    )
                    {
                        Value = SelectedCard
                    };
            }

            DataTable dt = GetDataTable(
                query,
                parameters
            );

            gvDetails.DataSource = dt;

            gvDetails.DataBind();

            lblDetailsHeading.Text =
                SelectedCard == "All"
                    ? "All Lead Details"
                    : SelectedCard + " Lead Details";

            lblDetailsCount.Text =
                dt.Rows.Count + " records";
        }

        // ----------------------------------------------------
        // GET STUDENT DETAILS WITH BATCH FILTER
        // ----------------------------------------------------

        private DataTable GetStudentDetailsTable()
        {
            string query = @"
                SELECT
                    ROW_NUMBER() OVER (ORDER BY ID DESC) AS [S.No.],
                    FirstName,
                    LastName,
                    Email1,
                    PrimaryMobile,
                    Course,
                    BatchNo

                FROM dbo.StudentRegistration

                WHERE

                    (@Course = 'All' OR Course = @Course)

                    AND
                    (
                        @BatchNo = 'All'
                        OR CONVERT(NVARCHAR(50), BatchNo) = @BatchNo
                    )

                ORDER BY ID DESC";

            return GetDataTable(
                query,

                new SqlParameter(
                    "@Course",
                    SqlDbType.NVarChar,
                    250
                )
                {
                    Value = GetSelectedCourse()
                },

                new SqlParameter(
                    "@BatchNo",
                    SqlDbType.NVarChar,
                    50
                )
                {
                    Value = GetSelectedBatchNo()
                }
            );
        }

        // ----------------------------------------------------
        // LOAD STUDENT DETAILS
        // ----------------------------------------------------

        private void LoadStudentDetails()
        {
            DataTable dt = GetStudentDetailsTable();

            gvDetails.DataSource = dt;

            gvDetails.DataBind();

            lblDetailsHeading.Text =
                "Registered Student Details";

            lblDetailsCount.Text =
                dt.Rows.Count + " students";
        }

        // ----------------------------------------------------
        // EXPORT CURRENT FILTERED RECORDS TO CSV
        // ----------------------------------------------------

        protected void btnExportCSV_Click(
            object sender,
            EventArgs e)
        {
            try
            {
                DataTable dt;

                if (SelectedCard == "Students")
                {
                    dt = GetStudentDetailsTable();
                }
                else
                {
                    string query = GetLeadBaseQuery();

                    if (SelectedCard != "All")
                    {
                        query += " AND L.Status = @Status";
                    }

                    query +=
                        " ORDER BY LA.AssignedOn DESC, L.ID DESC";

                    SqlParameter[] parameters =
                        GetLeadFilterParameters();

                    if (SelectedCard != "All")
                    {
                        Array.Resize(
                            ref parameters,
                            parameters.Length + 1
                        );

                        parameters[parameters.Length - 1] =
                            new SqlParameter(
                                "@Status",
                                SqlDbType.NVarChar,
                                100
                            )
                            {
                                Value = SelectedCard
                            };
                    }

                    dt = GetDataTable(
                        query,
                        parameters
                    );
                }

                if (dt.Rows.Count == 0)
                {
                    ShowMessage(
                        "No records available to export."
                    );

                    return;
                }

                StringBuilder csv = new StringBuilder();

                // CSV HEADERS

                for (int i = 0; i < dt.Columns.Count; i++)
                {
                    if (i > 0)
                        csv.Append(",");

                    csv.Append(
                        CsvEscape(dt.Columns[i].ColumnName)
                    );
                }

                csv.AppendLine();

                // CSV DATA

                foreach (DataRow row in dt.Rows)
                {
                    for (int i = 0; i < dt.Columns.Count; i++)
                    {
                        if (i > 0)
                            csv.Append(",");

                        string value =
                            row[i] == DBNull.Value
                                ? ""
                                : row[i].ToString();

                        csv.Append(
                            CsvEscape(value)
                        );
                    }

                    csv.AppendLine();
                }

                string fileName =
                    "Admin_Report_" +
                    DateTime.Now.ToString("yyyyMMdd_HHmmss") +
                    ".csv";

                Response.Clear();

                Response.Buffer = true;

                Response.ContentType = "text/csv";

                Response.ContentEncoding = Encoding.UTF8;

                Response.AddHeader(
                    "Content-Disposition",
                    "attachment;filename=" + fileName
                );

                Response.BinaryWrite(
                    Encoding.UTF8.GetPreamble()
                );

                Response.Write(csv.ToString());

                Response.Flush();
                Response.End();

            }
            catch (Exception ex)
            {
                ShowMessage(
                    "Export failed: " + ex.Message
                );
            }
        }

        // ----------------------------------------------------
        // CSV ESCAPING
        // ----------------------------------------------------

        private string CsvEscape(string value)
        {
            if (value == null)
                value = "";

            string checkValue = value.TrimStart();

            if (checkValue.StartsWith("=") ||
                checkValue.StartsWith("+") ||
                checkValue.StartsWith("-") ||
                checkValue.StartsWith("@"))
            {
                value = "'" + value;
            }

            value = value.Replace("\"", "\"\"");

            return "\"" + value + "\"";
        }

        // ----------------------------------------------------
        // SHOW MESSAGE
        // ----------------------------------------------------

        private void ShowMessage(string message)
        {
            string safeMessage =
                HttpUtility.JavaScriptStringEncode(message);

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "dashboardMessage",
                "alert('" + safeMessage + "');",
                true
            );
        }
    }
}
