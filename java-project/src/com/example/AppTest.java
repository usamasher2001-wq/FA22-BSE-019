package com.example;

/*
 A minimal test runner for use in CI.
 It performs the test and prints PASS or FAIL.
 Return code is 0 for success, 1 for failure.
*/
public class AppTest {
    public static void main(String[] args) {
        int expected = 3;
        int got = App.add(1, 2);
        if (got == expected) {
            System.out.println("TEST: PASS");
            System.exit(0);
        } else {
            System.out.println("TEST: FAIL. expected " + expected + " but got " + got);
            System.exit(1);
        }
    }
}
