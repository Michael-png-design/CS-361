class Person implements Comparable<Person> {
    private final int age;
    private final String lastName, firstName;
    public Person(String firstName, String lastName, int age) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.age = age;
    }

    public String getFirstName() {
        return firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public int getAge() {
        return age;
    }

    @Override
    public String toString() {
        return firstName + " " + lastName + " (" + age + ")";
    }

    @Override
    public int compareTo(Person other) {
        return Integer.compare(this.age, other.age);
    }

    public static void main(String[] args) {
        Person p1 = new Person("John", "Doe", 20);
        Person p2 = new Person("Jane", "Smith", 25);

        System.out.println("Person 1: " + p1);
        System.out.println("Person 2: " + p2);
        System.out.println("Comparison result: " + p1.compareTo(p2));
    }
}
