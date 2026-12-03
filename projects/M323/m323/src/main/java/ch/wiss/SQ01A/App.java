package ch.wiss.SQ01A;

import java.util.ArrayList;

public class App {

    public static void main(String[] args) {
        ArrayList<Student> students = new ArrayList<>();
        students.add(new Student(1, 18, "IFZK-2524-017a", "Lukas"));
        students.add(new Student(2, 19, "IFZK-2524-017b", "Mia"));
        students.add(new Student(3, 18, "IFZK-2524-017a", "Noah"));
        students.add(new Student(4, 20, "IFZK-2524-017c", "Elena"));
        students.add(new Student(5, 19, "IFZK-2524-017a", "Leon"));
        students.add(new Student(6, 21, "IFZK-2524-017b", "Sofia"));
        students.add(new Student(7, 18, "IFZK-2524-017c", "Tim"));
        students.add(new Student(8, 22, "IFZK-2524-017a", "Laura"));
        students.add(new Student(9, 19, "IFZK-2524-017b", "Jonas"));
        students.add(new Student(10, 20, "IFZK-2524-017a", "Nina"));

        StudentFilter filter = new StudentFilter();

        ArrayList<Student> studentsByAge = filter.filterByAge(students, 18);
        System.out.println("Students aged 18:");
        for (Student s : studentsByAge) {
            System.out.println(
                " - [" + s.getId() + "] " + s.getFirstName() + " (" + s.getAge() + ", " + s.getClassName() + ")"
            );
        }

        ArrayList<Student> studentsByClass = filter.filterByClassName(students, "IFZK-2524-017a");
        System.out.println("\nStudents in class IFZK-2524-017a:");
        for (Student s : studentsByClass) {
            System.out.println(
                " - [" + s.getId() + "] " + s.getFirstName() + " (" + s.getAge() + ", " + s.getClassName() + ")"
            );
        }
    }
}
