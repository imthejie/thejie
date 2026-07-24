package com.matematch.once.importuser;

import com.alibaba.excel.annotation.ExcelProperty;
import lombok.Data;

@Data
public class XingQiuTableUserInfo {

    @ExcelProperty("成员编号")
    private String planetCode;

    @ExcelProperty("成员昵称")
    private String username;

}
