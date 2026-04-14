package com.donation.blood.service;

import javax.mail.MessagingException;
import javax.mail.internet.MimeMessage;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    @Autowired
    private JavaMailSender mailSender;
    
	@Value("${spring.mail.username}")
    private String smtpUsername;

    public void sendEmail(String toEmail, String subject, String body) throws MessagingException {
    	MimeMessage mimeMessage = mailSender.createMimeMessage();
//        MimeMessageHelper message = new MimeMessageHelper(mimeMessage, true);
        MimeMessageHelper message = new MimeMessageHelper(mimeMessage, true, "UTF-8"); // Ensure UTF-8 encoding

        message.setText(body, true); // Second parameter 'true' enables HTML
//        SimpleMailMessage message = new SimpleMailMessage();
        message.setTo(toEmail);
        message.setSubject(subject);
//        message.setText(body);
        message.setFrom(smtpUsername); // Update with your email
//        mailSender.send(message);
        try {
            mailSender.send(mimeMessage);
            String successMessage = "Email sent successfully to: " + toEmail;
            System.out.println(successMessage);
        } catch (Exception e) {
        	System.out.println("Failed to send email");
        }
    }
}
