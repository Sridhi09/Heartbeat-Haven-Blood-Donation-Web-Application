package com.donation.blood.controller;

import com.google.code.kaptcha.Producer; 
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import javax.imageio.ImageIO;
import javax.servlet.ServletOutputStream;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.awt.image.BufferedImage;
import java.io.IOException;

@Controller
public class CaptchaController { 

    @Autowired
    private Producer captchaProducer; 

    @GetMapping("/captcha.jpg")
    public void getCaptchaImage(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        response.setDateHeader("Expires", 0);
        response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
        response.addHeader("Cache-Control", "post-check=0, pre-check=0");
        response.setHeader("Pragma", "no-cache");
        // Return a jpeg
        response.setContentType("image/jpeg");

        // --- Generate CAPTCHA text ---
        String capText = captchaProducer.createText();

        // --- Store text in session ---
        session.setAttribute("captchaCode", capText);
        System.out.println("Captcha code generated and stored in session: " + capText); 

        // --- Create image ---
        BufferedImage bi = captchaProducer.createImage(capText);
        ServletOutputStream out = response.getOutputStream();

        // --- Write image to response ---
        ImageIO.write(bi, "jpg", out);
        try {
            out.flush();
        } finally {
            out.close();
        }
    }
}