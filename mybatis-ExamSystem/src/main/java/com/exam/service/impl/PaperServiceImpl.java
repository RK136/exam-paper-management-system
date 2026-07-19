package com.exam.service.impl;

import com.exam.entity.Paper;
import com.exam.mapper.PaperMapper;
import com.exam.service.PaperService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class PaperServiceImpl implements PaperService {

    @Autowired
    private PaperMapper paperMapper;

    // 仅保留原保存逻辑：只插入试卷表，无试题关联
    @Override
    public void savePaper(Paper paper) {
        paperMapper.insert(paper); // 仅插入试卷基础字段（id、title、subjectId等）
    }

    // 其他原方法保留
}