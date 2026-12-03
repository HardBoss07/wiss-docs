package ch.wiss.SQ01A;

import java.util.ArrayList;

public class StudentFilter {

    public ArrayList<Student> filterByAge(ArrayList<Student> students, int age) {
        ArrayList<Student> result = new ArrayList<>();
        if (students == null) {
            return result;
        }
        for (Student student : students) {
            if (student.getAge() == age) {
                result.add(student);
            }
        }
        return result;
    }

    public ArrayList<Student> filterByClassName(ArrayList<Student> students, String className) {
        ArrayList<Student> result = new ArrayList<>();
        if (students == null || className == null) {
            return result;
        }
        for (Student student : students) {
            if (className.equals(student.getClassName())) {
                result.add(student);
            }
        }
        return result;
    }
}
