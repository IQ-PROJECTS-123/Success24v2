
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace Success24v2
{
    public partial class ViewStudent : Page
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
                LoadStudentDetails();
            }
        }

        // ==========================================
        // LOAD STUDENT DETAILS
        // ==========================================

        private void LoadStudentDetails()
        {
            int studentId;

            if (!int.TryParse(
                Request.QueryString["ID"], out studentId) ||
                studentId <= 0)
            {
                ShowNotFound();
                return;
            }

            string query = @"
                SELECT
                    ID,
                    FirstName,
                    LastName,
                    DOB,
                    Course,
                    BatchNo,
                    Email1,
                    Email2,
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
                    PhotoPath,
                    RegDate,
                    Active,
                    VerificationRemarks,
                    VerificationRemarks1,
                    VerificationRemarks2,
                    VerificationRemarks3
                FROM StudentRegistration
                WHERE ID = @ID;";

            DataTable dt = Utility._GetDataTable24(
                query,
                new SqlParameter("@ID", SqlDbType.Int)
                {
                    Value = studentId
                });

            if (dt == null || dt.Rows.Count == 0)
            {
                ShowNotFound();
                return;
            }

            DataRow row = dt.Rows[0];

            pnlStudentDetails.Visible = true;
            pnlNotFound.Visible = false;

            // Profile information

            string firstName = GetValue(row, "FirstName");
            string lastName = GetValue(row, "LastName");

            string fullName = (firstName + " " + lastName).Trim();

            lblStudentName.Text = Encode(fullName);
            lblStudentID.Text = Encode(GetValue(row, "ID"));

            lblProfileCourse.Text = Encode(GetValue(row, "Course"));
            lblProfileBatch.Text = Encode(GetValue(row, "BatchNo"));

            lblInitial.Text = !string.IsNullOrWhiteSpace(firstName)
                ? Encode(firstName.Substring(0, 1).ToUpper())
                : "S";

            // Personal information

            lblFirstName.Text = Encode(firstName);
            lblLastName.Text = Encode(lastName);
            lblDOB.Text = FormatDate(row, "DOB");
            lblRegDate.Text = FormatDate(row, "RegDate");
            lblReferenceName.Text = Encode(
                GetValue(row, "ReferenceName"));

            // Course information

            lblCourse.Text = Encode(GetValue(row, "Course"));
            lblBatchNo.Text = Encode(GetValue(row, "BatchNo"));

            lblQualification.Text = Encode(
                GetValue(row, "Qualification"));

            lblPassoutYear.Text = Encode(
                GetValue(row, "PassoutYear"));

            lblMastersQualification.Text = Encode(
                GetValue(row, "MastersQualification"));

            lblMastersPassoutYear.Text = Encode(
                GetValue(row, "MastersPassoutYear"));

            // Contact information

            lblPrimaryMobile.Text = Encode(
                GetValue(row, "PrimaryMobile"));

            lblWhatsappNo.Text = Encode(
                GetValue(row, "WhatsappNo"));

            lblSecondaryMobile.Text = Encode(
                GetValue(row, "SecondaryMobile"));

            lblEmail1.Text = Encode(
                GetValue(row, "Email1"));

            lblEmail2.Text = Encode(
                GetValue(row, "Email2"));

            // Parent and guardian information

            lblFatherName.Text = Encode(
                GetValue(row, "FatherName"));

            lblGuardianName.Text = Encode(
                GetValue(row, "GuardianName"));

            lblGuardianRelationship.Text = Encode(
                GetValue(row, "GuardianRelationship"));

            lblParentNo.Text = Encode(
                GetValue(row, "ParentNo"));

            lblFatherContact.Text = Encode(
                GetValue(row, "FatherContact"));

            // Address information

            lblCurrentAddress.Text = Encode(
                GetValue(row, "CurrentAddress"));

            lblPermanentAddress.Text = Encode(
                GetValue(row, "PermanentAddress"));

            // Feedback History
            lblff1.Text = Encode(GetValue(row, "VerificationRemarks"));
            lblff2.Text = Encode(GetValue(row, "VerificationRemarks1"));
            lblff3.Text = Encode(GetValue(row, "VerificationRemarks2"));
            lblff4.Text = Encode(GetValue(row, "VerificationRemarks3"));


            // Active / Inactive status

            bool isActive = false;

            if (row["Active"] != DBNull.Value)
            {
                isActive = Convert.ToBoolean(row["Active"]);
            }

            if (isActive)
            {
                lblStatus.Text = "Active Student";
                lblStatus.CssClass = "status-badge status-active";
            }
            else
            {
                lblStatus.Text = "Inactive Student";
                lblStatus.CssClass = "status-badge status-inactive";
            }

            // Student photo

            string photoPath = GetValue(row, "PhotoPath");

            if (!string.IsNullOrWhiteSpace(photoPath))
            {
                imgStudent.ImageUrl = ResolvePhotoPath(photoPath);
                imgStudent.Visible = true;
                pnlPhotoPlaceholder.Visible = false;
            }
            else
            {
                imgStudent.Visible = false;
                pnlPhotoPlaceholder.Visible = true;
            }

            // Edit link

            lnkEditStudent.NavigateUrl =
                "~/EditStudent.aspx?ID=" +
                studentId.ToString();
        }

        // ==========================================
        // GET DATABASE VALUE
        // ==========================================

        private string GetValue(DataRow row, string columnName)
        {
            if (row.Table.Columns.Contains(columnName) &&
                row[columnName] != DBNull.Value)
            {
                return Convert.ToString(row[columnName]).Trim();
            }

            return "";
        }

        // ==========================================
        // HTML ENCODE
        // ==========================================

        private string Encode(string value)
        {
            if (string.IsNullOrWhiteSpace(value))
            {
                return "Not Available";
            }

            return HttpUtility.HtmlEncode(value);
        }

        // ==========================================
        // FORMAT DATE
        // ==========================================

        private string FormatDate(DataRow row, string columnName)
        {
            if (!row.Table.Columns.Contains(columnName) ||
                row[columnName] == DBNull.Value)
            {
                return "Not Available";
            }

            DateTime date;

            if (DateTime.TryParse(
                Convert.ToString(row[columnName]), out date))
            {
                return date.ToString("dd MMM yyyy");
            }

            return "Not Available";
        }

        // ==========================================
        // PHOTO PATH
        // ==========================================

        private string ResolvePhotoPath(string photoPath)
        {
            photoPath = photoPath.Trim();

            if (photoPath.StartsWith("http://",
                StringComparison.OrdinalIgnoreCase) ||
                photoPath.StartsWith("https://",
                StringComparison.OrdinalIgnoreCase))
            {
                return photoPath;
            }

            if (photoPath.StartsWith("~/"))
            {
                return ResolveUrl(photoPath);
            }

            if (photoPath.StartsWith("/"))
            {
                return ResolveUrl("~" + photoPath);
            }

            return ResolveUrl("~/" + photoPath.TrimStart('/'));
        }

        // ==========================================
        // STUDENT NOT FOUND
        // ==========================================

        private void ShowNotFound()
        {
            pnlStudentDetails.Visible = false;
            pnlNotFound.Visible = true;
        }
    }
}
