
package util;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;

public class SkillExtractor {

    public static List<String> extractSkills(String resumeText) {

        List<String> skills = new ArrayList<>();

        String[] knownSkills = {

            // Programming Languages
            "Java",
            "SQL",
            "JavaScript",
            "Python",
            "C++",

            // Java Technologies
            "JDBC",
            "Hibernate",
            "JPA",
            "Spring Boot",
            "Spring",
            "Servlets",
            "JSP",

            // Database
            "MySQL",
            "PostgreSQL",

            // Frontend
            "HTML5",
            "HTML",
            "CSS3",
            "CSS",
            "React",
            "REST API",

            // Core Concepts
            "OOP",
            "Object-Oriented Programming",
            "CRUD Operations",
            "Exception Handling",
            "Collections",

            // Tools
            "Eclipse",
            "Git",
            "GitHub",
            "Postman",
            "Maven"
        };

        for (String skill : knownSkills) {

            String regex = "(?i)(?<![a-zA-Z0-9])"
                         + Pattern.quote(skill)
                         + "(?![a-zA-Z0-9])";

            if (Pattern.compile(regex)
                       .matcher(resumeText)
                       .find()) {

                skills.add(skill);
            }
        }

        return skills;
    }
}
