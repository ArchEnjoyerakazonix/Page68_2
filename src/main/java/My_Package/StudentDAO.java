package My_Package;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    List<Student> students = new ArrayList<>();

    public List<Student> getStudents() {
        return students;
    }

    public void setStudents(List<Student> students) {
        this.students = students;
    }

    public void fillStudent() throws ClassNotFoundException, SQLException {
        Statement statement = ConnectionDB.connect().createStatement();
        ResultSet resultSet = statement.executeQuery("select * from student");
        while (resultSet.next()){
            int id = resultSet.getInt(1);
            String name = resultSet.getString(2);
            String surName = resultSet.getNString(3);
            String phoneNumber = resultSet.getNString(4);
            int age = resultSet.getInt(5);
            String address = resultSet.getNString(6);
            int java = resultSet.getInt(7);
            int english = resultSet.getInt(8);
            int php = resultSet.getInt(9);
            String image = resultSet.getString(10);
            Student student = new Student(id,name,surName,phoneNumber,age,address,java,english,php,image);
            students.add(student);
        }
    }
//    public String print(){
//        String s = "";
//        for (int i = 0; i < students.size(); i++) {
//            s+=students.get(i);
//            s+="<br>";
//        }
//        return s;
//    }
//    public String printMarksAvg(){
//        String s = "";
//        for (int i = 0; i < students.size(); i++) {
//            if (students.get(i).average()>9){
//                s+=students.get(i);
//                s+="<br>";
//            }
//        }
//        return s;
//    }
//    public String printLessThan8(){
//        String s = "";
//        for (int i = 0; i < students.size(); i++) {
//            if (students.get(i).getJava()<8 || students.get(i).getPhp()<8 || students.get(i).getEnglish()<8){
//                s+=students.get(i);
//                s+="<br>";
//            }
//        }
//        return s;
//    }
//    public void averageBubbleSort(){
//        Student temp;
//        for (int i = 0; i < students.size(); i++) {
//            for (int j = 0; j < students.size()-1; j++) {
//                if (students.get(j).average()>students.get(j+1).average()){
//                    temp = students.get(j);
//                    students.set(j,students.get(j+1));
//                    students.set(j+1,temp);
//                }
//            }
//        }
//    }
//    public String GreatestStudent(){
//        String s = "";
//        double max = students.get(1).average();
//        for (int i = 0; i < students.size(); i++) {
//            if (students.get(i).average()>max){
//                max = students.get(i).average();
//            }
//        }
//        for (int i = 0; i < students.size(); i++) {
//            if (students.get(i).average()==max){
//                s+=students.get(i);
//                s+="<br>";
//            }
//        }
//        return s;
//    }

    public void insert(Student student) throws ClassNotFoundException, SQLException {
        Statement statement = ConnectionDB.connect().createStatement();
         statement.executeUpdate("insert into student values (null,'"+student.getName()+"','"+student.getSurName()+"','"+student.getPhoneNumber()+"','"+student.getAge()+"','"+student.getAddress()+"','"+student.getJava()+"','"+student.getEnglish()+"','"+student.getPhp()+"','"+student.getImage()+"')");
    }

    public void update(Student student) throws ClassNotFoundException, SQLException {
//        String sql = "update student set name = ?, surName = ?, phoneNumber = ?, age = ?, address = ?, "
//                   + "java = ?, english = ?, php = ?, image = ? where id = ?";
//        try (Connection connection = ConnectionDB.connect();
//             PreparedStatement ps = connection.prepareStatement(sql)) {
//            ps.setString(1, student.getName());
//            ps.setString(2, student.getSurName());
//            ps.setString(3, student.getPhoneNumber());
//            ps.setInt(4, student.getAge());
//            ps.setString(5, student.getAddress());
//            ps.setInt(6, student.getJava());
//            ps.setInt(7, student.getEnglish());
//            ps.setInt(8, student.getPhp());
//            ps.setString(9, student.getImage());
//            ps.setInt(10, student.getId());
//            ps.executeUpdate();
//        }
        Statement statement = ConnectionDB.connect().createStatement();
        statement.executeUpdate("update student set name = '"+student.getName()+"', surName = '"+student.getSurName()+"', phoneNumber = '"+student.getPhoneNumber()+"', age = '"+student.getAge()+"', address = '"+student.getAddress()+"', "
                + "java = '"+student.getJava()+"', english = '"+student.getEnglish()+"', php = '"+student.getPhp()+"', image = '"+student.getImage()+"' where id = '"+student.getId()+"'");
    }

    public void delete(int id) throws ClassNotFoundException, SQLException {
        Statement statement = ConnectionDB.connect().createStatement();
        statement.executeUpdate("delete from student where id = '"+id+"'");
    }

    public Student findById(int id) throws ClassNotFoundException, SQLException {
        Statement statement = ConnectionDB.connect().createStatement();
        ResultSet resultSet = statement.executeQuery("select * from student where id = '"+id+"'");
        if (resultSet.next()){
            int id1 = resultSet.getInt(1);
            String name = resultSet.getString(2);
            String surName = resultSet.getNString(3);
            String phoneNumber = resultSet.getNString(4);
            int age = resultSet.getInt(5);
            String address = resultSet.getNString(6);
            int java = resultSet.getInt(7);
            int english = resultSet.getInt(8);
            int php = resultSet.getInt(9);
            String image = resultSet.getString(10);
            Student student = new Student(id1,name,surName,phoneNumber,age,address,java,english,php,image);
            return student;
        }
        return null;
    }
}
