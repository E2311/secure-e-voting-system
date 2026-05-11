package com.voting.biometric;

import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import javax.imageio.ImageIO;

public class EyeProcessor {
    
    public static String extractFeatures(InputStream imageStream) {
        try {
            byte[] imageBytes = imageStream.readAllBytes();
            System.out.println("Eye bytes received: " + imageBytes.length);
            
            if (imageBytes.length == 0) {
                System.out.println("Eye: No bytes received!");
                return null;
            }
            
            ByteArrayInputStream bais = new ByteArrayInputStream(imageBytes);
            BufferedImage original = ImageIO.read(bais);
            
            if (original == null) {
                System.out.println("Eye: ImageIO could not read image!");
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
            
            System.out.println("Eye Image size: " + img.getWidth() + "x" + img.getHeight());
            
            StringBuilder features = new StringBuilder();
            int startX = img.getWidth() / 4;
            int startY = img.getHeight() / 4;
            int endX = (img.getWidth() * 3) / 4;
            int endY = (img.getHeight() * 3) / 4;
            
            int stepX = Math.max(1, (endX - startX) / 10);
            int stepY = Math.max(1, (endY - startY) / 10);
            
            for (int y = startY; y < endY; y += stepY) {
                for (int x = startX; x < endX; x += stepX) {
                    int rgb = img.getRGB(x, y);
                    int r = (rgb >> 16) & 0xFF;
                    int g2 = (rgb >> 8) & 0xFF;
                    int b = rgb & 0xFF;
                    int gray = (int)(r * 0.299 + g2 * 0.587 + b * 0.114);
                    features.append(gray).append(",");
                }
            }
            
            System.out.println("Eye features length: " + features.length());
            return features.toString();
            
        } catch (IOException e) {
            System.out.println("Eye IOException: " + e.getMessage());
            e.printStackTrace();
            return null;
        } catch (Exception e) {
            System.out.println("Eye Exception: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }
}