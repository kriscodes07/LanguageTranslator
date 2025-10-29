package org.example.languagetranslator;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import org.json.JSONObject;

@WebServlet("/langtranslate")
public class Lang_translate extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String inputText = req.getParameter("inputText");
        String lang = req.getParameter("lang");

        String apiurl = "http://127.0.0.1:5000/translate";
        String inputJson = "{\"text\": \"" + inputText + "\", \"lang\": \"" + lang + "\"}";

        java.net.URL url = new java.net.URL(apiurl);
        java.net.HttpURLConnection conn = (java.net.HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/json; charset=UTF-8");
        conn.setDoOutput(true);

        try (OutputStream os = conn.getOutputStream()) {
            byte[] b = inputJson.getBytes("UTF-8");
            os.write(b, 0, b.length);
        }

        StringBuilder response = new StringBuilder();
        try (BufferedReader br = new BufferedReader(
                new InputStreamReader(conn.getInputStream(), "UTF-8"))) {
            String line;
            while ((line = br.readLine()) != null) {
                response.append(line.trim());
            }
        }


        JSONObject jsonResponse = new JSONObject(response.toString());
        String translatedText = jsonResponse.getString("translated_text");

        req.setAttribute("translatedText", translatedText);
        RequestDispatcher dispatcher = req.getRequestDispatcher("index.jsp");
        dispatcher.forward(req, resp);
    }
}
