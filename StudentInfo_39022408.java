public class Student {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private double grade;
    
    // 构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.grade = 0.0;
    }
    
    public Student(String name, int age, String studentId, double grade) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.grade = grade;
    }
    
    // Getter方法
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public double getGrade() {
        return grade;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setGrade(double grade) {
        if (grade >= 0.0 && grade <= 100.0) {
            this.grade = grade;
        }
    }
    
    // 其他有用的方法
    public boolean isPassing() {
        return grade >= 60.0;
    }
    
    public String getGradeLevel() {
        if (grade >= 90) {
            return "A";
        } else if (grade >= 80) {
            return "B";
        } else if (grade >= 70) {
            return "C";
        } else if (grade >= 60) {
            return "D";
        } else {
            return "F";
        }
    }
    
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("成绩: " + grade);
        System.out.println("等级: " + getGradeLevel());
        System.out.println("是否及格: " + (isPassing() ? "是" : "否"));
    }
    
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", grade=" + grade +
                ", gradeLevel='" + getGradeLevel() + '\'' +
                ", passing=" + isPassing() +
                '}';
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "2021001", 85.5);
        Student student2 = new Student();
        
        // 显示学生信息
        student1.displayInfo();
        System.out.println();
        
        // 设置第二个学生的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setGrade(92.0);
        
        System.out.println("学生2信息:");
        System.out.println(student2.toString());
    }
}