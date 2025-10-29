<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>G-Lang Translator</title>
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #89f7fe, #66a6ff);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .container {
            background: #ffffffcc;
            backdrop-filter: blur(6px);
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            padding: 30px 40px;
            width: 800px;
            text-align: center;
            animation: fadeIn 0.8s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.9); }
            to { opacity: 1; transform: scale(1); }
        }

        h2 {
            color: #004aad;
            font-size: 1.8em;
            margin-bottom: 20px;
        }

        textarea {
            width: 100%;
            border-radius: 8px;
            padding: 10px;
            font-size: 14px;
            border: 2px solid #007bff;
            resize: none;
            outline: none;
            transition: 0.3s;
        }

        textarea:focus {
            border-color: #0056b3;
            box-shadow: 0 0 5px #66a6ff;
        }

        select {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: 2px solid #007bff;
            margin: 10px 0 20px 0;
            background: #f0f9ff;
            font-size: 14px;
            outline: none;
        }

        button {
            background: #007bff;
            border: none;
            color: white;
            padding: 10px 18px;
            margin: 5px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            transition: 0.3s;
        }

        button:hover {
            background: #0056b3;
            transform: translateY(-2px);
        }

        .output {
            margin-top: 20px;
        }

        .output textarea {
            background: #f8f9fa;
            border: 2px solid #ccc;
        }

        .emoji {
            font-size: 20px;
            margin-bottom: 10px;
        }

        .footer {
            margin-top: 15px;
            font-size: 13px;
            color: #333;
        }
    </style>

    <script>
        function validateForm() {
            const text = document.forms["translateForm"]["inputText"].value.trim();
            if (text === "") {
                alert("⚠ Please enter some text before translating!");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
<div class="container">
    <div class="emoji"></div>
    <h2>AI Translator</h2>
    <form name="translateForm" action="langtranslate" method="post" onsubmit="return validateForm()">
        <textarea name="inputText" rows="5" placeholder="✍️ Enter text to translate..."></textarea><br>

        <label for="lang">🌐 Choose Language:</label>
        <select name="lang" id="lang">
            <option value="hi">Hindi 🇮🇳</option>
            <option value="bn">Bengali 🇮🇳</option>
            <option value="te">Telugu 🇮🇳</option>
            <option value="ta">Tamil 🇮🇳</option>
            <option value="mr">Marathi 🇮🇳</option>
            <option value="gu">Gujarati 🇮🇳</option>
            <option value="kn">Kannada 🇮🇳</option>
            <option value="ml">Malayalam 🇮🇳</option>
            <option value="pa">Punjabi 🇮🇳</option>
            <option value="or">Odia 🇮🇳</option>
            <option value="as">Assamese 🇮🇳</option>
            <option value="ne">Nepali 🇮🇳</option>
            <option value="sd">Sindhi 🇮🇳</option>
            <option value="ks">Kashmiri 🇮🇳</option>
            <option value="kok">Konkani 🇮🇳</option>
            <option value="mai">Maithili 🇮🇳</option>
            <option value="sa">Sanskrit 🇮🇳</option>

            <!-- Common Foreign Languages -->
            <option value="en">English 🇺🇸</option>
            <option value="fr">French 🇫🇷</option>
            <option value="es">Spanish 🇪🇸</option>
            <option value="de">German 🇩🇪</option>
            <option value="zh-cn">Chinese 🇨🇳</option>
            <option value="ja">Japanese 🇯🇵</option>
            <option value="ko">Korean 🇰🇷</option>
        </select><br>

        <button type="submit">Translate</button>
        <button type="reset"> Clear</button>
    </form>

    <%
        String translated = (String) request.getAttribute("translatedText");
        if (translated != null) {
    %>
    <div class="output">
        <h3>Translated Text:</h3>
        <textarea rows="5" readonly><%= translated %></textarea>
    </div>
    <% } %>

    <div class="footer">
         Powered by JSP + Servlet + Python Flask API (-Krishna K.R)
    </div>
</div>
</body>
</html>
