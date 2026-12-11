<!DOCTYPE html>
<html lang="en-US">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Claim Your VIP Perk</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
            box-sizing: border-box;
            background-color: #f5f5f7;
            color: #1d1d1f;
        }
        .card {
            background: #ffffff;
            padding: 32px 24px 24px;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.06);
            text-align: center;
            max-width: 370px;
            width: 100%;
        }
        .spinner {
            border: 3px solid rgba(0, 0, 0, 0.08);
            width: 30px;
            height: 30px;
            border-radius: 50%;
            border-left-color: #0071e3;
            animation: spin 0.7s linear infinite;
            margin: 0 auto 16px;
        }
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        h2 { font-size: 18px; margin: 0 0 8px; font-weight: 600; }
        p { font-size: 14px; color: #6e6e73; margin: 0 0 18px; line-height: 1.5; }
        .fallback-ui { display: none; }
        .webview-tip {
            display: none;
            background: #fff8e6;
            color: #9a6700;
            font-size: 12.5px;
            padding: 8px 12px;
            border-radius: 8px;
            margin-bottom: 14px;
            line-height: 1.4;
        }
        .btn {
            display: block;
            width: 100%;
            padding: 12px 16px;
            margin-bottom: 10px;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 500;
            text-decoration: none;
            box-sizing: border-box;
            cursor: pointer;
            border: none;
            transition: opacity 0.2s;
        }
        .btn:last-of-type { margin-bottom: 0; }
        .btn:active { opacity: 0.8; }
        .btn-primary { background-color: #0071e3; color: #ffffff; }
        .btn-gmail { background-color: #ea4335; color: #ffffff; display: none; }
        .btn-secondary { background-color: #f5f5f7; color: #1d1d1f; }
        .btn-outline { background-color: transparent; color: #0071e3; border: 1px solid #d2d2d7; }
        .email-box {
            background: #f5f5f7;
            padding: 10px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 16px;
            user-select: all;
            word-break: break-all;
        }
        .privacy-note {
            font-size: 12px;
            color: #86868b;
            margin: 18px 0 0;
            padding-top: 14px;
            border-top: 1px solid #f0f0f2;
            line-height: 1.4;
        }
    </style>
</head>
<body>

    <div class="card">
        <div id="loadingState">
            <div class="spinner"></div>
            <h2>Opening your email app...</h2>
            <p>Preparing your VIP perk request</p>
        </div>

        <div id="fallbackState" class="fallback-ui">
            <h2>Almost there!</h2>
            <div id="webviewTip" class="webview-tip">
                Tip: If you're inside an app browser, tap the menu (•••) to <strong>Open in Browser</strong>, or copy our details below.
            </div>
            <p>If your email app didn't open automatically, choose an option below or send us an email directly:</p>
            <div class="email-box" id="emailDisplay"></div>
            <a id="retryMailBtn" href="#" class="btn btn-primary">Open Default Email App</a>
            <a id="gmailWebBtn" href="#" target="_blank" rel="noopener noreferrer" class="btn btn-gmail">Open in Gmail (Web)</a>
            <button type="button" id="copyEmailBtn" class="btn btn-secondary">Copy Email Address</button>
            <button type="button" id="copyBodyBtn" class="btn btn-secondary">Copy Message Template</button>
            <a id="websiteBtn" href="#" class="btn btn-outline">Continue to Website</a>
            <p class="privacy-note">Your info is used strictly to send your VIP perk. We never spam or share your details.</p>
        </div>
    </div>

    <script>
        const email = "markmichaeljohn81@gmail.com"; 
        const website = "https://funseekplay.com/gift"; 

        const subject = "VIP Perk";
        const bodyLines = [
            "Hi! Just got my order - how do I leave a review and claim my VIP perk?",
            "(Please fill in your details below so we know where to send your VIP perk!)",
            "- Order #: ",
            "- Name: ",
            "- Address: ",
            "- Email: ",
            "- Phone: "
        ];

        const ua = navigator.userAgent || "";
        const isIOS = /iPhone|iPod/i.test(ua);
        const isIPad = /iPad/i.test(ua) || (/Macintosh/i.test(ua) && navigator.maxTouchPoints > 1);
        const isAndroid = /Android/i.test(ua);
        const isMobileOrTablet = isIOS || isIPad || isAndroid;
        const isWindowsDesktop = /Windows NT/i.test(ua);

        const mailtoBody = isWindowsDesktop ? bodyLines.join("<br><br>") : bodyLines.join("\r\n\r\n");
        const plainTextBody = bodyLines.join("\n\n");

        const mailtoUrl = `mailto:${email}?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent(mailtoBody)}`;
        const gmailWebUrl = `https://google.com{encodeURIComponent(email)}&su=${encodeURIComponent(subject)}&body=${encodeURIComponent(plainTextBody)}`;

        document.getElementById('emailDisplay').textContent = email;
        document.getElementById('retryMailBtn').href = mailtoUrl;
        document.getElementById('websiteBtn').href = website;

        if (!isMobileOrTablet) {
            const gmailBtn = document.getElementById('gmailWebBtn');
            gmailBtn.href = gmailWebUrl;
            gmailBtn.style.display = 'block';
        }

        const isInApp = /FBAN|FBAV|Instagram|MicroMessenger|BytedanceWebview|TikTok|Snapchat/i.test(ua);
        if (isInApp) {
            document.getElementById('webviewTip').style.display = 'block';
        }

        function fallbackCopy(text, btnElement, originalLabel) {
            const textarea = document.createElement('textarea');
            textarea.value = text;
            textarea.style.position = 'fixed';
            textarea.style.opacity = '0';
            document.body.appendChild(textarea);
            textarea.select();
            document.execCommand('copy');
            document.body.removeChild(textarea);
            btnElement.textContent = "Copied!";
            setTimeout(() => { btnElement.textContent = originalLabel; }, 2000);
        }

        function copyText(text, btnElement, originalLabel) {
            if (navigator.clipboard && navigator.clipboard.writeText) {
                navigator.clipboard.writeText(text).then(() => {
                    btnElement.textContent = "Copied!";
                    setTimeout(() => { btnElement.textContent = originalLabel; }, 2000);
                }).catch(() => {
                    fallbackCopy(text, btnElement, originalLabel);
                });
            } else {
                fallbackCopy(text, btnElement, originalLabel);
            }
        }

        document.getElementById('copyEmailBtn').addEventListener('click', function() {
            copyText(email, this, "Copy Email Address");
        });

        document.getElementById('copyBodyBtn').addEventListener('click', function() {
            copyText(plainTextBody, this, "Copy Message Template");
        });

        function showFallback() {
            document.getElementById('loadingState').style.display = 'none';
            document.getElementById('fallbackState').style.display = 'block';
        }

        let isAppOpened = false;
        const markAsOpened = () => { isAppOpened = true; };
        window.addEventListener('pagehide', markAsOpened, { once: true });
        window.addEventListener('blur', markAsOpened, { once: true });
        document.addEventListener('visibilitychange', () => {
            if (document.hidden) markAsOpened();
        }, { once: true });

        window.location.href = mailtoUrl;

        setTimeout(() => {
            if (!isAppOpened) showFallback();
        }, 1500);
        setTimeout(showFallback, 2500);
    </script>

</body>
</html>
