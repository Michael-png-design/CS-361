public class Person implements Comparable<Person> {
    private int age;
    private String lastName, firstName;
    
    @Override
    public int compareTo(Person other) {
        return Integer.compare(this.age, other.age);
    }
}