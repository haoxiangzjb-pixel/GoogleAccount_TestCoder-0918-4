public class Student {
    // 学生信息属性
    private String name;
    private int id;
    private int age;
    private String major;
    private double gpa;

    // 构造函数
    public Student(String name, int id, int age, String major, double gpa) {
        this.name = name;
        this.id = id;
        this.age = age;
        this.major = major;
        this.gpa = gpa;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getId() {
        return id;
    }

    public int getAge() {
        return age;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        this.gpa = gpa;
    }

    // 显示学生信息的方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("学号: " + id);
        System.out.println("年龄: " + age);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }

    // 判断学生是否优秀的方法
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    // 计算学生等级的方法
    public String getGradeLevel() {
        if (gpa >= 4.0) {
            return "A+";
        } else if (gpa >= 3.7) {
            return "A";
        } else if (gpa >= 3.3) {
            return "A-";
        } else if (gpa >= 3.0) {
            return "B+";
        } else if (gpa >= 2.7) {
            return "B";
        } else if (gpa >= 2.3) {
            return "B-";
        } else if (gpa >= 2.0) {
            return "C+";
        } else if (gpa >= 1.7) {
            return "C";
        } else if (gpa >= 1.3) {
            return "C-";
        } else if (gpa >= 1.0) {
            return "D";
        } else {
            return "F";
        }
    }

    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", id=" + id +
                ", age=" + age +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    // 主方法用于测试
    public static void main(String[] args) {
        Student student1 = new Student("张三", 2021001, 20, "计算机科学", 3.8);
        student1.displayInfo();
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        System.out.println("成绩等级: " + student1.getGradeLevel());
        System.out.println("学生对象信息: " + student1.toString());
    }
}