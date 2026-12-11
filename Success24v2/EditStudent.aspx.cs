using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Success24v2
{
    public partial class EditStudent : System.Web.UI.Page
    {
        private int StudentId
        {
            get
            {
                int id;
                return int.TryParse(Request.QueryString["ID"], out id)
                    ? id : 0;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check login
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/AdminLogin.aspx");
                return;
            }

            // Allow Admin and Caller
            string role = Convert.ToString(Session["Role"]);

            if (!string.Equals(role, "Admin",
                StringComparison.OrdinalIgnoreCase) &&
                !string.Equals(role, "Caller",
                StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/MyLeads.aspx");
                return;
            }

            // Validate Student ID
            if (StudentId <= 0)
            {
                ShowMessage("Invalid student ID.", false);
                pnlEditForm.Visible = false;
                return;
            }

            if (!IsPostBack)
            {
                LoadStudent();
            }
        }

        private void LoadStudent()
        {
            string query = @"
                SELECT ID, FirstName, LastName, DOB, Course,BatchNo,Contribution, Email1,Email2,
                       PrimaryMobile,SecondaryMobile,WhatsappNo, Qualification, PassoutYear,
                       MastersQualification, MastersPassoutYear,
                       FatherName,FatherContact, GuardianName, GuardianRelationship,
                       ParentNo, CurrentAddress, PermanentAddress,
                       ReferenceName,VerificationRemarks,VerificationRemarks1,VerificationRemarks2,VerificationRemarks3
                FROM StudentRegistration
                WHERE ID = @ID;";

            DataTable dt = Utility._GetDataTable24(
                query,
                new SqlParameter("@ID", SqlDbType.Int)
                {
                    Value = StudentId
                });

            if (dt == null || dt.Rows.Count == 0)
            {
                ShowMessage("Student record not found.", false);
                pnlEditForm.Visible = false;
                return;
            }

            DataRow row = dt.Rows[0];

            lblStudentId.Text = "Student ID: " + StudentId;

            txtFirstName.Text = GetText(row, "FirstName");
            txtLastName.Text = GetText(row, "LastName");
            txtDOB.Text = GetDateForInput(row, "DOB");
            txtCourse.Text = GetText(row, "Course");
            txtbatch.Text = GetText(row, "BatchNo");
            txtCon.Text = GetText(row, "Contribution");
            txtEmail.Text = GetText(row, "Email1");
            txtEmail1.Text = GetText(row, "Email2");
            txtMobile.Text = GetText(row, "PrimaryMobile");
            txtsecno.Text = GetText(row, "SecondaryMobile");
            txtwap.Text = GetText(row, "WhatsappNo");

            txtQualification.Text = GetText(row, "Qualification");
            txtPassoutYear.Text = GetText(row, "PassoutYear");
            txtMastersQualification.Text = GetText(row, "MastersQualification");
            txtMastersPassoutYear.Text = GetText(row, "MastersPassoutYear");

            txtFatherName.Text = GetText(row, "FatherName");
            txtfno.Text = GetText(row, "FatherContact");
            txtGuardianName.Text = GetText(row, "GuardianName");
            txtGuardianRelationship.Text = GetText(row, "GuardianRelationship");
            txtParentNo.Text = GetText(row, "ParentNo");

            txtCurrentAddress.Text = GetText(row, "CurrentAddress");
            txtPermanentAddress.Text = GetText(row, "PermanentAddress");
            txtReferenceName.Text = GetText(row, "ReferenceName");
            txtff1.Text = GetText(row, "VerificationRemarks");
            txtff2.Text = GetText(row, "VerificationRemarks1");
            txtff3.Text = GetText(row, "VerificationRemarks2");
            txtff4.Text = GetText(row, "VerificationRemarks3");

        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            if (StudentId <= 0)
            {
                ShowMessage("Invalid student ID.", false);
                return;
            }

            DateTime dob;
            object dobValue = DBNull.Value;

            if (!string.IsNullOrWhiteSpace(txtDOB.Text))
            {
                if (!DateTime.TryParse(txtDOB.Text, out dob))
                {
                    ShowMessage("Please enter a valid date of birth.", false);
                    return;
                }

                dobValue = dob.Date;
            }
            object mastersYearValue = DBNull.Value;

            if (!string.IsNullOrWhiteSpace(txtMastersPassoutYear.Text))
            {
                int mastersYear;

                if (!int.TryParse(txtMastersPassoutYear.Text.Trim(), out mastersYear))
                {
                    ShowMessage("Please enter a valid Master's passing year.", false);
                    return;
                }

                mastersYearValue = mastersYear;
            }
            string query = @"
                UPDATE StudentRegistration
                SET FirstName = @FirstName,
                    LastName = @LastName,
                    DOB = @DOB,
                    Course = @Course,
                    BatchNo=@BatchNo,
                    Contribution=@Contribution,
                    Email1 = @Email1,
                    Email2=@Email2,
                    PrimaryMobile = @PrimaryMobile,
                    SecondaryMobile=@SecondaryMobile,
                    WhatsappNo=@WhatsappNo,
                    Qualification = @Qualification,
                    PassoutYear = @PassoutYear,
                    MastersQualification = @MastersQualification,
                    MastersPassoutYear = @MastersPassoutYear,
                    FatherName = @FatherName,
                    FatherContact=@FatherContact,
                    GuardianName = @GuardianName,
                    GuardianRelationship = @GuardianRelationship,
                    ParentNo = @ParentNo,
                    CurrentAddress = @CurrentAddress,
                    PermanentAddress = @PermanentAddress,
                    ReferenceName = @ReferenceName,
                    VerificationRemarks=@VerificationRemarks,
                    VerificationRemarks1=@VerificationRemarks1,
                    VerificationRemarks2=@VerificationRemarks2,
                    VerificationRemarks3=@VerificationRemarks3
                WHERE ID = @ID;";

            SqlParameter[] parameters =
            {
                new SqlParameter("@FirstName", SqlDbType.NVarChar, 100)
                    { Value = txtFirstName.Text.Trim() },

                new SqlParameter("@LastName", SqlDbType.NVarChar, 100)
                    { Value = DbValue(txtLastName.Text) },

                new SqlParameter("@DOB", SqlDbType.Date)
                    { Value = dobValue },

                new SqlParameter("@Course", SqlDbType.NVarChar, 150)
                    { Value = DbValue(txtCourse.Text) },
                new SqlParameter("BatchNo",SqlDbType.NVarChar,10)
                {Value=DbValue(txtbatch.Text) },

                new SqlParameter("Contribution",SqlDbType.NVarChar,10)
                {Value=DbValue(txtCon.Text) },

                new SqlParameter("@Email1", SqlDbType.NVarChar, 200)
                    { Value = DbValue(txtEmail.Text) },

                new SqlParameter("@Email2", SqlDbType.NVarChar, 200)
                    { Value = DbValue(txtEmail1.Text) },

                new SqlParameter("@PrimaryMobile", SqlDbType.NVarChar, 20)
                    { Value = DbValue(txtMobile.Text) },
                new SqlParameter("@SecondaryMobile", SqlDbType.VarChar, 15)
                    { Value = DbValue(txtsecno.Text) },
                new SqlParameter("@WhatsappNo", SqlDbType.NVarChar, 20)
                    { Value = DbValue(txtwap.Text) },

                new SqlParameter("@Qualification", SqlDbType.NVarChar, 150)
                    { Value = DbValue(txtQualification.Text) },

                new SqlParameter("@PassoutYear", SqlDbType.NVarChar, 10)
                    { Value = DbValue(txtPassoutYear.Text) },

                new SqlParameter("@MastersQualification", SqlDbType.NVarChar, 150)
                    { Value = DbValue(txtMastersQualification.Text) },

               new SqlParameter("@MastersPassoutYear", SqlDbType.Int)
                    { Value = mastersYearValue },

                new SqlParameter("@FatherName", SqlDbType.NVarChar, 150)
                    { Value = DbValue(txtFatherName.Text) },
                new SqlParameter("@FatherContact", SqlDbType.NVarChar, 20)
                    { Value = DbValue(txtfno.Text) },

                new SqlParameter("@GuardianName", SqlDbType.NVarChar, 150)
                    { Value = DbValue(txtGuardianName.Text) },

                new SqlParameter("@GuardianRelationship", SqlDbType.NVarChar, 100)
                    { Value = DbValue(txtGuardianRelationship.Text) },

                new SqlParameter("@ParentNo", SqlDbType.NVarChar, 20)
                    { Value = DbValue(txtParentNo.Text) },

                new SqlParameter("@CurrentAddress", SqlDbType.NVarChar, 1000)
                    { Value = DbValue(txtCurrentAddress.Text) },

                new SqlParameter("@PermanentAddress", SqlDbType.NVarChar, 1000)
                    { Value = DbValue(txtPermanentAddress.Text) },

                new SqlParameter("@ReferenceName", SqlDbType.NVarChar, 150)
                    { Value = DbValue(txtReferenceName.Text) },
                 new SqlParameter("@VerificationRemarks", SqlDbType.NVarChar, -1)
                    { Value = DbValue(txtff1.Text) },

                new SqlParameter("@VerificationRemarks1", SqlDbType.VarChar, 1000)
                    { Value = DbValue(txtff2.Text) },

                new SqlParameter("@VerificationRemarks2", SqlDbType.VarChar, 1000)
                    { Value = DbValue(txtff3.Text) },

                new SqlParameter("@VerificationRemarks3", SqlDbType.VarChar, 1000)
                    { Value = DbValue(txtff4.Text) },

                new SqlParameter("@ID", SqlDbType.Int)
                    { Value = StudentId }
            };


            try
            {
                int rows = Utility.ExecuteQuery24(query, parameters);

                if (rows > 0)
                {
                    Session["StudentEditSuccess"] =
                        "Student details updated successfully.";

                    Response.Redirect("~/StudentDetails.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }
                else
                {
                    ShowMessage(
                        "No record was updated. Please reload and try again.",
                        false);
                }
            }
            catch (SqlException ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "EditStudent Update Error: " + ex.ToString());

                ShowMessage("Database Error: " + ex.Message, false);
            }
        }

        private static string GetText(DataRow row, string column)
        {
            if (row[column] == DBNull.Value)
                return string.Empty;

            return Convert.ToString(row[column]);
        }

        private static string GetDateForInput(DataRow row, string column)
        {
            if (row[column] == DBNull.Value)
                return string.Empty;

            DateTime date;
            if (DateTime.TryParse(Convert.ToString(row[column]), out date))
                return date.ToString("yyyy-MM-dd");

            return string.Empty;
        }

        private static object DbValue(string value)
        {
            return string.IsNullOrWhiteSpace(value)
                ? (object)DBNull.Value
                : value.Trim();
        }

        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = Server.HtmlEncode(message);
            lblMessage.CssClass = success
                ? "message message-success"
                : "message message-error";
        }
    }
}