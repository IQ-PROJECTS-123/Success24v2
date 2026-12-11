
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Success24v2
{
    public partial class StudentDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string role = Convert.ToString(Session["Role"]);

            if (Session["UserID"] == null)
            {
                Response.Redirect("~/AdminLogin.aspx");
                return;
            }

            bool isAdmin = string.Equals(
                role, "Admin", StringComparison.OrdinalIgnoreCase);

            bool isCaller = string.Equals(
                role, "Caller", StringComparison.OrdinalIgnoreCase);

            if (!isAdmin && !isCaller)
            {
                Response.Redirect("~/MyLeads.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindFilterOptions();

                if (Session["StudentEditSuccess"] != null)
                {
                    string message =
                        Convert.ToString(Session["StudentEditSuccess"]);

                    Session.Remove("StudentEditSuccess");

                    RegisterSweetAlert(
                        "StudentUpdateSuccess",
                        "Updated Successfully!",
                        message,
                        "success");
                }

                LoadStudentDetails();
            }
        }

        // ==========================================
        // BIND COURSE AND BATCH FILTERS
        // ==========================================

        private void BindFilterOptions()
        {
            // FIXED COURSE DROPDOWN
            ddlCourse.Items.Clear();

            ddlCourse.Items.Add(new ListItem("All Courses", ""));
            ddlCourse.Items.Add(new ListItem("Data Engineer", "Data Engineer"));
            ddlCourse.Items.Add(new ListItem("Data Scientist", "Data Scientist"));
            ddlCourse.Items.Add(new ListItem("Cyber Security", "Cyber Security"));
            ddlCourse.Items.Add(new ListItem("Cloud Computing", "Cloud Computing"));
            ddlCourse.Items.Add(new ListItem("DevOps Engineer", "DevOps Engineer"));
            ddlCourse.Items.Add(new ListItem("Software Testing", "Software Test Engineer"));

            // BATCH DROPDOWN - KEEP EXISTING CODE
            string batchQuery = @"
        SELECT DISTINCT BatchNo
        FROM StudentRegistration
        WHERE ISNULL(CONVERT(NVARCHAR(100), BatchNo), '') <> ''
        ORDER BY BatchNo;";

            DataTable batchDT =
                Utility._GetDataTable24(batchQuery);

            ddlBatch.DataSource = batchDT;
            ddlBatch.DataTextField = "BatchNo";
            ddlBatch.DataValueField = "BatchNo";
            ddlBatch.DataBind();

            ddlBatch.Items.Insert(
                0, new ListItem("All Batches", ""));

            // DEFAULT STATUS: ACTIVE STUDENTS
            if (ddlStatus.Items.FindByValue("1") != null)
            {
                ddlStatus.SelectedValue = "1";
            }
        }

        // ==========================================
        // LOAD STUDENT DETAILS
        // ==========================================

        private void LoadStudentDetails(string searchText = "")
        {
            string query = @"
                SELECT
                    ID,
                    FirstName,
                    LastName,
                    DOB,
                    Course,
                    BatchNo,
                    Email1,
                    PrimaryMobile,
                    SecondaryMobile,
                    WhatsappNo,
                    Qualification,
                    PassoutYear,
                    MastersQualification,
                    MastersPassoutYear,
                    FatherName,
                    GuardianName,
                    GuardianRelationship,
                    ParentNo,
                    FatherContact,
                    CurrentAddress,
                    PermanentAddress,
                    ReferenceName,
                    Active,
                    VerificationRemarks,
                    VerificationRemarks1,
                    VerificationRemarks2,
                    VerificationRemarks3
                FROM StudentRegistration
                WHERE
                (
                    @Search = ''
                    OR ISNULL(FirstName, '') LIKE @Pattern
                    OR ISNULL(LastName, '') LIKE @Pattern
                    OR ISNULL(FirstName, '') + ' ' +
                       ISNULL(LastName, '') LIKE @Pattern
                    OR ISNULL(PrimaryMobile, '') LIKE @Pattern
                    OR ISNULL(SecondaryMobile, '') LIKE @Pattern
                    OR ISNULL(WhatsappNo, '') LIKE @Pattern
                    OR ISNULL(Email1, '') LIKE @Pattern
                    OR ISNULL(Email2, '') LIKE @Pattern
                    OR ISNULL(FatherName, '') LIKE @Pattern
                    OR ISNULL(GuardianName, '') LIKE @Pattern
                    OR ISNULL(ParentNo, '') LIKE @Pattern
                    OR ISNULL(FatherContact, '') LIKE @Pattern
                    OR ISNULL(ReferenceName, '') LIKE @Pattern
                    OR ISNULL(Qualification, '') LIKE @Pattern
                    OR ISNULL(MastersQualification, '') LIKE @Pattern
                    OR ISNULL(Course, '') LIKE @Pattern
                    OR ISNULL(CONVERT(NVARCHAR(100), BatchNo), '') LIKE @Pattern
                )
                AND
                (
                    @Course = ''
                    OR ISNULL(Course, '') = @Course
                )
                AND
                (
                    @Batch = ''
                    OR ISNULL(CONVERT(NVARCHAR(100), BatchNo), '') = @Batch
                )
                AND
                (
                    @Status = -1
                    OR Active = @Status
                )
                ORDER BY ID DESC;";

            string search = (searchText ?? string.Empty).Trim();
            string pattern = "%" + search + "%";

            string course = ddlCourse.SelectedValue ?? "";
            string batch = ddlBatch.SelectedValue ?? "";

            int status = -1;

            if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
            {
                int.TryParse(ddlStatus.SelectedValue, out status);
            }

            DataTable dt = Utility._GetDataTable24(
                query,

                new SqlParameter("@Search", SqlDbType.NVarChar, 4000)
                {
                    Value = search
                },

                new SqlParameter("@Pattern", SqlDbType.NVarChar, 4000)
                {
                    Value = pattern
                },

                new SqlParameter("@Course", SqlDbType.NVarChar, 200)
                {
                    Value = course
                },

                new SqlParameter("@Batch", SqlDbType.NVarChar, 100)
                {
                    Value = batch
                },

                new SqlParameter("@Status", SqlDbType.Int)
                {
                    Value = status
                }
            );

            gvLeadDetails.DataSource = dt;
            gvLeadDetails.DataBind();
        }

        // ==========================================
        // GRIDVIEW PAGING
        // ==========================================

        protected void gvLeadDetails_PageIndexChanging(
            object sender, GridViewPageEventArgs e)
        {
            gvLeadDetails.PageIndex = e.NewPageIndex;

            LoadStudentDetails(txtSearch.Text);
        }

        // ==========================================
        // GRIDVIEW ROW COMMAND
        // DELETE + ACTIVE / INACTIVE
        // ==========================================

        protected void gvLeadDetails_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "DeleteStudent" &&
                e.CommandName != "ToggleStatus")
            {
                return;
            }

            int studentId;

            if (!int.TryParse(
                Convert.ToString(e.CommandArgument),
                out studentId) || studentId <= 0)
            {
                RegisterSweetAlert(
                    "InvalidStudent",
                    "Invalid Student",
                    "The selected student ID is invalid.",
                    "error");

                return;
            }

            try
            {
                // ==================================
                // ACTIVE / INACTIVE
                // ==================================

                if (e.CommandName == "ToggleStatus")
                {
                    string updateQuery = @"
                        UPDATE StudentRegistration
                        SET Active =
                            CASE
                                WHEN Active = 1 THEN 0
                                ELSE 1
                            END
                        WHERE ID = @ID;";

                    int rowsAffected = Utility.ExecuteQuery24(
                        updateQuery,
                        new SqlParameter("@ID", SqlDbType.Int)
                        {
                            Value = studentId
                        });

                    if (rowsAffected > 0)
                    {
                        LoadStudentDetails(txtSearch.Text);

                        RegisterSweetAlert(
                            "StudentStatusUpdated",
                            "Status Updated!",
                            "Student Active / Inactive status has been updated successfully.",
                            "success");
                    }
                    else
                    {
                        RegisterSweetAlert(
                            "StudentStatusFailed",
                            "Student Not Found",
                            "Student record was not found.",
                            "warning");
                    }

                    return;
                }

                // ==================================
                // DELETE STUDENT
                // ==================================

                if (e.CommandName == "DeleteStudent")
                {
                    string deleteQuery = @"
                        DELETE FROM StudentRegistration
                        WHERE ID = @ID;";

                    int rowsAffected = Utility.ExecuteQuery24(
                        deleteQuery,
                        new SqlParameter("@ID", SqlDbType.Int)
                        {
                            Value = studentId
                        });

                    if (rowsAffected > 0)
                    {
                        gvLeadDetails.PageIndex = 0;

                        LoadStudentDetails(txtSearch.Text);

                        RegisterSweetAlert(
                            "StudentDeleteSuccess",
                            "Deleted Successfully!",
                            "Student record has been deleted successfully.",
                            "success");
                    }
                    else
                    {
                        LoadStudentDetails(txtSearch.Text);

                        RegisterSweetAlert(
                            "StudentNotFound",
                            "Record Not Found",
                            "Student record was not found or already deleted.",
                            "warning");
                    }
                }
            }
            catch (SqlException)
            {
                RegisterSweetAlert(
                    "StudentDatabaseError",
                    "Database Error",
                    "The operation could not be completed. Please check linked records.",
                    "error");
            }
            catch (Exception)
            {
                RegisterSweetAlert(
                    "StudentUnexpectedError",
                    "Something Went Wrong",
                    "An unexpected error occurred.",
                    "error");
            }
        }

        // ==========================================
        // SWEET ALERT
        // ==========================================

        private void RegisterSweetAlert(
            string key, string title, string message, string icon)
        {
            string safeTitle =
                HttpUtility.JavaScriptStringEncode(title);

            string safeMessage =
                HttpUtility.JavaScriptStringEncode(message);

            string safeIcon =
                HttpUtility.JavaScriptStringEncode(icon);

            string script = @"
                Swal.fire({
                    title: '" + safeTitle + @"',
                    text: '" + safeMessage + @"',
                    icon: '" + safeIcon + @"',
                    confirmButtonText: 'OK',
                    confirmButtonColor: '#ea580c'
                });
            ";

            ClientScript.RegisterStartupScript(
                GetType(),
                key,
                script,
                true);
        }

        // ==========================================
        // SEARCH BUTTON
        // ==========================================

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            gvLeadDetails.PageIndex = 0;

            LoadStudentDetails(txtSearch.Text);
        }

        // ==========================================
        // CLEAR SEARCH AND FILTERS
        // ==========================================

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";

            ddlCourse.SelectedIndex = 0;
            ddlBatch.SelectedIndex = 0;

            if (ddlStatus.Items.FindByValue("1") != null)
            {
                ddlStatus.SelectedValue = "1";
            }

            gvLeadDetails.PageIndex = 0;

            LoadStudentDetails("");
        }

        // ==========================================
        // FILTER BUTTON
        // ==========================================

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            gvLeadDetails.PageIndex = 0;

            LoadStudentDetails(txtSearch.Text);
        }
    }
}
