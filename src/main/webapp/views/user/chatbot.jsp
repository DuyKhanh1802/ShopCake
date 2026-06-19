<%@ page contentType="text/html;charset=UTF-8" %>

<!-- Nút mở chatbot -->
<div class="chatbot-trigger" onclick="toggleChatbot()">
    <i class="fa fa-comments"></i>
    <span class="chat-badge">AI</span>
</div>

<!-- Cửa sổ chatbot -->
<div class="chatbot-container" id="chatbotContainer">
    
    <!-- Header -->
    <div class="chatbot-header">
        <div class="header-left">
            <div class="bot-avatar">🤖</div>
            <div>
                <h4>Tư vấn bánh AI</h4>
                <span class="status">
                    <span class="status-dot"></span>
                    Đang online
                </span>
            </div>
        </div>
        <button class="close-btn" onclick="toggleChatbot()">
            <i class="fa fa-times"></i>
        </button>
    </div>

    <!-- SCREEN 1: Form nhu cầu -->
    <div id="screenForm" class="screen active">
        <div class="form-intro">
            <div class="intro-icon">🎂</div>
            <h3>Bạn đang tìm bánh gì?</h3>
            <p>Cho mình biết nhu cầu để gợi ý chính xác nhất!</p>
        </div>

        <div class="needs-form">
            <!-- Dịp sử dụng -->
            <div class="form-group">
                <label>🎉 Dịp sử dụng</label>
                <div class="chip-group">
                    <button type="button" class="chip" onclick="selectChip(this, 'occasion')">Sinh nhật</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'occasion')">Tặng quà</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'occasion')">Ăn vặt</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'occasion')">Tiệc</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'occasion')">Khác</button>
                </div>
            </div>

            <!-- Vị yêu thích -->
            <div class="form-group">
                <label>😋 Vị yêu thích</label>
                <div class="chip-group">
                    <button type="button" class="chip" onclick="selectChip(this, 'flavor')">Socola</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'flavor')">Trái cây</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'flavor')">Kem tươi</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'flavor')">Phô mai</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'flavor')">Bất kỳ</button>
                </div>
            </div>

            <!-- Số người -->
            <div class="form-group">
                <label>👥 Số người ăn</label>
                <div class="chip-group">
                    <button type="button" class="chip" onclick="selectChip(this, 'size')">1-2 người</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'size')">3-5 người</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'size')">6-10 người</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'size')">Hơn 10 người</button>
                </div>
            </div>

            <!-- Ngân sách -->
            <div class="form-group">
                <label>💰 Ngân sách</label>
                <div class="chip-group">
                    <button type="button" class="chip" onclick="selectChip(this, 'budget')">Dưới 200k</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'budget')">200k - 400k</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'budget')">400k - 700k</button>
                    <button type="button" class="chip" onclick="selectChip(this, 'budget')">Trên 700k</button>
                </div>
            </div>

            <!-- Yêu cầu thêm - TEXTAREA -->
            <div class="form-group">
                <label>📝 Yêu cầu thêm <span style="font-weight:400;color:#aaa">(tuỳ chọn)</span></label>
                <textarea 
                    id="extraNote" 
                    class="form-textarea"
                    placeholder="VD: không dị ứng, cần giao hôm nay, bánh không quá ngọt..."
                    rows="3"></textarea>
            </div>

            <!-- Button submit -->
            <button type="button" class="btn-recommend" onclick="submitNeeds()" id="btnRecommend">
                ✨ Tìm bánh phù hợp cho tôi
            </button>
        </div>
    </div>

    <!-- SCREEN 2: Chat -->
    <div id="screenChat" class="screen">
        <div class="back-bar">
            <button type="button" onclick="goBack()">
                <i class="fa fa-arrow-left"></i> Chọn lại nhu cầu
            </button>
        </div>

        <div class="chatbot-messages" id="chatMessages"></div>

        <!-- Typing indicator -->
        <div class="typing-indicator" id="typingIndicator">
            <div class="message bot-message">
                <div class="message-avatar">🤖</div>
                <div class="typing-dots">
                    <span></span><span></span><span></span>
                </div>
            </div>
        </div>

        <!-- Chat input -->
        <div class="chatbot-input">
            <input 
                type="text" 
                id="chatInput"
                class="chat-text-input"
                placeholder="Hỏi thêm về sản phẩm..."
                onkeypress="handleKeyPress(event)">
            <button type="button" onclick="sendMessage()" id="sendBtn">
                <i class="fa fa-paper-plane"></i>
            </button>
        </div>
    </div>

</div>

<style>
.chatbot-trigger {
    position: fixed; bottom: 30px; right: 30px;
    width: 64px; height: 64px;
    background: linear-gradient(135deg, #0D1F3C 0%, #2E5FA3 100%);
    border-radius: 50%;
    display: flex; align-items: center; justify-content: center;
    cursor: pointer;
    box-shadow: 0 8px 24px rgba(13,31,60,0.3);
    transition: all 0.3s; z-index: 9998;
    animation: triggerBounce 2.5s infinite;
}

.chatbot-trigger:hover {
    transform: scale(1.1);
    box-shadow: 0 12px 32px rgba(13,31,60,0.45);
}

.chatbot-trigger i { color: white; font-size: 26px; }

.chat-badge {
    position: absolute; top: -2px; right: -2px;
    background: #2E7D5A; color: white;
    padding: 3px 7px; border-radius: 12px;
    font-size: 10px; font-weight: 700;
    border: 2px solid white;
}

@keyframes triggerBounce {
    0%, 20%, 50%, 80%, 100% { transform: translateY(0); }
    40% { transform: translateY(-10px); }
    60% { transform: translateY(-5px); }
}

/* ===== CHATBOT CONTAINER ===== */
.chatbot-container {
    position: fixed; bottom: 110px; right: 30px;
    width: 420px; height: 650px;
    background: white; border-radius: 22px;
    box-shadow: 0 16px 50px rgba(13,31,60,0.2);
    border: 1px solid #DCE8F5;
    display: none; flex-direction: column;
    z-index: 9999; overflow: hidden;
    animation: slideUp 0.3s ease-out;
}

.chatbot-container.active { display: flex; }

@keyframes slideUp {
    from { opacity: 0; transform: translateY(24px); }
    to   { opacity: 1; transform: translateY(0); }
}

/* ===== HEADER ===== */
.chatbot-header {
    background: linear-gradient(135deg, #0D1F3C 0%, #2E5FA3 100%);
    color: white; padding: 16px 20px;
    display: flex; justify-content: space-between; align-items: center;
    flex-shrink: 0;
}

.header-left { display: flex; align-items: center; gap: 12px; }

.bot-avatar {
    width: 42px; height: 42px; background: rgba(255,255,255,0.15);
    border: 1px solid rgba(255,255,255,0.25);
    border-radius: 50%; display: flex; align-items: center;
    justify-content: center; font-size: 20px;
}

.chatbot-header h4 { margin: 0 0 4px; font-size: 15px; font-weight: 700; }

.status { display: flex; align-items: center; gap: 6px; font-size: 12px; opacity: 0.88; }

.status-dot {
    width: 7px; height: 7px; background: #4AAD7A;
    border-radius: 50%; animation: pulse 2s infinite;
}

@keyframes pulse {
    0%, 100% { opacity: 1; }
    50%       { opacity: 0.4; }
}

.close-btn {
    background: rgba(255,255,255,0.15); border: none; color: white;
    width: 32px; height: 32px; border-radius: 50%;
    cursor: pointer; display: flex; align-items: center;
    justify-content: center; transition: background 0.2s;
}

.close-btn:hover { background: rgba(255,255,255,0.28); }

/* ===== SCREEN ===== */
.screen { display: none; flex-direction: column; flex: 1; overflow: hidden; }
.screen.active { display: flex; }

/* ===== FORM INTRO ===== */
.form-intro {
    text-align: center; padding: 18px 20px;
    background: linear-gradient(180deg, #EAF0FB, #F4F7FB);
    border-bottom: 1px solid #DCE8F5; flex-shrink: 0;
}

.intro-icon { font-size: 34px; margin-bottom: 8px; }

.form-intro h3 { margin: 0 0 5px; font-size: 15px; font-weight: 800; color: #0D1F3C; }
.form-intro p  { margin: 0; font-size: 12px; color: #8AAAC8; }

/* ===== NEEDS FORM ===== */
.needs-form { padding: 16px 18px 18px; overflow-y: auto; flex: 1; }

.form-group { margin-bottom: 16px; }

.form-group label {
    display: block; font-size: 13px; font-weight: 700;
    color: #0D1F3C; margin-bottom: 8px;
    text-transform: uppercase; letter-spacing: 0.5px;
}

/* Chip buttons */
.chip-group { display: flex; flex-wrap: wrap; gap: 7px; }

.chip {
    background: #F4F7FB; border: 1px solid #DCE8F5;
    color: #4A6B8A; padding: 7px 13px; border-radius: 20px;
    font-size: 13px; cursor: pointer; transition: all 0.2s;
    white-space: nowrap;
}

.chip:hover { border-color: #2E5FA3; color: #2E5FA3; background: #EAF0FB; }

.chip.active {
    background: linear-gradient(135deg, #0D1F3C 0%, #2E5FA3 100%);
    border-color: transparent; color: white;
    box-shadow: 0 3px 10px rgba(13,31,60,0.2);
}

/* Textarea */
.form-textarea {
    width: 100% !important; box-sizing: border-box !important;
    border: 1px solid #DCE8F5 !important;
    padding: 11px 14px !important; border-radius: 12px !important;
    font-size: 13px !important; font-family: inherit !important;
    outline: none !important; resize: vertical !important;
    transition: border-color 0.2s !important;
    background: #F4F7FB !important; color: #0D1F3C !important;
}

.form-textarea:focus { border-color: #2E5FA3 !important; background: white !important; }
.form-textarea::placeholder { color: #A8C4E0 !important; }

/* Recommend button */
.btn-recommend {
    width: 100%;
    background: linear-gradient(135deg, #0D1F3C 0%, #2E5FA3 100%);
    border: none; color: white; padding: 13px;
    border-radius: 12px; font-size: 14px; font-weight: 700;
    cursor: pointer; transition: all 0.2s;
    box-shadow: 0 4px 16px rgba(13,31,60,0.22);
    margin-top: 8px; position: relative; overflow: hidden;
    font-family: inherit;
}

.btn-recommend::before {
    content: ''; position: absolute;
    top: 0; left: -100%; width: 100%; height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.12), transparent);
    transition: left 0.5s;
}

.btn-recommend:hover::before { left: 100%; }

.btn-recommend:hover {
    background: linear-gradient(135deg, #1B3A6B 0%, #4A7EC0 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(13,31,60,0.3);
}

.btn-recommend:disabled { opacity: 0.5; cursor: not-allowed; transform: none; }

/* ===== BACK BAR ===== */
.back-bar {
    padding: 10px 16px;
    background: #EAF0FB; border-bottom: 1px solid #DCE8F5;
    flex-shrink: 0;
}

.back-bar button {
    background: none; border: none; color: #2E5FA3;
    font-size: 13px; cursor: pointer; font-weight: 600;
    padding: 0; display: flex; align-items: center; gap: 6px;
    font-family: inherit;
}

.back-bar button:hover { text-decoration: underline; color: #0D1F3C; }

/* ===== MESSAGES ===== */
.chatbot-messages {
    flex: 1; padding: 16px; overflow-y: auto;
    background: #F4F7FB;
    display: flex; flex-direction: column; gap: 12px;
}

.message { display: flex; gap: 10px; animation: fadeInMsg 0.3s ease-out; }

@keyframes fadeInMsg {
    from { opacity: 0; transform: translateY(10px); }
    to   { opacity: 1; transform: translateY(0); }
}

.user-message { flex-direction: row-reverse; }

.message-avatar {
    width: 32px; height: 32px; border-radius: 50%;
    background: linear-gradient(135deg, #0D1F3C, #2E5FA3);
    display: flex; align-items: center; justify-content: center;
    font-size: 15px; flex-shrink: 0; align-self: flex-end;
}

.user-message .message-avatar {
    background: linear-gradient(135deg, #2E5FA3, #4A7EC0);
}

.message-content { flex: 1; max-width: calc(100% - 46px); }

.message-bubble {
    background: white; padding: 11px 14px;
    border-radius: 14px 14px 14px 4px;
    box-shadow: 0 2px 8px rgba(13,31,60,0.07);
    line-height: 1.6; color: #0D1F3C;
    font-size: 14px; word-break: break-word;
    border: 1px solid #DCE8F5;
}

.user-message .message-bubble {
    background: linear-gradient(135deg, #0D1F3C 0%, #2E5FA3 100%);
    color: white; border-color: transparent;
    border-radius: 14px 14px 4px 14px;
}

/* ===== TYPING INDICATOR ===== */
.typing-indicator { padding: 0 16px 12px; flex-shrink: 0; display: none; }
.typing-indicator.active { display: block; }

.typing-dots {
    background: white; padding: 11px 16px; border-radius: 14px;
    display: inline-flex; gap: 5px;
    box-shadow: 0 2px 8px rgba(13,31,60,0.07);
    border: 1px solid #DCE8F5;
}

.typing-dots span {
    width: 7px; height: 7px; background: #2E5FA3;
    border-radius: 50%; animation: typingDot 1.4s infinite;
}

.typing-dots span:nth-child(2) { animation-delay: 0.2s; }
.typing-dots span:nth-child(3) { animation-delay: 0.4s; }

@keyframes typingDot {
    0%, 60%, 100% { transform: translateY(0); }
    30%           { transform: translateY(-7px); }
}

/* ===== CHAT INPUT ===== */
.chatbot-input {
    display: flex; align-items: center;
    padding: 12px 16px; background: white;
    border-top: 1px solid #DCE8F5; flex-shrink: 0;
}

.chat-text-input {
    flex: 1 !important;
    border: 1px solid #DCE8F5 !important;
    padding: 10px 16px !important; border-radius: 25px !important;
    outline: none !important; font-size: 14px !important;
    transition: border-color 0.2s !important;
    background: #F4F7FB !important; color: #0D1F3C !important;
    font-family: inherit !important;
}

.chat-text-input:focus {
    border-color: #2E5FA3 !important; background: white !important;
}

.chat-text-input::placeholder { color: #A8C4E0 !important; }

.chatbot-input button {
    background: linear-gradient(135deg, #0D1F3C 0%, #2E5FA3 100%);
    border: none; color: white; width: 40px; height: 40px;
    border-radius: 50%; margin-left: 10px; cursor: pointer;
    display: flex; align-items: center; justify-content: center;
    transition: all 0.2s; flex-shrink: 0;
}

.chatbot-input button:hover { transform: scale(1.08); box-shadow: 0 4px 12px rgba(13,31,60,0.25); }
.chatbot-input button:disabled { opacity: 0.5; cursor: not-allowed; transform: none; }

/* ===== SCROLLBAR ===== */
.chatbot-messages::-webkit-scrollbar,
.needs-form::-webkit-scrollbar { width: 4px; }

.chatbot-messages::-webkit-scrollbar-thumb,
.needs-form::-webkit-scrollbar-thumb { background: #A8C4E0; border-radius: 10px; }

/* ===== RESPONSIVE ===== */
@media (max-width: 480px) {
    .chatbot-container {
        width: calc(100vw - 20px);
        height: calc(100vh - 120px);
        right: 10px; bottom: 90px;
    }
}
</style>

<script>
// ===== STATE =====
const userNeeds = {
    occasion: '',
    flavor: '',
    size: '',
    budget: ''
};

// ===== TOGGLE CHATBOT =====
function toggleChatbot() {
    const container = document.getElementById('chatbotContainer');
    container.classList.toggle('active');
}

// ===== SELECT CHIP =====
function selectChip(element, field) {
    // Remove active từ các chips cùng group
    const allChips = element.parentElement.querySelectorAll('.chip');
    allChips.forEach(chip => chip.classList.remove('active'));
    
    // Add active vào chip được click
    element.classList.add('active');
    
    // Lưu vào state
    userNeeds[field] = element.textContent.trim();
    
    console.log('Selected:', field, '=', userNeeds[field]);
}

// ===== SUBMIT NEEDS =====
async function submitNeeds() {
    const btn = document.getElementById('btnRecommend');
    const extraNote = document.getElementById('extraNote').value.trim();
    
    console.log('Submit needs:', userNeeds, 'Extra:', extraNote);
    
    // Build message từ nhu cầu
    const parts = [];
    if (userNeeds.occasion) parts.push('Dịp: ' + userNeeds.occasion);
    if (userNeeds.flavor) parts.push('Vị thích: ' + userNeeds.flavor);
    if (userNeeds.size) parts.push('Số người: ' + userNeeds.size);
    if (userNeeds.budget) parts.push('Ngân sách: ' + userNeeds.budget);
    if (extraNote) parts.push('Yêu cầu thêm: ' + extraNote);
    
    if (parts.length === 0) {
        alert('Bạn hãy chọn ít nhất một thông tin nhé! 😊');
        return;
    }
    
    const needsMessage = parts.join(' | ');
    console.log('Message:', needsMessage);
    
    // Chuyển sang screen chat
    document.getElementById('screenForm').classList.remove('active');
    document.getElementById('screenChat').classList.add('active');
    
    // Add user message
    addMessage(needsMessage, 'user');
    
    // Disable button
    btn.disabled = true;
    
    // Show typing
    document.getElementById('typingIndicator').classList.add('active');
    scrollToBottom();
    
    // Call API
    await callChatAPI(needsMessage);
    
    // Enable button
    btn.disabled = false;
}

// ===== SEND MESSAGE =====
async function sendMessage() {
    const input = document.getElementById('chatInput');
    const sendBtn = document.getElementById('sendBtn');
    const message = input.value.trim();
    
    console.log('Send message:', message);
    
    if (!message || sendBtn.disabled) {
        console.log('Empty or disabled');
        return;
    }
    
    // Add user message
    addMessage(message, 'user');
    input.value = '';
    
    // Disable send button
    sendBtn.disabled = true;
    
    // Show typing
    document.getElementById('typingIndicator').classList.add('active');
    scrollToBottom();
    
    // Call API
    await callChatAPI(message);
    
    // Enable send button
    sendBtn.disabled = false;
    input.focus();
}

// ===== CALL API =====
async function callChatAPI(message) {
    try {
        console.log('Calling API with:', message);
        
        const contextPath = '<%= request.getContextPath() %>';
        const url = contextPath + '/api/chatbot/chat';
        
        console.log('API URL:', url);
        
        const response = await fetch(url, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ message: message })
        });
        
        console.log('Response status:', response.status);
        
        const data = await response.json();
        console.log('Response data:', data);
        
        // Hide typing
        document.getElementById('typingIndicator').classList.remove('active');
        
        // Add bot response
        setTimeout(() => {
            const botMessage = data.success ? data.response : 'Xin lỗi, có lỗi xảy ra. Vui lòng thử lại! 😢';
            addMessage(botMessage, 'bot');
        }, 300);
        
    } catch (error) {
        console.error('Chatbot error:', error);
        document.getElementById('typingIndicator').classList.remove('active');
        addMessage('Không thể kết nối server. Vui lòng thử lại! 😢', 'bot');
    }
}

// ===== ADD MESSAGE =====
function addMessage(text, sender) {
    const messagesDiv = document.getElementById('chatMessages');
    
    const messageDiv = document.createElement('div');
    messageDiv.className = 'message ' + sender + '-message';
    
    const avatar = document.createElement('div');
    avatar.className = 'message-avatar';
    avatar.textContent = sender === 'user' ? '👤' : '🤖';
    
    const contentDiv = document.createElement('div');
    contentDiv.className = 'message-content';
    
    const bubble = document.createElement('div');
    bubble.className = 'message-bubble';
    bubble.innerHTML = formatMessage(text);
    
    contentDiv.appendChild(bubble);
    messageDiv.appendChild(avatar);
    messageDiv.appendChild(contentDiv);
    messagesDiv.appendChild(messageDiv);
    
    scrollToBottom();
}

// ===== FORMAT MESSAGE =====
function formatMessage(text) {
    return text
        .replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
        .replace(/\*(.*?)\*/g, '<em>$1</em>')
        .replace(/\n/g, '<br>');
}

// ===== GO BACK =====
function goBack() {
    document.getElementById('screenChat').classList.remove('active');
    document.getElementById('screenForm').classList.add('active');
    document.getElementById('chatMessages').innerHTML = '';
    document.getElementById('chatInput').value = '';
}

// ===== SCROLL TO BOTTOM =====
function scrollToBottom() {
    const messagesDiv = document.getElementById('chatMessages');
    setTimeout(() => {
        messagesDiv.scrollTop = messagesDiv.scrollHeight;
    }, 100);
}

// ===== HANDLE ENTER KEY =====
function handleKeyPress(event) {
    if (event.key === 'Enter') {
        event.preventDefault();
        sendMessage();
    }
}
</script>
