package com.exam.service;

import com.exam.entity.Paper;

public interface PaperService {
    // 删除原 savePaperWithExistingQuestions 方法
    void savePaper(Paper paper); // 仅保留原保存试卷基础信息的方法
    // 其他原方法（如findById、update等）保留
}