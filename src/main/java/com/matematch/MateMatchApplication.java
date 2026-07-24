package com.matematch;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@MapperScan("com.matematch.mapper")
@EnableScheduling
public class MateMatchApplication {

    public static void main(String[] args) {
        SpringApplication.run(MateMatchApplication.class, args);
    }

}
