package com.voting.biometric;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import javax.imageio.ImageIO;

public class FingerprintProcessor {
    
    public static String extractFeatures(InputStream imageStream) {
        try {
            
            byte[] imageBytes = imageStream.readAllBytes();
            System.out.println("FP bytes received: " + imageBytes.length);
            
            if (imageBytes.length == 0) {
                System.out.println("FP: No bytes received!");
                return null;
            }
            
            
            ByteArrayInputStream bais = new ByteArrayInputStream(imageBytes);
            BufferedImage original = ImageIO.read(bais);
            
            if (original == null) {
                System.out.println("FP: ImageIO could not read image!");
                return null;
            }
            
            
            BufferedImage img = new BufferedImage(
                original.getWidth(), 
                original.getHeight(), 
                BufferedImage.TYPE_INT_RGB
            );
            Graphics2D g = img.createGraphics();
            g.drawImage(original, 0, 0, null);
            g.dispose();
            
            System.out.println("FP Image size: " + img.getWidth() + "x" + img.getHeight());
            
            StringBuilder features = new StringBuilder();
            int stepX = Math.max(1, img.getWidth() / 10);
            int stepY = Math.max(1, img.getHeight() / 10);
            
            for (int y = 0; y < img.getHeight(); y += stepY) {
                for (int x = 0; x < img.getWidth(); x += stepX) {
                    int rgb = img.getRGB(x, y);
                    int r = (rgb >> 16) & 0xFF;
                    int g2 = (rgb >> 8) & 0xFF;
                    int b = rgb & 0xFF;
                    int gray = (int)(r * 0.299 + g2 * 0.587 + b * 0.114);
                    features.append(gray).append(",");
                }
            }
            
            System.out.println("FP features length: " + features.length());
            return features.toString();
            
        } catch (IOException e) {
            System.out.println("FP IOException: " + e.getMessage());
            e.printStackTrace();
            return null;
        } catch (Exception e) {
            System.out.println("FP Exception: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }
}