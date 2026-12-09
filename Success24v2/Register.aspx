<%@ Page Title="" Language="C#" MasterPageFile="~/24.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Success24v2.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script> 
    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            background: #f4f7fb;
            font-family: Arial, Helvetica, sans-serif;
            color: #1f2937;
        }

        .registration-container {
            width: 95%;
            max-width: 1100px;
            margin: 30px auto 50px;
        }

        .page-title {
            margin-bottom: 25px;
        }

        .page-title h1 {
            margin: 0;
            font-size: 42px;
            font-weight: 700;
            color: #111827;
        }

        .page-title h1 span {
            color: #ef4168;
        }

        .page-title p {
            margin: 8px 0 0;
            color: #6b7280;
            font-size: 15px;
        }

        .form-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 18px rgba(0,0,0,.06);
        }

        .section-title {
            font-size: 20px;
            font-weight: 700;
            margin: 0 0 20px;
            color: #111827;
        }

        .section-title span {
            color: #ef4168;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .form-group label {
            font-size: 14px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 7px;
        }

        .required {
            color: #ef4168;
        }

        .form-control {
            width: 100%;
            height: 50px;
            padding: 0 14px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            background: #ffffff;
            color: #1f2937;
            font-size: 14px;
            outline: none;
            transition: border-color .2s ease, box-shadow .2s ease;
        }

        .form-control:focus {
            border-color: #f65a18;
            box-shadow: 0 0 0 3px rgba(246,90,24,.10);
        }

        textarea.form-control {
            height: 110px;
            padding: 12px 14px;
            resize: vertical;
        }

        select.form-control {
            cursor: pointer;
        }

        .address-box {
            min-height: 110px;
        }

        .form-note {
            margin-top: 25px;
            padding: 15px 18px;
            background: #fff7f2;
            border-left: 4px solid #f65a18;
            border-radius: 6px;
            color: #4b5563;
            font-size: 14px;
            line-height: 1.6;
        }

        .form-note strong {
            color: #111827;
        }

        .button-area {
            margin-top: 25px;
            display: flex;
            justify-content: flex-end;
        }

        .btn-submit {
            border: none;
            padding: 13px 30px;
            border-radius: 7px;
            background: linear-gradient(135deg, #ff641b, #e92d36);
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: transform .2s ease, box-shadow .2s ease;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(233,45,54,.20);
        }

        .message {
            display: block;
            margin-top: 15px;
            font-size: 14px;
            font-weight: 600;
        }

        .success-message {
            color: #15803d;
        }

        .error-message {
            color: #dc2626;
        }


        .photo-panel {
            margin-top: 26px;
            padding: 22px;
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            background: #fbfcfe;
        }
        .photo-layout {
            display: grid;
            grid-template-columns: minmax(0, 1fr) 230px;
            gap: 24px;
            align-items: center;
        }
        .camera-frame {
            position: relative;
            width: 100%;
            max-width: 430px;
            aspect-ratio: 4 / 5;
            margin: 0 auto;
            overflow: hidden;
            border: 2px solid #d1d5db;
            border-radius: 10px;
            background: #111827;
        }
        .camera-frame video, .camera-frame img {
            width: 100%; height: 100%; object-fit: cover; display: block;
            transform: scaleX(-1);
        }
        .camera-guide {
            position: absolute; inset: 8% 16%;
            border: 2px dashed rgba(255,255,255,.9);
            border-radius: 48% 48% 42% 42%;
            pointer-events: none;
            box-shadow: 0 0 0 999px rgba(0,0,0,.12);
        }
        .photo-actions { display:flex; flex-wrap:wrap; gap:10px; margin-top:14px; justify-content:center; }
        .photo-btn {
            border:0; border-radius:7px; padding:11px 17px; color:#fff;
            background:#f65a18; font-weight:700; cursor:pointer;
        }
        .photo-btn.secondary { background:#374151; }
        .photo-btn:disabled { opacity:.45; cursor:not-allowed; }
        .photo-status { margin-top:12px; font-size:13px; line-height:1.5; font-weight:600; }
        .photo-status.error { color:#dc2626; }
        .photo-status.success { color:#15803d; }
        .photo-rules { color:#4b5563; font-size:13px; line-height:1.7; }
        .photo-rules ul { padding-left:18px; }
        @media(max-width:768px) {
            .photo-layout { grid-template-columns:1fr; }
            .photo-rules { order:2; }
        }

        @media(max-width:768px) {

            .registration-container {
                width: 94%;
                margin-top: 20px;
            }


            .page-title h1 {
                font-size: 32px;
            }

            .form-card {
                padding: 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
                gap: 16px;
            }

            .form-group.full-width {
                grid-column: auto;
            }

            .button-area {
                justify-content: stretch;
            }

            .btn-submit {
                width: 100%;
            }
        }

    </style>


    <script type="module">
        import { FaceLandmarker, FilesetResolver } from
            "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14";

        const video = document.getElementById("liveCamera");
        const preview = document.getElementById("capturedPreview");
        const guide = document.getElementById("cameraGuide");
        const startBtn = document.getElementById("btnStartCamera");
        const captureBtn = document.getElementById("btnCapturePhoto");
        const retakeBtn = document.getElementById("btnRetakePhoto");
        const statusBox = document.getElementById("photoStatus");
        const hiddenPhoto = document.getElementById("<%= hfPhotoData.ClientID %>");

        let stream = null, landmarker = null, animationId = null;
        let faceIsValid = false, captured = false, lastVideoTime = -1;

        function setStatus(message, type) {
            statusBox.textContent = message;
            statusBox.className = "photo-status " + (type || "");
        }

        async function loadFaceDetector() {
            if (landmarker) return;
            setStatus("Loading face validation model...", "");
            const vision = await FilesetResolver.forVisionTasks(
                "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14/wasm"
            );
            landmarker = await FaceLandmarker.createFromOptions(vision, {
                baseOptions: {
                    modelAssetPath: "https://storage.googleapis.com/mediapipe-models/face_landmarker/face_landmarker/float16/1/face_landmarker.task"
                },
                runningMode: "VIDEO",
                numFaces: 2
            });
        }

        async function startCamera() {
            try {
                if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia)
                    throw new Error("Your browser does not support camera access. Please use a modern browser over HTTPS.");
                startBtn.disabled = true;
                await loadFaceDetector();
                stream = await navigator.mediaDevices.getUserMedia({
                    audio: false,
                    video: { facingMode: "user", width: { ideal: 1280 }, height: { ideal: 720 } }
                });
                video.srcObject = stream;
                await video.play();
                video.style.display = "block";
                preview.style.display = "none";
                guide.style.display = "block";
                captured = false;
                hiddenPhoto.value = "";
                captureBtn.disabled = true;
                setStatus("Camera started. Look straight ahead and move into the center of the guide.", "");
                detectLoop();
            } catch (err) {
                startBtn.disabled = false;
                setStatus(err.message || "Unable to start camera. Please allow camera permission.", "error");
            }
        }

        function detectLoop() {
            if (!stream || captured) return;
            if (video.readyState >= 2 && video.currentTime !== lastVideoTime) {
                lastVideoTime = video.currentTime;
                const result = landmarker.detectForVideo(video, performance.now());
                const faces = result.faceLandmarks || [];
                faceIsValid = false;

                if (faces.length !== 1) {
                    setStatus(faces.length === 0
                        ? "No face detected. Ensure your face is visible and well lit."
                        : "More than one face detected. Keep only your face in the frame.", "error");
                } else {
                    const pts = faces[0];
                    const xs = pts.map(p => p.x), ys = pts.map(p => p.y);
                    const minX = Math.min(...xs), maxX = Math.max(...xs);
                    const minY = Math.min(...ys), maxY = Math.max(...ys);
                    const cx = (minX + maxX) / 2, cy = (minY + maxY) / 2;
                    const fw = maxX - minX, fh = maxY - minY;

                    // Government-form style framing: one face, centered, large enough and fully inside frame.
                    const centered = cx >= 0.40 && cx <= 0.60 && cy >= 0.38 && cy <= 0.62;
                    const suitableSize = fw >= 0.20 && fw <= 0.62 && fh >= 0.28 && fh <= 0.78;
                    const fullyVisible = minX > 0.03 && maxX < 0.97 && minY > 0.03 && maxY < 0.97;

                    if (!fullyVisible) {
                        setStatus("Your full face is not visible. Move slightly back and keep your head inside the frame.", "error");
                    } else if (!centered) {
                        setStatus("Please look straight and keep your face in the center of the frame.", "error");
                    } else if (!suitableSize) {
                        setStatus("Move a little closer or farther away so your face fits naturally in the guide.", "error");
                    } else {
                        faceIsValid = true;
                        setStatus("Face detected and centered. Hold still and capture your photo.", "success");
                    }
                }
                captureBtn.disabled = !faceIsValid;
            }
            animationId = requestAnimationFrame(detectLoop);
        }

        function stopCamera() {
            if (animationId) cancelAnimationFrame(animationId);
            animationId = null;
            if (stream) stream.getTracks().forEach(track => track.stop());
            stream = null;
        }

        function capturePhoto() {
            if (!faceIsValid || !stream) {
                setStatus("Please position one clear, centered face before capturing.", "error");
                return;
            }
            const vw = video.videoWidth, vh = video.videoHeight;
            if (!vw || !vh) {
                setStatus("Camera is not ready. Please try again.", "error");
                return;
            }

            // Crop the camera feed to a portrait 4:5 photograph.
            const cropWidth = Math.min(vw, vh * 0.8);
            const sx = (vw - cropWidth) / 2;
            const canvas = document.createElement("canvas");
            canvas.width = 720; canvas.height = 900;
            const ctx = canvas.getContext("2d");
            ctx.save();
            ctx.translate(canvas.width, 0);
            ctx.scale(-1, 1);
            ctx.drawImage(video, sx, 0, cropWidth, vh, 0, 0, canvas.width, canvas.height);
            ctx.restore();

            const dataUrl = canvas.toDataURL("image/jpeg", 0.88);
            if (dataUrl.length > 2_500_000) {
                setStatus("Captured image is too large. Please try again.", "error");
                return;
            }
            hiddenPhoto.value = dataUrl;
            preview.src = dataUrl;
            preview.style.display = "block";
            video.style.display = "none";
            guide.style.display = "none";
            captured = true;
            captureBtn.disabled = true;
            retakeBtn.style.display = "inline-block";
            startBtn.style.display = "none";
            stopCamera();
            setStatus("Photo captured successfully. Review it before submitting the registration.", "success");
        }

        function retakePhoto() {
            hiddenPhoto.value = "";
            preview.removeAttribute("src");
            preview.style.display = "none";
            retakeBtn.style.display = "none";
            startBtn.style.display = "inline-block";
            captureBtn.disabled = true;
            captured = false;
            faceIsValid = false;
            setStatus("Start your camera to capture a new photo.", "");
            startCamera();
        }

        startBtn.addEventListener("click", startCamera);
        captureBtn.addEventListener("click", capturePhoto);
        retakeBtn.addEventListener("click", retakePhoto);

        // Do not allow submission without a captured camera image.
const form = document.getElementById("<%= btnRegister.ClientID %>").form;
form.addEventListener("submit", function(e) {
    if (!hiddenPhoto.value) {
        e.preventDefault();
        setStatus("Please capture your live profile photo before submitting.", "error");
        document.querySelector(".photo-panel").scrollIntoView({ behavior: "smooth", block: "center" });
    }
});
        window.addEventListener("beforeunload", stopCamera);
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="registration-container">

        <!-- PAGE HEADER -->

        <div class="page-title">

            <h1>
                <span>Registration</span> Form
            </h1>

            <p>
                Please provide the following details for registration.
            </p>

        </div>


        <!-- FORM -->

        <div class="form-card">

            <h2 class="section-title">
                Required <span>Details</span>
            </h2>


            <div class="form-grid">


                <!-- FIRST NAME -->

                <div class="form-group">

                    <label>
                        First Name
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtFirstName"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter your first name"
                        MaxLength="50">
                    </asp:TextBox>

                </div>


                <!-- LAST NAME -->

                <div class="form-group">

                    <label>
                        Last Name
                    </label>

                    <asp:TextBox
                        ID="txtLastName"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter your last name"
                        MaxLength="50">
                    </asp:TextBox>

                </div>


                <!-- DATE OF BIRTH -->

                <div class="form-group">

                    <label>
                        Date of Birth
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtDOB"
                        runat="server"
                        TextMode="SingleLine"
                        CssClass="form-control"
                        placeholder="DD/MM/YYYY"
                        MaxLength="10"
                        inputmode="numeric">
                    </asp:TextBox>

                </div>


                <!-- GRADUATION QUALIFICATION -->

                <div class="form-group">

                    <label>
                        Graduation Qualification
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtGraduation"
                        runat="server"
                        CssClass="form-control"
                        placeholder="e.g. B.Tech, BCA, B.Sc">
                    </asp:TextBox>

                </div>


                <!-- COURSE -->

                <div class="form-group">

                    <label>
                        Course
                        <span class="required">*</span>
                    </label>

                    <asp:DropDownList
                        ID="ddlCourse"
                        runat="server"
                        CssClass="form-control">

                        <asp:ListItem
                            Value=""
                            Text="Select Course">
                        </asp:ListItem>

                        <asp:ListItem
                            Value="Data Engineer"
                            Text="Data Engineer">
                        </asp:ListItem>

                        <asp:ListItem
                            Value="Data Scientist"
                            Text="Data Scientist">
                        </asp:ListItem>

                        <asp:ListItem
                            Value="Cyber Security"
                            Text="Cyber Security">
                        </asp:ListItem>

                        <asp:ListItem
                            Value="Cloud Computing"
                            Text="Cloud Computing">
                        </asp:ListItem>

                        <asp:ListItem
                            Value="DevOps Engineer"
                            Text="DevOps Engineer">
                        </asp:ListItem>

                        <asp:ListItem
                            Value="Software Test Engineer"
                            Text="Software Testing">
                        </asp:ListItem>

                    </asp:DropDownList>

                </div>


                <!-- GRADUATION PASSOUT -->

                <div class="form-group">

                    <label>
                        Graduation Passout Year
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtGraduationYear"
                        runat="server"
                        TextMode="Number"
                        CssClass="form-control"
                        placeholder="e.g. 2024"
                        MaxLength="4">
                    </asp:TextBox>

                </div>


                <!-- MASTERS QUALIFICATION -->

                <div class="form-group">

                    <label>
                        Masters Qualification
                    </label>

                    <asp:TextBox
                        ID="txtMasters"
                        runat="server"
                        CssClass="form-control"
                        placeholder="If applicable">
                    </asp:TextBox>

                </div>


                <!-- MASTERS PASSOUT -->

                <div class="form-group">

                    <label>
                        Masters Passout Year
                    </label>

                    <asp:TextBox
                        ID="txtMastersYear"
                        runat="server"
                        TextMode="Number"
                        CssClass="form-control"
                        placeholder="If applicable"
                        MaxLength="4">
                    </asp:TextBox>

                </div>


                <!-- PRIMARY MOBILE -->

                <div class="form-group">

                    <label>
                        Primary Mobile Number
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtPrimaryMobile"
                        runat="server"
                        TextMode="SingleLine"
                        CssClass="form-control"
                        placeholder="Enter 10 digit mobile number"
                        MaxLength="10"
                        inputmode="numeric">
                    </asp:TextBox>

                </div>


                <!-- WHATSAPP -->

                <div class="form-group">

                    <label>
                        WhatsApp Number
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtWhatsApp"
                        runat="server"
                        TextMode="SingleLine"
                        CssClass="form-control"
                        placeholder="Enter 10 digit WhatsApp number"
                        MaxLength="10"
                        inputmode="numeric">
                    </asp:TextBox>

                </div>


                <!-- SECONDARY MOBILE -->

                <div class="form-group">

                    <label>
                        Secondary Mobile Number
                    </label>

                    <asp:TextBox
                        ID="txtSecondaryMobile"
                        runat="server"
                        TextMode="SingleLine"
                        CssClass="form-control"
                        placeholder="If applicable"
                        MaxLength="10"
                        inputmode="numeric">
                    </asp:TextBox>

                </div>


                <!-- PRIMARY EMAIL -->

                <div class="form-group">

                    <label>
                        Primary Email Address
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtPrimaryEmail"
                        runat="server"
                        TextMode="Email"
                        CssClass="form-control"
                        placeholder="example@gmail.com">
                    </asp:TextBox>

                </div>


                <!-- SECONDARY EMAIL -->

                <div class="form-group">

                    <label>
                        Secondary Email Address
                    </label>

                    <asp:TextBox
                        ID="txtSecondaryEmail"
                        runat="server"
                        TextMode="Email"
                        CssClass="form-control"
                        placeholder="example@yahoo.com">
                    </asp:TextBox>

                </div>


                <!-- FATHER NAME -->

                <div class="form-group">

                    <label>
                        Father Name
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtFatherName"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter father's name"
                        MaxLength="100">
                    </asp:TextBox>

                </div>
                 <!-- FATHER NAME -->

                 <div class="form-group">

                     <label>
                         Father Contact
                         <span class="required">*</span>
                     </label>

                    <asp:TextBox
                        ID="txtfno"
                        runat="server"
                        TextMode="SingleLine"
                        CssClass="form-control"
                        placeholder="Enter 10 digit father's contact number"
                        MaxLength="10"
                        inputmode="numeric">
                    </asp:TextBox>

                 </div>


                <!-- GUARDIAN NAME -->

                <div class="form-group">

                    <label>
                        Guardian Name
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtGuardianName"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter guardian name"
                        MaxLength="100">
                    </asp:TextBox>

                </div>


                <!-- GUARDIAN RELATIONSHIP -->

                <div class="form-group">

                    <label>
                        Guardian Relationship
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtGuardianRelationship"
                        runat="server"
                        CssClass="form-control"
                        placeholder="e.g. Uncle, Brother"
                        MaxLength="50">
                    </asp:TextBox>

                </div>


                <!-- GUARDIAN CONTACT -->

                <div class="form-group">

                    <label>
                        Guardian Contact Number
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtGuardianContact"
                        runat="server"
                        TextMode="SingleLine"
                        CssClass="form-control"
                        placeholder="Enter 10 digit contact number"
                        MaxLength="10"
                        inputmode="numeric">
                    </asp:TextBox>

                </div>


                <!-- CURRENT ADDRESS -->

                <div class="form-group full-width">

                    <label>
                        Full Current Address
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtCurrentAddress"
                        runat="server"
                        TextMode="MultiLine"
                        CssClass="form-control address-box"
                        placeholder="Enter your complete current address">
                    </asp:TextBox>

                </div>


                <!-- PERMANENT ADDRESS -->

                <div class="form-group full-width">

                    <label>
                        Full Permanent Address
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtPermanentAddress"
                        runat="server"
                        TextMode="MultiLine"
                        CssClass="form-control address-box"
                        placeholder="Enter your complete permanent address">
                    </asp:TextBox>

                </div>


                <!-- REFERENCE -->

                <div class="form-group full-width">

                    <label>
                        Reference
                        <span class="required">*</span>
                    </label>

                    <asp:TextBox
                        ID="txtReference"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Name / Old Candidate">
                    </asp:TextBox>

                </div>

            </div>

            <!-- LIVE PROFILE PHOTO CAPTURE -->
            <div class="photo-panel">
                <h2 class="section-title">Upload Your <span>Profile Photo</span></h2>
                <p style="color:#6b7280;font-size:14px;margin-top:-10px;">
                    Capture a recent live photograph using your camera. Uploaded gallery photos are not accepted.
                </p>
                <div class="photo-layout">
                    <div>
                        <div class="camera-frame">
                            <video id="liveCamera" autoplay playsinline muted></video>
                            <img id="capturedPreview" alt="Captured profile photo" style="display:none;" />
                            <div class="camera-guide" id="cameraGuide"></div>
                        </div>
                        <div class="photo-actions">
                            <button type="button" id="btnStartCamera" class="photo-btn">Start Camera</button>
                            <button type="button" id="btnCapturePhoto" class="photo-btn" disabled>Capture Photo</button>
                            <button type="button" id="btnRetakePhoto" class="photo-btn secondary" style="display:none;">Retake</button>
                        </div>
                        <div id="photoStatus" class="photo-status" aria-live="polite">
                            Start your camera and position your face inside the guide.
                        </div>
                    </div>
                    <div class="photo-rules">
                        <strong>Photo requirements</strong>
                        <ul>
                            <li>Only one face must be visible.</li>
                            <li>Look straight at the camera.</li>
                            <li>Keep your face centered and fully visible.</li>
                            <li>Use a plain, well-lit background.</li>
                            <li>Remove masks, caps and sunglasses.</li>
                            <li>Keep the camera steady and avoid blur.</li>
                        </ul>
                        <p><strong>Note:</strong> Camera access requires HTTPS (or localhost) and your permission.</p>
                    </div>
                </div>
                <asp:HiddenField ID="hfPhotoData" runat="server" />
            </div>

            <!-- WHATSAPP NOTE -->

            <div class="form-note">

                <strong>Registration Instructions:</strong>

                Please provide all the above details correctly.
                After completing the registration, the required
                details will be used for registration verification.

            </div>


            <!-- BUTTON -->

            <div class="button-area">

                <asp:Button
                    ID="btnRegister"
                    runat="server"
                    Text="Submit Registration"
                    CssClass="btn-submit"
                    OnClick="btnRegister_Click" />

            </div>


            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="message">
            </asp:Label>

        </div>

    </div>

     <!-- ==========================================
         FORM INPUT VALIDATION JAVASCRIPT
    =========================================== -->

    <script>

        document.addEventListener("DOMContentLoaded", function () {

            // ==========================================
            // MOBILE NUMBERS - ONLY 10 DIGITS
            // ==========================================

            var mobileFields = [
                "<%= txtPrimaryMobile.ClientID %>",
                "<%= txtWhatsApp.ClientID %>",
                "<%= txtSecondaryMobile.ClientID %>",
                "<%= txtGuardianContact.ClientID %>"
            ];

            mobileFields.forEach(function (id) {

                var input = document.getElementById(id);

                if (input) {

                    input.setAttribute("maxlength", "10");
                    input.setAttribute("inputmode", "numeric");

                    input.addEventListener("input", function () {

                        // Remove everything except numbers
                        this.value = this.value.replace(/[^0-9]/g, "");

                        // Maximum 10 digits
                        if (this.value.length > 10) {
                            this.value = this.value.substring(0, 10);
                        }

                    });

                }

            });


            // ==========================================
            // NAME FIELDS - ONLY ALPHABETS AND SPACE
            // ==========================================

            var nameFields = [
                "<%= txtFirstName.ClientID %>",
                "<%= txtLastName.ClientID %>",
                "<%= txtFatherName.ClientID %>",
                "<%= txtGuardianName.ClientID %>",
                "<%= txtGuardianRelationship.ClientID %>"
            ];

            nameFields.forEach(function (id) {

                var input = document.getElementById(id);

                if (input) {

                    input.addEventListener("input", function () {

                        // Allow A-Z, a-z and spaces only
                        this.value = this.value.replace(/[^A-Za-z ]/g, "");

                    });

                }

            });



            // ==========================================
            // DOB - AUTO FORMAT DD/MM/YYYY
            // Works with mobile numeric keyboards
            // ==========================================

            var dobInput = document.getElementById(
                "<%= txtDOB.ClientID %>"
            );

            if (dobInput) {
                dobInput.setAttribute("type", "text");
                dobInput.setAttribute("maxlength", "10");
                dobInput.setAttribute("placeholder", "DD/MM/YYYY");
                dobInput.setAttribute("inputmode", "numeric");
                dobInput.setAttribute("autocomplete", "bday");

                dobInput.addEventListener("input", function () {
                    // Keep digits only; mobile keyboards need not show /
                    var digits = this.value.replace(/\D/g, "").substring(0, 8);

                    if (digits.length > 4) {
                        this.value = digits.substring(0, 2) + "/" +
                            digits.substring(2, 4) + "/" +
                            digits.substring(4, 8);
                    } else if (digits.length > 2) {
                        this.value = digits.substring(0, 2) + "/" +
                            digits.substring(2, 4);
                    } else {
                        this.value = digits;
                    }
                });
            }

            // ==========================================
            // PASSOUT YEAR - ONLY 4 DIGITS
            // ==========================================

            var yearFields = [
                "<%= txtGraduationYear.ClientID %>",
                "<%= txtMastersYear.ClientID %>"
            ];

            yearFields.forEach(function(id) {

                var input = document.getElementById(id);

                if (input) {

                    input.setAttribute("maxlength", "4");
                    input.setAttribute("inputmode", "numeric");

                    input.addEventListener("input", function() {

                        // Allow numbers only
                        this.value = this.value.replace(/[^0-9]/g, "");

                        // Maximum 4 digits
                        if (this.value.length > 4) {
                            this.value = this.value.substring(0, 4);
                        }

                    });

                }

            });

        });

    </script>

    <script type="module">
        import { FaceLandmarker, FilesetResolver } from
            "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14";

        const video = document.getElementById("liveCamera");
        const preview = document.getElementById("capturedPreview");
        const guide = document.getElementById("cameraGuide");
        const startBtn = document.getElementById("btnStartCamera");
        const captureBtn = document.getElementById("btnCapturePhoto");
        const retakeBtn = document.getElementById("btnRetakePhoto");
        const statusBox = document.getElementById("photoStatus");
        const hiddenPhoto = document.getElementById("<%= hfPhotoData.ClientID %>");

        let stream = null, landmarker = null, animationId = null;
        let faceIsValid = false, captured = false, lastVideoTime = -1;

        function setStatus(message, type) {
            statusBox.textContent = message;
            statusBox.className = "photo-status " + (type || "");
        }

        async function loadFaceDetector() {
            if (landmarker) return;
            setStatus("Loading face validation model...", "");
            const vision = await FilesetResolver.forVisionTasks(
                "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@0.10.14/wasm"
            );
            landmarker = await FaceLandmarker.createFromOptions(vision, {
                baseOptions: {
                    modelAssetPath: "https://storage.googleapis.com/mediapipe-models/face_landmarker/face_landmarker/float16/1/face_landmarker.task"
                },
                runningMode: "VIDEO",
                numFaces: 2
            });
        }

        async function startCamera() {
            try {
                if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia)
                    throw new Error("Your browser does not support camera access. Please use a modern browser over HTTPS.");
                startBtn.disabled = true;
                await loadFaceDetector();
                stream = await navigator.mediaDevices.getUserMedia({
                    audio: false,
                    video: { facingMode: "user", width: { ideal: 1280 }, height: { ideal: 720 } }
                });
                video.srcObject = stream;
                await video.play();
                video.style.display = "block";
                preview.style.display = "none";
                guide.style.display = "block";
                captured = false;
                hiddenPhoto.value = "";
                captureBtn.disabled = true;
                setStatus("Camera started. Look straight ahead and move into the center of the guide.", "");
                detectLoop();
            } catch (err) {
                startBtn.disabled = false;
                setStatus(err.message || "Unable to start camera. Please allow camera permission.", "error");
            }
        }

        function detectLoop() {
            if (!stream || captured) return;
            if (video.readyState >= 2 && video.currentTime !== lastVideoTime) {
                lastVideoTime = video.currentTime;
                const result = landmarker.detectForVideo(video, performance.now());
                const faces = result.faceLandmarks || [];
                faceIsValid = false;

                if (faces.length !== 1) {
                    setStatus(faces.length === 0
                        ? "No face detected. Ensure your face is visible and well lit."
                        : "More than one face detected. Keep only your face in the frame.", "error");
                } else {
                    const pts = faces[0];
                    const xs = pts.map(p => p.x), ys = pts.map(p => p.y);
                    const minX = Math.min(...xs), maxX = Math.max(...xs);
                    const minY = Math.min(...ys), maxY = Math.max(...ys);
                    const cx = (minX + maxX) / 2, cy = (minY + maxY) / 2;
                    const fw = maxX - minX, fh = maxY - minY;

                    // Government-form style framing: one face, centered, large enough and fully inside frame.
                    const centered = cx >= 0.40 && cx <= 0.60 && cy >= 0.38 && cy <= 0.62;
                    const suitableSize = fw >= 0.20 && fw <= 0.62 && fh >= 0.28 && fh <= 0.78;
                    const fullyVisible = minX > 0.03 && maxX < 0.97 && minY > 0.03 && maxY < 0.97;

                    if (!fullyVisible) {
                        setStatus("Your full face is not visible. Move slightly back and keep your head inside the frame.", "error");
                    } else if (!centered) {
                        setStatus("Please look straight and keep your face in the center of the frame.", "error");
                    } else if (!suitableSize) {
                        setStatus("Move a little closer or farther away so your face fits naturally in the guide.", "error");
                    } else {
                        faceIsValid = true;
                        setStatus("Face detected and centered. Hold still and capture your photo.", "success");
                    }
                }
                captureBtn.disabled = !faceIsValid;
            }
            animationId = requestAnimationFrame(detectLoop);
        }

        function stopCamera() {
            if (animationId) cancelAnimationFrame(animationId);
            animationId = null;
            if (stream) stream.getTracks().forEach(track => track.stop());
            stream = null;
        }

        function capturePhoto() {
            if (!faceIsValid || !stream) {
                setStatus("Please position one clear, centered face before capturing.", "error");
                return;
            }
            const vw = video.videoWidth, vh = video.videoHeight;
            if (!vw || !vh) {
                setStatus("Camera is not ready. Please try again.", "error");
                return;
            }

            // Crop the camera feed to a portrait 4:5 photograph.
            const cropWidth = Math.min(vw, vh * 0.8);
            const sx = (vw - cropWidth) / 2;
            const canvas = document.createElement("canvas");
            canvas.width = 720; canvas.height = 900;
            const ctx = canvas.getContext("2d");
            ctx.save();
            ctx.translate(canvas.width, 0);
            ctx.scale(-1, 1);
            ctx.drawImage(video, sx, 0, cropWidth, vh, 0, 0, canvas.width, canvas.height);
            ctx.restore();

            const dataUrl = canvas.toDataURL("image/jpeg", 0.88);
            if (dataUrl.length > 2_500_000) {
                setStatus("Captured image is too large. Please try again.", "error");
                return;
            }
            hiddenPhoto.value = dataUrl;
            preview.src = dataUrl;
            preview.style.display = "block";
            video.style.display = "none";
            guide.style.display = "none";
            captured = true;
            captureBtn.disabled = true;
            retakeBtn.style.display = "inline-block";
            startBtn.style.display = "none";
            stopCamera();
            setStatus("Photo captured successfully. Review it before submitting the registration.", "success");
        }

        function retakePhoto() {
            hiddenPhoto.value = "";
            preview.removeAttribute("src");
            preview.style.display = "none";
            retakeBtn.style.display = "none";
            startBtn.style.display = "inline-block";
            captureBtn.disabled = true;
            captured = false;
            faceIsValid = false;
            setStatus("Start your camera to capture a new photo.", "");
            startCamera();
        }

        startBtn.addEventListener("click", startCamera);
        captureBtn.addEventListener("click", capturePhoto);
        retakeBtn.addEventListener("click", retakePhoto);

        // Do not allow submission without a captured camera image.
        const form = document.getElementById("<%= btnRegister.ClientID %>").form;
        form.addEventListener("submit", function (e) {
            if (!hiddenPhoto.value) {
                e.preventDefault();
                setStatus("Please capture your live profile photo before submitting.", "error");
                document.querySelector(".photo-panel").scrollIntoView({ behavior: "smooth", block: "center" });
            }
        });
        window.addEventListener("beforeunload", stopCamera);
    </script>

</asp:Content>
