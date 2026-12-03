package ch.wiss.SQ01A;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class StudentFilterTest {

    private StudentFilter studentFilter;
    private ArrayList<Student> testStudents;

    @BeforeEach
    void setUp() {
        studentFilter = new StudentFilter();
        testStudents = new ArrayList<>();
        testStudents.add(new Student(1, 18, "IFZK-2524-017a", "Lukas"));
        testStudents.add(new Student(2, 19, "IFZK-2524-017b", "Mia"));
        testStudents.add(new Student(3, 18, "IFZK-2524-017a", "Noah"));
        testStudents.add(new Student(4, 20, "IFZK-2524-017c", "Elena"));
        testStudents.add(new Student(5, 19, "IFZK-2524-017a", "Leon"));
    }

    @Test
    void testFilterByAgeReturnsMatchingStudents() {
        ArrayList<Student> result = studentFilter.filterByAge(testStudents, 18);

        assertEquals(2, result.size());
        assertEquals("Lukas", result.get(0).getFirstName());
        assertEquals("Noah", result.get(1).getFirstName());
    }

    @Test
    void testFilterByAgeNoMatchReturnsEmptyList() {
        ArrayList<Student> result = studentFilter.filterByAge(testStudents, 99);

        assertTrue(result.isEmpty());
    }

    @Test
    void testFilterByClassNameReturnsMatchingStudents() {
        ArrayList<Student> result = studentFilter.filterByClassName(testStudents, "IFZK-2524-017a");

        assertEquals(3, result.size());
        assertEquals("Lukas", result.get(0).getFirstName());
        assertEquals("Noah", result.get(1).getFirstName());
        assertEquals("Leon", result.get(2).getFirstName());
    }

    @Test
    void testFilterByClassNameNoMatchReturnsEmptyList() {
        ArrayList<Student> result = studentFilter.filterByClassName(testStudents, "IFZK-2524-017z");

        assertTrue(result.isEmpty());
    }
}
