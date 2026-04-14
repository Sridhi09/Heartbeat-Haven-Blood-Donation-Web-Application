package com.donation.blood.service; 

import com.google.code.kaptcha.impl.DefaultKaptcha;
import com.google.code.kaptcha.util.Config;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.Properties;

@Configuration
public class CaptchaConfig {

    @Bean
    public DefaultKaptcha captchaProducer() {
        DefaultKaptcha captchaProducer = new DefaultKaptcha();
        Properties properties = new Properties();

        // CAPTCHA Cutomization
        properties.setProperty("kaptcha.border", "yes"); 
        properties.setProperty("kaptcha.border.color", "192,192,192"); 
        properties.setProperty("kaptcha.image.width", "180"); 
        properties.setProperty("kaptcha.image.height", "50");   
        properties.setProperty("kaptcha.textproducer.font.color", "0,0,0"); 
        properties.setProperty("kaptcha.textproducer.font.size", "40");  
        properties.setProperty("kaptcha.textproducer.char.string", "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789");
        properties.setProperty("kaptcha.textproducer.char.length", "6");
        properties.setProperty("kaptcha.textproducer.font.names", "Arial, Courier, Verdana"); 
        properties.setProperty("kaptcha.noise.color", "0,0,0"); 
        properties.setProperty("kaptcha.noise.impl", "com.google.code.kaptcha.impl.DefaultNoise"); 
        properties.setProperty("kaptcha.obscurificator.impl", "com.google.code.kaptcha.impl.ShadowGimpy"); 
        properties.setProperty("kaptcha.background.clear.from", "255,255,255"); 
        properties.setProperty("kaptcha.background.clear.to", "255,255,255");  
        properties.setProperty("kaptcha.textproducer.char.space", "4");

        // Session Key
        properties.setProperty("kaptcha.session.key", "captchaCode"); 

        Config config = new Config(properties);
        captchaProducer.setConfig(config);
        return captchaProducer;
    }
}