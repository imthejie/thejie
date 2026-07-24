package com.matematch.service;

import com.matematch.model.domain.User;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.core.ValueOperations;

import javax.annotation.Resource;

@SpringBootTest
public class RedisTest {

    @Resource
    private RedisTemplate redisTemplate;

    @Test
    void test() {
        ValueOperations valueOperations = redisTemplate.opsForValue();
        valueOperations.set("testString", "dog");
        valueOperations.set("testInt", 1);
        valueOperations.set("testDouble", 2.0);
        User user = new User();
        user.setId(1L);
        user.setUsername("testuser");
        valueOperations.set("testUser", user);
        Object testObj = valueOperations.get("testString");
        Assertions.assertTrue("dog".equals((String) testObj));
        testObj = valueOperations.get("testInt");
        Assertions.assertTrue(1 == (Integer) testObj);
        testObj = valueOperations.get("testDouble");
        Assertions.assertTrue(2.0 == (Double) testObj);
        System.out.println(valueOperations.get("testUser"));
        valueOperations.set("testString", "dog");
        redisTemplate.delete("testString");
    }
}
