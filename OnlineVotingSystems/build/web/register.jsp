<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Online Voting System</title>
    <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate" />
    <meta http-equiv="Pragma" content="no-cache" />
    <meta http-equiv="Expires" content="0" />
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <script src="https://cdn.jsdelivr.net/npm/face-api.js@0.22.2/dist/face-api.min.js"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
            display: flex;
            height: 100vh;
        }
        .split-layout {
            display: flex;
            width: 100%;
        }
        .left-panel {
            flex: 1;
            background-color: #2c3e50;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
            color: white;
            text-align: center;
        }
        .quote-box h1 {
            font-size: 32px;
            margin-bottom: 20px;
            font-weight: bold;
        }
        .quote-box p {
            font-size: 16px;
            opacity: 0.9;
        }
        .right-panel {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: #ecf0f1;
            padding: 20px;
        }
        .container {
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            width: 100%;
            max-width: 450px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        h2 { 
            text-align: center; 
            font-size: 24px; 
            margin-bottom: 5px;
            color: #333;
        }
        .subtitle {
            color: #7f8c8d;
            text-align: center; 
            font-size: 14px; 
            margin-bottom: 25px;
        }
        .error {
            background-color: #f8d7da;
            color: #721c24;
            padding: 10px; 
            border-radius: 4px;
            text-align: center; 
            margin-bottom: 20px; 
            font-size: 14px;
            border: 1px solid #f5c6cb;
        }
        .info-box {
            background-color: #d4edda;
            color: #155724;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
            font-size: 13px;
            text-align: center;
            border: 1px solid #c3e6cb;
        }
        .form-group { margin-bottom: 20px; }
        label {
            color: #333;
            font-size: 13px; 
            font-weight: bold;
            display: block; 
            margin-bottom: 8px;
        }
        input[type="text"] {
            width: 100%; 
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
        }
        .video-wrap {
            margin-top: 10px;
            border-radius: 4px; 
            overflow: hidden;
            display: none;
            border: 1px solid #ccc;
        }
        video {
            width: 100%; display: block;
        }
        canvas { display: none; }
        .preview-img {
            width: 100%; 
            border-radius: 4px;
            margin-top: 10px; display: none;
            border: 1px solid #ccc;
        }
        .cam-buttons { display: flex; gap: 10px; margin-top: 10px; }
        .cam-btn {
            flex: 1; padding: 10px; border: none;
            border-radius: 4px; font-size: 13px;
            font-weight: bold; cursor: pointer;
        }
        .btn-open {
            background-color: #bdc3c7;
            color: #2c3e50;
        }
        .btn-capture {
            background-color: #2ecc71;
            color: white;
            display: none;
        }
        .btn-retake {
            background-color: #e74c3c;
            color: white;
            display: none;
        }
        .status-msg {
            font-size: 12px; margin-top: 8px;
            padding: 8px; border-radius: 4px;
        }
        .status-ok { color: #155724; background-color: #d4edda; }
        .status-info { color: #383d41; background-color: #e2e3e5; }
        .status-err { color: #721c24; background-color: #f8d7da; }
        .submit-btn {
            width: 100%; padding: 14px;
            background-color: #3498db;
            color: white; border: none; border-radius: 4px;
            font-size: 16px; font-weight: bold;
            cursor: pointer; margin-top: 15px;
        }
        .submit-btn:hover {
            background-color: #2980b9;
        }
        .divider {
            border-top: 1px solid #eee;
            margin: 20px 0;
        }
        .login-link {
            text-align: center;
            font-size: 14px;
        }
        .login-link a {
            color: #2ecc71; text-decoration: none; font-weight: bold;
        }
        @media (max-width: 768px) {
            .split-layout { flex-direction: column; }
            .left-panel { display: none; }
            .right-panel { padding: 15px; }
        }
    </style>
</head>
<body>
<div class="split-layout">
    <div class="left-panel">
        <div class="quote-box">
            <h1>"Democracy is not a state.<br>It is an act."</h1>
            <p>Every vote mathematically counts. Secure your voice.</p>
        </div>
    </div>
    
    <div class="right-panel">
        <div class="container">
            <h2>Create Voter Profile</h2>

            <% String error = (String) request.getAttribute("error"); %>
            <% if (error != null) { %>
                <div class="error"><%= error %></div>
            <% } %>

    <form action="RegisterServlet" method="post"
          enctype="multipart/form-data" id="regForm">

        <div class="form-group">
            <label>FULL NAME</label>
            <input type="text" name="name"
                   placeholder="Enter your full name" required/>
        </div>

        <div class="form-group">
            <label>VOTER ID</label>
            <input type="text" name="userId" id="userIdInput"
                   placeholder="Enter your voter ID" onkeyup="checkUserId()" required/>
            <div id="userIdFeedback" style="font-size: 13px; margin-top: 5px; font-weight: bold;"></div>
        </div>

        <div class="form-group">
            <label>MANTRA MFS110 SCANNER</label>
            <input type="hidden" name="fingerprintData" id="fpTemplateInput"/>
            <input type="hidden" name="fingerprintImage" id="fpImageInput"/>
            
            <div style="display:flex; gap:10px; margin-top:5px;">
                <button type="button" class="cam-btn btn-open" onclick="captureFingerprint('register')">
                    Scan Fingerprint
                </button>
            </div>
            <img id="fpImagePreview" style="display:none; width:100px; height:130px; margin-top:10px; border-radius:8px; border:1px solid rgba(255,255,255,0.2);" />
            <p id="fpStatus" class="status-msg status-info">Scanner ready. Click Scan Fingerprint.</p>
        </div>

        <div class="form-group">
            <label>FACE RECOGNITION (Live Camera)</label>

            <div class="video-wrap" id="videoWrap">
                <video id="faceVideo" autoplay playsinline></video>
            </div>

            <canvas id="captureCanvas" width="320" height="240"></canvas>
            <img id="facePreview" class="preview-img" alt="Face"/>
            <div id="featureGrid" style="display:none; grid-template-columns: repeat(3, 1fr); gap: 5px; margin-top: 10px; padding: 5px; background: rgba(0,0,0,0.02); border-radius: 6px; border: 1px dashed #ccc;"></div>
            <input type="hidden" name="faceDescriptor"
                   id="faceDescriptorInput"/>

            <div class="cam-buttons">
                <button type="button" class="cam-btn btn-open"
                        id="openBtn" onclick="openCamera()">
                    Open Camera
                </button>
                <button type="button" class="cam-btn btn-capture"
                        id="captureBtn" onclick="captureFace()">
                    Capture Face
                </button>
                <button type="button" class="cam-btn btn-retake"
                        id="retakeBtn" onclick="retake()">
                    Retake
                </button>
            </div>

            <p class="status-msg status-info" id="faceStatus">
                Loading face models...
            </p>
        </div>

        <button type="submit" class="submit-btn" id="registerSubmitBtn"
                onclick="return validateForm()">
            Register Now
        </button>
    </form>

    <hr class="divider">
    <div class="login-link">
        Already registered? <a href="login.jsp">Login here</a>
    </div>
        </div>
    </div>
</div>

<script>
var stream = null;
var faceCaptured = false;
var modelsLoaded = false;

function checkUserId() {
    const uid = document.getElementById('userIdInput').value.trim();
    const feedback = document.getElementById('userIdFeedback');
    const submitBtn = document.getElementById('registerSubmitBtn');
    
    if (uid.length === 0) {
        if(feedback) feedback.innerHTML = "";
        if(submitBtn) { submitBtn.disabled = false; submitBtn.style.opacity = "1"; submitBtn.innerText = "Register Now"; }
        return;
    }
    
    fetch("CheckUserServlet?userId=" + encodeURIComponent(uid))
        .then(r => r.text())
        .then(txt => {
            if (txt.trim() === "EXISTS") {
                if(feedback) {
                    feedback.innerHTML = "❌ This Voter ID is already registered!";
                    feedback.style.color = "#e74c3c";
                }
                if(submitBtn) { 
                    submitBtn.disabled = true; 
                    submitBtn.style.opacity = "0.5"; 
                    submitBtn.innerText = "ID Already Exists"; 
                }
            } else {
                if(feedback) {
                    feedback.innerHTML = "✅ Voter ID is Available";
                    feedback.style.color = "#2ecc71";
                }
                if(submitBtn) { 
                    submitBtn.disabled = false; 
                    submitBtn.style.opacity = "1"; 
                    submitBtn.innerText = "Register Now"; 
                }
            }
        })
        .catch(e => console.error(e));
}

async function loadModels() {
    try {
        const MODEL_URL = 'https://justadudewhohacks.github.io' +
                         '/face-api.js/models';
        await faceapi.nets.tinyFaceDetector
                          .loadFromUri(MODEL_URL);
        await faceapi.nets.faceLandmark68Net
                          .loadFromUri(MODEL_URL);
        await faceapi.nets.faceRecognitionNet
                          .loadFromUri(MODEL_URL);
        modelsLoaded = true;
        document.getElementById('faceStatus').innerText =
            'Ready! Click Open Camera';
        document.getElementById('faceStatus').className =
            'status-msg status-ok';
    } catch(e) {
        document.getElementById('faceStatus').innerText =
            'Model load failed: ' + e.message;
        document.getElementById('faceStatus').className =
            'status-msg status-err';
    }
}

loadModels();

async function openCamera() {
    if (!modelsLoaded) {
        document.getElementById('faceStatus').innerText =
            '⏳ Please wait - models still loading...';
        return;
    }
    try {
        stream = await navigator.mediaDevices
                               .getUserMedia({ video: true });
        document.getElementById('faceVideo').srcObject = stream;
        document.getElementById('videoWrap').style.display = 'block';
        document.getElementById('openBtn').style.display = 'none';
        document.getElementById('captureBtn').style.display = 'block';
        document.getElementById('facePreview').style.display = 'none';
        document.getElementById('retakeBtn').style.display = 'none';
        document.getElementById('faceStatus').innerText =
            'Position your face clearly and click Capture!';
        document.getElementById('faceStatus').className =
            'status-msg status-info';
    } catch(e) {
        document.getElementById('faceStatus').innerText =
            'Camera access denied!';
        document.getElementById('faceStatus').className =
            'status-msg status-err';
    }
}

async function captureFace() {
    let video = document.getElementById('faceVideo');

    document.getElementById('faceStatus').innerText =
        'Detecting face...';

    const detection = await faceapi
        .detectSingleFace(video,
            new faceapi.TinyFaceDetectorOptions())
        .withFaceLandmarks()
        .withFaceDescriptor();

    if (!detection) {
        document.getElementById('faceStatus').innerText =
            'No face detected! Position clearly and try again';
        document.getElementById('faceStatus').className =
            'status-msg status-err';
        return;
    }

    const descriptor = Array.from(detection.descriptor);
    document.getElementById('faceDescriptorInput').value =
        JSON.stringify(descriptor);

    const displaySize = { width: video.videoWidth, height: video.videoHeight };
    
    // Create a new canvas matching the video's exact camera resolution
    let canvas = document.createElement('canvas');
    canvas.width = displaySize.width;
    canvas.height = displaySize.height;
    
    // Draw the actual camera image onto the canvas FIRST
    canvas.getContext('2d').drawImage(video, 0, 0, canvas.width, canvas.height);
    
    // Overlay AI Features (Detections & 68 Landmarks) onto the captured image
    const resizedDetections = faceapi.resizeResults(detection, displaySize);
    faceapi.draw.drawDetections(canvas, resizedDetections);
    faceapi.draw.drawFaceLandmarks(canvas, resizedDetections);

    document.getElementById('facePreview').src = canvas.toDataURL('image/jpeg');
    document.getElementById('facePreview').style.display = 'block';

    if (stream) {
        stream.getTracks().forEach(t => t.stop());
        stream = null;
    }

    document.getElementById('videoWrap').style.display = 'none';
    document.getElementById('captureBtn').style.display = 'none';
    document.getElementById('openBtn').style.display = 'none';
    document.getElementById('retakeBtn').style.display = 'block';
    // Generate a visual representation of the numerical feature vector
    const shortDesc = descriptor.slice(0, 5).map(n => n.toFixed(3)).join(', ') + " ...";
    document.getElementById('faceStatus').innerHTML =
        '<b>Face captured successfully!</b><br>Detected 68 Facial Landmarks.<br>Extracted Features: <code>[' + shortDesc + ']</code> (128-Point Vector)';
    document.getElementById('faceStatus').className =
        'status-msg status-ok';
    faceCaptured = true;

    // Feature topological breakdown into specific crops for demonstration
    const featuresGrid = document.getElementById('featureGrid');
    featuresGrid.innerHTML = ''; 
    featuresGrid.style.display = 'grid';

    function addFeatureImg(points, label) {
        if (!points || points.length === 0) return;
        let minX = Math.min(...points.map(p => p.x));
        let maxX = Math.max(...points.map(p => p.x));
        let minY = Math.min(...points.map(p => p.y));
        let maxY = Math.max(...points.map(p => p.y));
        
        let pad = 12; // safety padding around features
        minX = Math.max(0, minX - pad);
        minY = Math.max(0, minY - pad);
        maxX = Math.min(canvas.width, maxX + pad);
        maxY = Math.min(canvas.height, maxY + pad);
        
        let w = maxX - minX;
        let h = maxY - minY;
        if(w <= 0 || h <= 0) return;
        
        let tCanvas = document.createElement('canvas');
        tCanvas.width = w;
        tCanvas.height = h;
        let ctx = tCanvas.getContext('2d');
        // Slice the feature directly from the canvas containing the landmark drawing overlay
        ctx.drawImage(canvas, minX, minY, w, h, 0, 0, w, h);
        
        let box = document.createElement('div');
        box.style.textAlign = 'center';
        
        let img = document.createElement('img');
        img.src = tCanvas.toDataURL('image/jpeg');
        img.style.maxWidth = '100%';
        img.style.height = '45px';
        img.style.objectFit = 'contain';
        img.style.border = '1px solid #1abc9c';
        img.style.borderRadius = '4px';
        img.style.background = '#fff';
        img.style.padding = '2px';
        
        let lbl = document.createElement('div');
        lbl.innerText = label;
        lbl.style.fontSize = '10px';
        lbl.style.fontWeight = 'bold';
        lbl.style.color = '#fff';
        lbl.style.background = '#34495e';
        lbl.style.marginTop = '2px';
        lbl.style.borderRadius = '3px';
        
        box.appendChild(img);
        box.appendChild(lbl);
        featuresGrid.appendChild(box);
    }

    const marks = resizedDetections.landmarks;
    addFeatureImg(marks.getRightEye(), 'Left Eye'); // Flipped due to camera mirroring
    addFeatureImg(marks.getLeftEye(), 'Right Eye');
    addFeatureImg(marks.getNose(), 'Nose');
    addFeatureImg(marks.getRightEyeBrow(), 'L. Eyebrow');
    addFeatureImg(marks.getLeftEyeBrow(), 'R. Eyebrow');
    addFeatureImg(marks.getMouth(), 'Lip / Mouth');
    addFeatureImg(marks.getJawOutline().slice(5, 12), 'Jaw / Chin');
}

function retake() {
    document.getElementById('facePreview').style.display = 'none';
    document.getElementById('featureGrid').style.display = 'none';
    document.getElementById('retakeBtn').style.display = 'none';
    document.getElementById('openBtn').style.display = 'block';
    document.getElementById('faceDescriptorInput').value = '';
    document.getElementById('faceStatus').innerText =
        'Click Open Camera to capture again';
    document.getElementById('faceStatus').className =
        'status-msg status-info';
    faceCaptured = false;
}

function captureFingerprint(mode) {
    if (window.isCapturing) return;
    window.isCapturing = true;
    
    document.getElementById('fpStatus').innerText = "Connecting to Mantra Scanner...";
    document.getElementById('fpStatus').className = "status-msg status-info";

    // Reverting to the direct hardware connection point
    const MANTRA_URL = "http://127.0.0.1:11100/rd/capture";
    const captureXml = '<PidOptions ver="1.0"><Opts fCount="1" fType="2" iCount="0" pCount="0" format="0" pidVer="2.0" timeout="10000" env="P" wadh="" /><CustOpts><Param name="mantra_mfs110_l1" value="0" /></CustOpts></PidOptions>';

    const xhr = new XMLHttpRequest();
    xhr.open("CAPTURE", MANTRA_URL, true);
    xhr.setRequestHeader("Content-Type", "text/xml");
    
    document.getElementById('fpStatus').innerText = "Place your finger on the scanner...";

    xhr.onload = function() {
        const txt = xhr.responseText;
        let parser = new DOMParser();
        let xmlDoc = parser.parseFromString(txt, "text/xml");
        let resp = xmlDoc.getElementsByTagName("Resp")[0];
        
        if (!resp) {
            document.getElementById('fpStatus').innerText = "Mantra Error: Invalid Response";
            document.getElementById('fpStatus').className = "status-msg status-error";
            window.isCapturing = false;
            return;
        }

        let errCode = resp.getAttribute("errCode");
        let errInfo = resp.getAttribute("errInfo");

        if (errCode === "0") {
            parseRDResponse(txt);
        } else if (errCode === "-1140" || txt.toLowerCase().includes("already")) {
            document.getElementById('fpStatus').innerText = "Hardware busy. Resetting scanner...";
            const resetXhr = new XMLHttpRequest();
            resetXhr.open("POST", "http://127.0.0.1:11100/rd/abort", true);
            resetXhr.onload = function() {
                setTimeout(() => { window.isCapturing = false; captureFingerprint(mode); }, 1000);
            };
            resetXhr.send();
            return;
        } else {
            document.getElementById('fpStatus').innerText = "Mantra Error: " + errInfo;
            document.getElementById('fpStatus').className = "status-msg status-error";
        }
        window.isCapturing = false;
    };

    xhr.onerror = function() {
        // Fallback or driver not running
        document.getElementById('fpStatus').innerText = "Error: Scanner not responding. Please plug it in and try again.";
        document.getElementById('fpStatus').className = "status-msg status-error";
        window.isCapturing = false;
    };

    xhr.send(captureXml);
}

function parseRDResponse(xmlText) {
    let parser = new DOMParser();
    let xmlDoc = parser.parseFromString(xmlText, "text/xml");
    let resp = xmlDoc.getElementsByTagName("Resp")[0];
    let errCode = resp.getAttribute("errCode");

    if (errCode === "0") {
        document.getElementById('fpTemplateInput').value = btoa(xmlText); 
        document.getElementById('fpStatus').innerText = "Fingerprint Captured Successfully!";
        document.getElementById('fpStatus').className = "status-msg status-ok";
    } else {
        let errInfo = resp.getAttribute("errInfo");
        document.getElementById('fpStatus').innerText = "Error: " + errInfo;
        document.getElementById('fpStatus').className = "status-msg status-error";
    }
}

function validateForm() {
    let fpTemplate = document.getElementById('fpTemplateInput').value;
    if (!fpTemplate) {
        document.getElementById('fpStatus').innerText = "Please scan your fingerprint first!";
        document.getElementById('fpStatus').className = "status-msg status-err";
        return false;
    }
    if (!faceCaptured) {
        document.getElementById('faceStatus').innerText =
            'Please capture your face first!';
        document.getElementById('faceStatus').className =
            'status-msg status-err';
        return false;
    }
    return true;
}


</script>
</body>
</html>
