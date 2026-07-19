// 倒计时功能
function startTimer(minutes) {
    let timeLeft = minutes * 60;
    const timerElement = document.getElementById('timer');

    const timer = setInterval(() => {
        timeLeft--;
        const minutes = Math.floor(timeLeft / 60);
        const seconds = timeLeft % 60;
        timerElement.textContent = `${minutes}:${seconds.toString().padStart(2, '0')}`;

        if (timeLeft <= 0) {
            clearInterval(timer);
            document.getElementById('submitBtn').click();
        }
    }, 1000);
}

// 页面加载时启动倒计时
document.addEventListener('DOMContentLoaded', () => {
    const remainingTime = parseInt(document.getElementById('timer').textContent);
    startTimer(remainingTime);
});

// 提交考试
document.getElementById('submitBtn').addEventListener('click', () => {
    if (confirm('确定要提交考试吗？提交后将无法修改答案。')) {
        document.querySelector('form').submit();
    }
});
