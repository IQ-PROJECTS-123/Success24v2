<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="ViewStudent.aspx.cs" Inherits="Success24v2.ViewStudent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Head" runat="server">
        <style>
        .student-view-page {
            background: #f8f6f0;
            min-height: 100vh;
            padding: 28px 30px;
            color: #252820;
            font-family: Arial, sans-serif;
        }

        .view-container {
            max-width: 1200px;
            margin: auto;
        }

        .view-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 25px;
        }

        .view-title h2 {
            font-size: 25px;
            font-weight: 700;
            color: #252820;
            margin: 0 0 6px;
        }

        .view-title p {
            color: #858174;
            font-size: 13px;
            margin: 0;
        }

        .btn-back {
            background: #b8793e;
            color: #fff !important;
            text-decoration: none;
            padding: 11px 19px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            display: inline-block;
            transition: .2s;
        }

        .btn-back:hover {
            background: #98602e;
            color: #fff !important;
        }

        .student-profile-card {
            background: #fff;
            border: 1px solid #eae5da;
            border-radius: 15px;
            padding: 25px;
            display: flex;
            align-items: center;
            gap: 25px;
            margin-bottom: 22px;
            box-shadow: 0 3px 12px rgba(70, 55, 30, .035);
        }

        .student-photo {
            width: 115px;
            height: 115px;
            border-radius: 13px;
            object-fit: cover;
            border: 3px solid #f3e2cc;
            background: #f7efe3;
        }

        .photo-placeholder {
            width: 115px;
            height: 115px;
            border-radius: 13px;
            background: #f3e2cc;
            color: #a96e31;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 38px;
            font-weight: 700;
        }

        .profile-info h3 {
            font-size: 22px;
            font-weight: 700;
            margin: 0 0 8px;
            color: #252820;
        }

        .profile-info p {
            color: #817b6e;
            font-size: 13px;
            margin: 4px 0;
        }

        .status-badge {
            display: inline-block;
            padding: 6px 13px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            margin-top: 8px;
        }

        .status-active {
            background: #e8f5e9;
            color: #287a3e;
        }

        .status-inactive {
            background: #fcebea;
            color: #b33a32;
        }

        .details-card {
            background: #fff;
            border: 1px solid #eae5da;
            border-radius: 14px;
            margin-bottom: 22px;
            overflow: hidden;
            box-shadow: 0 3px 12px rgba(70, 55, 30, .025);
        }

        .section-heading {
            padding: 17px 22px;
            background: #fffdf9;
            border-bottom: 1px solid #eee9df;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-heading span {
            width: 30px;
            height: 30px;
            border-radius: 8px;
            background: #f7efe3;
            color: #a96e31;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 15px;
            font-weight: 700;
        }

        .section-heading h4 {
            font-size: 15px;
            font-weight: 700;
            margin: 0;
            color: #252820;
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 0;
            padding: 10px 22px;
        }

        .detail-item {
            padding: 15px 12px 15px 0;
            border-bottom: 1px solid #f1eee8;
            min-width: 0;
        }

        .detail-label {
            color: #999184;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: .4px;
            margin-bottom: 7px;
        }

        .detail-value {
            color: #33352e;
            font-size: 13px;
            font-weight: 600;
            overflow-wrap: anywhere;
            line-height: 1.5;
        }

        .full-width {
            grid-column: 1 / -1;
        }

        .view-footer {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            padding: 5px 0 25px;
        }

        .btn-edit {
            background: #b8793e;
            color: #fff !important;
            text-decoration: none;
            padding: 11px 22px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
        }

        .btn-edit:hover {
            background: #98602e;
        }

        .btn-back-bottom {
            background: #fff;
            color: #5c574d !important;
            border: 1px solid #e3ddd1;
            text-decoration: none;
            padding: 11px 22px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
        }

        .error-card {
            background: #fff;
            border: 1px solid #eae5da;
            border-radius: 12px;
            padding: 35px;
            text-align: center;
            color: #9b4138;
        }

        @media(max-width: 900px) {
            .details-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media(max-width: 600px) {
            .student-view-page {
                padding: 18px 12px;
            }

            .view-header {
                align-items: flex-start;
            }

            .student-profile-card {
                flex-direction: column;
                text-align: center;
                padding: 20px;
            }

            .details-grid {
                grid-template-columns: 1fr;
                padding: 8px 17px;
            }

            .full-width {
                grid-column: auto;
            }

            .view-title h2 {
                font-size: 21px;
            }

            .section-heading {
                padding: 15px 17px;
            }

            .view-footer {
                flex-wrap: wrap;
            }
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="student-view-page">
        <div class="view-container">

            <!-- PAGE HEADER -->

            <div class="view-header">
                <div class="view-title">
                    <h2>Student Details</h2>
                    <p>View complete student registration information</p>
                </div>

                <asp:HyperLink ID="lnkBackTop" runat="server"
                    NavigateUrl="~/StudentDetails.aspx"
                    CssClass="btn-back">
                    &#8592; Back to Students
                </asp:HyperLink>
            </div>

            <asp:Panel ID="pnlStudentDetails" runat="server">

                <!-- PROFILE CARD -->

                <div class="student-profile-card">

                    <asp:Image ID="imgStudent" runat="server"
                        CssClass="student-photo"
                        AlternateText="Student Photo" />

                    <asp:Panel ID="pnlPhotoPlaceholder" runat="server"
                        CssClass="photo-placeholder">
                        <asp:Label ID="lblInitial" runat="server" Text="S" />
                    </asp:Panel>

                    <div class="profile-info">

                        <h3>
                            <asp:Label ID="lblStudentName" runat="server"
                                Text="Student Name" />
                        </h3>

                        <p>
                            Student ID:
                            <strong>
                                <asp:Label ID="lblStudentID" runat="server" />
                            </strong>
                        </p>

                        <p>
                            Course:
                            <strong>
                                <asp:Label ID="lblProfileCourse" runat="server" />
                            </strong>
                        </p>

                        <p>
                            Batch:
                            <strong>
                                <asp:Label ID="lblProfileBatch" runat="server" />
                            </strong>
                        </p>

                        <asp:Label ID="lblStatus" runat="server"
                            CssClass="status-badge" />

                    </div>
                </div>

                <!-- PERSONAL DETAILS -->

                <div class="details-card">

                    <div class="section-heading">
                        <span>01</span>
                        <h4>Personal Information</h4>
                    </div>

                    <div class="details-grid">

                        <div class="detail-item">
                            <div class="detail-label">First Name</div>
                            <div class="detail-value">
                                <asp:Label ID="lblFirstName" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Last Name</div>
                            <div class="detail-value">
                                <asp:Label ID="lblLastName" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Date of Birth</div>
                            <div class="detail-value">
                                <asp:Label ID="lblDOB" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Gender</div>
                            <div class="detail-value">
                                <asp:Label ID="lblGender" runat="server" Text="Not Available" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Registration Date</div>
                            <div class="detail-value">
                                <asp:Label ID="lblRegDate" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Reference Name</div>
                            <div class="detail-value">
                                <asp:Label ID="lblReferenceName" runat="server" />
                            </div>
                        </div>

                    </div>
                </div>

                <!-- COURSE DETAILS -->

                <div class="details-card">

                    <div class="section-heading">
                        <span>02</span>
                        <h4>Course & Qualification Details</h4>
                    </div>

                    <div class="details-grid">

                        <div class="detail-item">
                            <div class="detail-label">Course</div>
                            <div class="detail-value">
                                <asp:Label ID="lblCourse" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Batch Number</div>
                            <div class="detail-value">
                                <asp:Label ID="lblBatchNo" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Qualification</div>
                            <div class="detail-value">
                                <asp:Label ID="lblQualification" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Passout Year</div>
                            <div class="detail-value">
                                <asp:Label ID="lblPassoutYear" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Masters Qualification</div>
                            <div class="detail-value">
                                <asp:Label ID="lblMastersQualification" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Masters Passout Year</div>
                            <div class="detail-value">
                                <asp:Label ID="lblMastersPassoutYear" runat="server" />
                            </div>
                        </div>

                    </div>
                </div>

                <!-- CONTACT DETAILS -->

                <div class="details-card">

                    <div class="section-heading">
                        <span>03</span>
                        <h4>Contact Information</h4>
                    </div>

                    <div class="details-grid">

                        <div class="detail-item">
                            <div class="detail-label">Primary Mobile</div>
                            <div class="detail-value">
                                <asp:Label ID="lblPrimaryMobile" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">WhatsApp Number</div>
                            <div class="detail-value">
                                <asp:Label ID="lblWhatsappNo" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Secondary Mobile</div>
                            <div class="detail-value">
                                <asp:Label ID="lblSecondaryMobile" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Email Address 1</div>
                            <div class="detail-value">
                                <asp:Label ID="lblEmail1" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Email Address 2</div>
                            <div class="detail-value">
                                <asp:Label ID="lblEmail2" runat="server" />
                            </div>
                        </div>

                    </div>
                </div>

                <!-- PARENT DETAILS -->

                <div class="details-card">

                    <div class="section-heading">
                        <span>04</span>
                        <h4>Parent & Guardian Information</h4>
                    </div>

                    <div class="details-grid">

                        <div class="detail-item">
                            <div class="detail-label">Father Name</div>
                            <div class="detail-value">
                                <asp:Label ID="lblFatherName" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Guardian Name</div>
                            <div class="detail-value">
                                <asp:Label ID="lblGuardianName" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Guardian Relationship</div>
                            <div class="detail-value">
                                <asp:Label ID="lblGuardianRelationship" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Parent Number</div>
                            <div class="detail-value">
                                <asp:Label ID="lblParentNo" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Father Contact</div>
                            <div class="detail-value">
                                <asp:Label ID="lblFatherContact" runat="server" />
                            </div>
                        </div>

                    </div>
                </div>

                <!-- ADDRESS DETAILS -->

                <div class="details-card">

                    <div class="section-heading">
                        <span>05</span>
                        <h4>Address Information</h4>
                    </div>

                    <div class="details-grid">

                        <div class="detail-item full-width">
                            <div class="detail-label">Current Address</div>
                            <div class="detail-value">
                                <asp:Label ID="lblCurrentAddress" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item full-width">
                            <div class="detail-label">Permanent Address</div>
                            <div class="detail-value">
                                <asp:Label ID="lblPermanentAddress" runat="server" />
                            </div>
                        </div>

                    </div>
                </div>
                
                <!-- Feedback DETAILS -->

                <div class="details-card">

                    <div class="section-heading">
                        <span>06</span>
                        <h4>Feedback History</h4>
                    </div>

                    <div class="details-grid">

                        <div class="detail-item">
                            <div class="detail-label">First Feedback</div>
                            <div class="detail-value">
                                <asp:Label ID="lblff1" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Second Feedback</div>
                            <div class="detail-value">
                                <asp:Label ID="lblff2" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Third Feedback</div>
                            <div class="detail-value">
                                <asp:Label ID="lblff3" runat="server" />
                            </div>
                        </div>

                        <div class="detail-item">
                            <div class="detail-label">Fourth Feedback</div>
                            <div class="detail-value">
                                <asp:Label ID="lblff4" runat="server" />
                            </div>
                        </div>
                                               
                    </div>
                </div>

                <!-- FOOTER BUTTONS -->

                <div class="view-footer">

                    <asp:HyperLink ID="lnkBackBottom" runat="server"
                        NavigateUrl="~/StudentDetails.aspx"
                        CssClass="btn-back-bottom">
                        Back to Students
                    </asp:HyperLink>

                    <asp:HyperLink ID="lnkEditStudent" runat="server"
                        CssClass="btn-edit">
                        Edit Student
                    </asp:HyperLink>

                </div>

            </asp:Panel>

            <asp:Panel ID="pnlNotFound" runat="server"
                Visible="false" CssClass="error-card">

                <h3>Student Not Found</h3>
                <p>The student record does not exist or may have been deleted.</p>

                <asp:HyperLink ID="lnkBackError" runat="server"
                    NavigateUrl="~/StudentDetails.aspx"
                    CssClass="btn-back">
                    Back to Students
                </asp:HyperLink>

            </asp:Panel>

        </div>
    </div>

</asp:Content>
