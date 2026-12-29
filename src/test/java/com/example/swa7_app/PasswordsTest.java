package com.example.swa7_app;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class PasswordsTest {
    @Test
    void onlyTheRightPasswordMatches() {
        String stored = Passwords.hash("s3cret'pass");
        assertFalse(stored.contains("s3cret"));
        assertTrue(Passwords.matches("s3cret'pass", stored));
        assertFalse(Passwords.matches("other", stored));
        assertNotEquals(stored, Passwords.hash("s3cret'pass"));
    }

    @Test
    void valuesThatAreNotHashesNeverMatch() {
        for (String stored : new String[]{null, "", "plain", "a:b:c", "1:!:!"}) {
            assertFalse(Passwords.matches("plain", stored));
        }
        assertFalse(Passwords.matches("a:b:c", "a:b:c"));
    }
}
