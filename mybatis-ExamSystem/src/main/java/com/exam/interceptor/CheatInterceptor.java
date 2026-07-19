package com.exam.interceptor;

import com.exam.entity.ExamRecord;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;

/**
 * 考试作弊拦截器
 * 用于监控和处理考试过程中的切屏行为，当切屏次数超过限制时自动提交考试
 */
@Component
public class CheatInterceptor implements HandlerInterceptor {
    // 日志记录器
    private static final Logger logger = LoggerFactory.getLogger(CheatInterceptor.class);
    // 允许的最大切屏次数限制
    private static final int SCREEN_LIMIT = 5;
    // 自动提交考试的URL路径
    private static final String AUTO_SUBMIT_URL = "/exam/autoSubmit";
    // 登录页面的URL路径
    private static final String LOGIN_URL = "/login";

    /**
     * 前置拦截方法
     * 在请求处理之前进行调用，用于检查用户会话和切屏行为
     * @param request 当前HTTP请求
     * @param response 当前HTTP响应
     * @param handler 请求处理方法
     * @return true:继续流程 false:终端流程
     * @throws Exception 可能抛出的异常
     */
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        // 获取用户会话，如果不存在则重定向到登录页
        HttpSession session = request.getSession(false);
        if (session == null) {
            logger.warn("用户会话不存在，重定向到登录页");
            response.sendRedirect(request.getContextPath() + LOGIN_URL);
            return false;
        }

        // 获取当前考试记录和切屏标识
        ExamRecord currentExam = (ExamRecord) session.getAttribute("currentExam");
        String isScreenOut = request.getHeader("isScreenOut");

        // 检查考试记录是否存在
        if (currentExam == null || currentExam.getId() == null) {
            logger.warn("当前考试记录不存在或ID为空");
            return true;
        }

        // 如果没有切屏标识，直接放行
        if (isScreenOut == null) {
            return true;
        }

        // 处理切屏行为
        if ("true".equals(isScreenOut)) {
            // 增加切屏计数
            currentExam.setScreenCount(currentExam.getScreenCount() + 1);
            session.setAttribute("currentExam", currentExam);
            logger.info("用户切屏次数: {}/{}", currentExam.getScreenCount(), SCREEN_LIMIT);

            // 检查是否达到切屏上限
            if (currentExam.getScreenCount() >= SCREEN_LIMIT) {
                try {
                    // 构造自动提交URL并重定向
                    String redirectUrl = request.getContextPath() + AUTO_SUBMIT_URL + "?recordId=" + currentExam.getId();
                    logger.info("达到切屏上限，自动提交考试: {}", redirectUrl);
                    response.sendRedirect(redirectUrl);
                } catch (IOException e) {
                    // 处理重定向失败的情况
                    logger.error("重定向失败: {}", e.getMessage(), e);
                    response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "重定向失败");
                }
                return false;
            }
        }
        return true;
    }

    /**
     * 后置处理方法
     * 在请求处理之后，视图渲染之前调用
     * @param request 当前HTTP请求
     * @param response 当前HTTP响应
     * @param handler 请求处理方法
     * @param modelAndView 视图模型
     * @throws Exception 可能抛出的异常
     */
    @Override
    public void postHandle(HttpServletRequest request, HttpServletResponse response, Object handler, ModelAndView modelAndView) throws Exception {
        logger.debug("postHandle called for request: {}", request.getRequestURI());
    }

    @Override
    public void afterCompletion(HttpServletRequest request, HttpServletResponse response, Object handler, Exception ex) throws Exception {
        logger.debug("afterCompletion called for request: {}", request.getRequestURI());
        if (ex != null) {
            logger.error("Request processing completed with exception", ex);
        }
    }
}
