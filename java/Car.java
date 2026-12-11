import java.util.Scanner;

public class Car {

    private String brand;
    private int year;
    private double speed;
    private boolean isEngineOn;

    public Car(String brand, int year) {
        this.brand = brand;
        this.year = year;
        this.speed = 0.0;
        this.isEngineOn = false;
    }

    public void startEngine() {
        isEngineOn = true;
        System.out.println(brand + " engine started.");
    }

    public void accelerate(double increaseBy) {
        // Control Flow (if-else statement)
        if (isEngineOn) {
            speed += increaseBy;
            System.out.println("Current speed: " + speed + " km/h");
        } else {
            System.out.println("Cannot accelerate. Start the engine first!");
        }
    }

    public String getCarInfo() {
        return year + " " + brand;
    }

    public static void main(String[] args) {
        Car myCar = new Car("Toyota", 2024);

        System.out.println("Car: " + myCar.getCarInfo());
        myCar.accelerate(20.0); // Triggers the 'else' block
        myCar.startEngine();
        myCar.accelerate(50.5);

        System.out.println("Counting down: ");
        for (int i = 3; i > 0; i--) {
            System.out.print(i + " ");
        }
    }
}
