package util;

import java.io.File;
import java.io.IOException;

import org.apache.pdfbox.Loader;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;

public class ResumeTextExtractor {

    public static String extractText(String filePath)
            throws IOException {

        String extractedText = "";

        try (PDDocument document =
                Loader.loadPDF(new File(filePath))) {

            PDFTextStripper pdfStripper = new PDFTextStripper();

            extractedText = pdfStripper.getText(document);
        }

        return extractedText;
    }
}
