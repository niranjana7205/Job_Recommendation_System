<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Chat page</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- WebSocket libs -->
    <script src="https://cdn.jsdelivr.net/npm/sockjs-client@1/dist/sockjs.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/stompjs@2.3.3/lib/stomp.min.js"></script>


    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        .chat1 {
            font-family: 'Inter', Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        /* ─── CHAT CONTAINER ─── */
        .chat-container {
            width: 100%;
            max-width: 900px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            display: flex;
            flex-direction: column;
            height: 85vh;
            max-height: 700px;
            animation: slideUp 0.4s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ─── CHAT HEADER ─── */
        .chat-header {
            background: linear-gradient(135deg, #4a90e2 0%, #357abd 100%);
            padding: 20px 25px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .company-avatar {
            width: 50px;
            height: 50px;
            background: rgba(255, 255, 255, 0.2);
            border: 3px solid rgba(255, 255, 255, 0.3);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 22px;
            font-weight: 700;
        }

        .header-info h2 {
            color: white;
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 3px;
        }

        .status-indicator {
            display: flex;
            align-items: center;
            gap: 6px;
            color: rgba(255, 255, 255, 0.9);
            font-size: 13px;
        }

        .status-dot {
            width: 8px;
            height: 8px;
            background: #55efc4;
            border-radius: 50%;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; transform: scale(1); }
            50% { opacity: 0.6; transform: scale(1.2); }
        }

        .header-actions {
            display: flex;
            gap: 10px;
        }

        .header-btn {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: white;
            width: 38px;
            height: 38px;
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s;
            font-size: 18px;
        }

        .header-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: scale(1.05);
        }

        /* ─── MESSAGES AREA ─── */
        .messages-container {
            flex: 1;
            overflow-y: auto;
            padding: 25px;
            background: #f8f9fa;
            background-image:
                repeating-linear-gradient(45deg, transparent, transparent 10px, rgba(74, 144, 226, 0.02) 10px, rgba(74, 144, 226, 0.02) 20px);
        }

        .messages-container::-webkit-scrollbar {
            width: 8px;
        }

        .messages-container::-webkit-scrollbar-track {
            background: #f1f1f1;
        }

        .messages-container::-webkit-scrollbar-thumb {
            background: #4a90e2;
            border-radius: 4px;
        }

        .messages-container::-webkit-scrollbar-thumb:hover {
            background: #357abd;
        }

        /* ─── DATE DIVIDER ─── */
        .date-divider {
            text-align: center;
            margin: 20px 0;
            position: relative;
        }

        .date-divider span {
            background: white;
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 12px;
            color: #6b7280;
            font-weight: 600;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }

        /* ─── MESSAGE BUBBLE ─── */
        .message {
            display: flex;
            margin-bottom: 16px;
            animation: fadeIn 0.3s ease;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .message.me {
            justify-content: flex-end;
        }

        .message.other {
            justify-content: flex-start;
        }

        .message-content {
            max-width: 65%;
            display: flex;
            flex-direction: column;
        }

        .message.me .message-content {
            align-items: flex-end;
        }

        .message.other .message-content {
            align-items: flex-start;
        }

        .sender-name {
            font-size: 11px;
            font-weight: 600;
            color: #6b7280;
            margin-bottom: 4px;
            padding: 0 12px;
        }

        .bubble {
            padding: 12px 16px;
            border-radius: 18px;
            word-wrap: break-word;
            position: relative;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }

        .message.me .bubble {
            background: linear-gradient(135deg, #4a90e2, #357abd);
            color: white;
            border-bottom-right-radius: 4px;
        }

        .message.other .bubble {
            background: white;
            color: #1a1a1a;
            border-bottom-left-radius: 4px;
            border: 1px solid #e5e7eb;
        }

        .message-text {
            font-size: 14px;
            line-height: 1.5;
            margin-bottom: 4px;
        }

        .message-time {
            font-size: 10px;
            opacity: 0.7;
            text-align: right;
        }

        .message.other .message-time {
            color: #6b7280;
        }

        /* ─── TYPING INDICATOR ─── */
        .typing-indicator {
            display: none;
            align-items: center;
            gap: 8px;
            padding: 12px 16px;
            background: white;
            border-radius: 18px;
            border-bottom-left-radius: 4px;
            max-width: 80px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            margin-bottom: 16px;
        }

        .typing-indicator.active {
            display: flex;
        }

        .typing-dot {
            width: 8px;
            height: 8px;
            background: #9ca3af;
            border-radius: 50%;
            animation: typing 1.4s infinite;
        }

        .typing-dot:nth-child(2) { animation-delay: 0.2s; }
        .typing-dot:nth-child(3) { animation-delay: 0.4s; }

        @keyframes typing {
            0%, 60%, 100% { transform: translateY(0); }
            30% { transform: translateY(-10px); }
        }

        /* ─── INPUT AREA ─── */
        .input-container {
            padding: 20px 25px;
            background: white;
            border-top: 1px solid #e5e7eb;
            display: flex;
            gap: 12px;
            align-items: center;
        }

        .input-wrapper {
            flex: 1;
            display: flex;
            align-items: center;
            background: #f3f4f6;
            border-radius: 24px;
            padding: 4px 8px 4px 18px;
            border: 2px solid transparent;
            transition: all 0.3s;
        }

        .input-wrapper:focus-within {
            background: white;
            border-color: #4a90e2;
            box-shadow: 0 0 0 4px rgba(74, 144, 226, 0.1);
        }

        #messageInput {
            flex: 1;
            border: none;
            background: transparent;
            padding: 12px 8px;
            font-size: 14px;
            font-family: inherit;
            outline: none;
            color: #1a1a1a;
        }

        #messageInput::placeholder {
            color: #9ca3af;
        }

        .input-actions {
            display: flex;
            gap: 6px;
        }

        .input-btn {
            background: transparent;
            border: none;
            color: #6b7280;
            cursor: pointer;
            padding: 6px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            transition: all 0.3s;
        }

        .input-btn:hover {
            background: rgba(74, 144, 226, 0.1);
            color: #4a90e2;
        }

        .send-btn {
            background: linear-gradient(135deg, #4a90e2, #357abd);
            border: none;
            color: white;
            width: 48px;
            height: 48px;
            border-radius: 50%;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(74, 144, 226, 0.4);
        }

        .send-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 16px rgba(74, 144, 226, 0.5);
        }

        .send-btn:active {
            transform: scale(0.95);
        }

        .send-btn:disabled {
            background: #d1d5db;
            cursor: not-allowed;
            box-shadow: none;
        }

        /* ─── EMPTY STATE ─── */
        .empty-state {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100%;
            color: #9ca3af;
        }

        .empty-state i {
            font-size: 64px;
            margin-bottom: 16px;
            opacity: 0.5;
        }

        .empty-state h3 {
            font-size: 18px;
            color: #6b7280;
            margin-bottom: 8px;
        }

        .empty-state p {
            font-size: 14px;
            color: #9ca3af;
        }

        /* ─── RESPONSIVE ─── */
        @media (max-width: 768px) {
            .chat-container {
                height: 100vh;
                max-height: 100vh;
                border-radius: 0;
            }

            .message-content {
                max-width: 80%;
            }

            .messages-container {
                padding: 15px;
            }

            .input-container {
                padding: 15px;
            }

            .header-actions {
                display: none;
            }
        }

           .wo\/4 {
                    width: 55%;
                  }

/* ═══════════════════════════════════════════
   MODERN NAVIGATION - EXACTLY LIKE IMAGE
   ═══════════════════════════════════════════ */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* Header */
.modern-header {
    background: white;
    border-bottom: 1px solid #e5e7eb;
    position: sticky;
    top: 0;
    z-index: 1000;
    width: 100%;
    font-family: Inter, sans-serif;
}

.header-container {
    max-width: 1400px;
    margin: 0 auto;
    padding: 50px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    height: 70px;
}

/* Logo Section */
.logo-section {
    display: flex;
    align-items: center;
    gap: 12px;
}

.logo-icon {
    width: 42px;
    height: 42px;
    background: linear-gradient(135deg, #4f46e5 0%, #6366f1 100%);
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 22px;
}

.logo-text {
    font-size: 26px;
    font-weight: 700;
    color: #1a1a1a;
    letter-spacing: -0.5px;
}

/* Desktop Navigation */
.desktop-nav {
    display: flex;
    margin-right: 30px;
}

.desktop-nav ul {
    list-style: none;
    display: flex;
    gap: 8px;
    margin: 0;
    padding: 0;
    align-items: center;
}

.desktop-nav ul li {
    margin: 0;
}

.desktop-nav ul li a {
    color: #000;
    text-decoration: none;
    padding: 8px 20px;
    display: block;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 400;
    transition: all 0.2s ease;
    white-space: nowrap;
}

.desktop-nav ul li a:hover {
    color: #7188ff;

}

.desktop-nav ul li a.active {
    color: #7188ff;

    font-weight: 600;
}

/* Mobile Hamburger - Hidden on Desktop */
.mobile-hamburger {
    display: none;
    flex-direction: column;
    background: transparent;
    border: none;
    cursor: pointer;
    padding: 8px;
    gap: 5px;
}

.mobile-hamburger span {
    width: 24px;
    height: 2.5px;
    background: #1a1a1a;
    border-radius: 3px;
    transition: all 0.3s ease;
}

.mobile-hamburger.active span:nth-child(1) {
    transform: rotate(45deg) translate(6px, 6px);
}

.mobile-hamburger.active span:nth-child(2) {
    opacity: 0;
}

.mobile-hamburger.active span:nth-child(3) {
    transform: rotate(-45deg) translate(7px, -7px);
}

/* Mobile Menu Overlay */
.mobile-menu-overlay {
    display: none;
    position: fixed;
    top: 70px;
    left: 0;
    width: 100%;
    height: calc(100vh - 70px);
    background: rgba(0, 0, 0, 0.5);
    z-index: 998;
    opacity: 0;
    transition: opacity 0.3s ease;
}

.mobile-menu-overlay.active {
    display: block;
    opacity: 1;
}

/* Mobile Menu */
.mobile-menu {
    display: none;
    position: fixed;
    top: 70px;
    right: -100%;
    width: 280px;
    height: calc(100vh - 70px);
    background: white;
    box-shadow: -2px 0 10px rgba(0, 0, 0, 0.1);
    z-index: 999;
    transition: right 0.3s ease;
    overflow-y: auto;
    padding: 20px 0;
}

.mobile-menu.active {
    right: 0;
}

.mobile-menu ul {
    list-style: none;
    padding: 0;
    margin: 0;
}

.mobile-menu ul li {
    border-bottom: 1px solid #f3f4f6;
}

.mobile-menu ul li a {
    display: block;
    padding: 16px 25px;
    color: #6b7280;
    text-decoration: none;
    font-size: 15px;
    font-weight: 500;
    transition: all 0.2s ease;
}

.mobile-menu ul li a:hover {
    background: #f9fafb;
    color: #4f46e5;
    padding-left: 30px;
}

.mobile-menu ul li a.active {
    color: #4f46e5;
    background: #eef2ff;
    font-weight: 600;
    border-left: 3px solid #4f46e5;
}

/* ═══════════════════════════════════════════
   RESPONSIVE
   ═══════════════════════════════════════════ */

@media (max-width: 968px) {
    .desktop-nav {
        display: none;
    }

    .mobile-hamburger {
        display: flex;
    }

    .mobile-menu {
        display: block;
    }

    .header-container {
        padding: 0 20px;
    }
}

/* ═══════════════════════════════════════════
   CHAT CONTAINER ADJUSTMENTS
   ═══════════════════════════════════════════ */

.chat1 {
    font-family: 'Inter', Arial, sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: calc(100vh - 70px);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

/* Rest of your chat styles remain the same... */
    </style>
</head>

<body>
<!-- ===== Modern Navigation Header ===== -->
<header class="modern-header">
  <div class="header-container">
       <div class="logo-section">
         <div class="logo-icon">
           <i class="bi bi-stripe"></i>
         </div>
         <span class="logo-text">Skill Gap</span>
       </div>

    <!-- Desktop Navigation -->
    <nav class="desktop-nav">
      <ul>
        <li><a href="${pageContext.request.contextPath}/UserHome">Home</a></li>
        <li><a href="${pageContext.request.contextPath}/UpdateProfile">Update Profile</a></li>
        <li><a href="${pageContext.request.contextPath}/viewJobs">Job Details</a></li>
        <li><a href="${pageContext.request.contextPath}/ApplicationStatus">Application Status</a></li>
        <li><a href="${pageContext.request.contextPath}/User_Chat_Requests" class="active">Chat</a></li>
        <li><a href="${pageContext.request.contextPath}/">Logout</a></li>
      </ul>
    </nav>

    <!-- Mobile Hamburger -->
    <button class="mobile-hamburger" id="mobileToggle">
      <span></span>
      <span></span>
      <span></span>
    </button>
  </div>
</header>

<!-- Mobile Menu Overlay -->
<div class="mobile-menu-overlay" id="mobileOverlay"></div>

<!-- Mobile Menu -->
<nav class="mobile-menu" id="mobileMenu">
  <ul>
    <li><a href="${pageContext.request.contextPath}/UserHome">Home</a></li>
    <li><a href="${pageContext.request.contextPath}/UpdateProfile">Update Profile</a></li>
    <li><a href="${pageContext.request.contextPath}/viewJobs">Job Details</a></li>
    <li><a href="${pageContext.request.contextPath}/ApplicationStatus">Application Status</a></li>
    <li><a href="${pageContext.request.contextPath}/User_Chat_Requests" class="active">Chat</a></li>
    <li><a href="${pageContext.request.contextPath}/">Logout</a></li>
  </ul>
</nav>

<div class="chat1">
<div class="chat-container">
    <!-- ... rest of your chat code ... -->

    <!-- ═══════ CHAT HEADER ═══════ -->
    <div class="chat-header">
        <div class="header-left">
            <div class="company-avatar">
                <c:choose>
                    <c:when test="${not empty companyName}">
                        ${companyName.substring(0, 1).toUpperCase()}
                    </c:when>
                    <c:otherwise>C</c:otherwise>
                </c:choose>
            </div>
            <div class="header-info">
                <h2>${not empty companyName ? companyName : 'Company Chat'}</h2>
                <div class="status-indicator">
                    <span class="status-dot"></span>
                    <span>Online</span>
                </div>
            </div>
        </div>
        <div class="header-actions">
            <button class="header-btn" onclick="window.location.href='/User_Chat_Requests'" title="Back to Requests">
                <i class="bi bi-arrow-left"></i>
            </button>
            <button class="header-btn" title="More options">
                <i class="bi bi-three-dots-vertical"></i>
            </button>
        </div>
    </div>

    <!-- ═══════ MESSAGES AREA ═══════ -->
    <div id="messagesContainer" class="messages-container">
        <c:choose>
            <c:when test="${not empty messages}">
                <div class="date-divider">
                    <span>Today</span>
                </div>

                <c:forEach var="msg" items="${messages}">
                    <div class="message ${msg.senderType == 'USER' ? 'me' : 'other'}">
                        <div class="message-content">
                            <c:if test="${msg.senderType != 'USER'}">
                                <span class="sender-name">${msg.senderName}</span>
                            </c:if>
                            <div class="bubble">
                                <div class="message-text">${msg.message}</div>
                                <div class="message-time">
                                    <fmt:formatDate value="${msg.sentAt}" pattern="HH:mm"/>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <i class="bi bi-chat-dots"></i>
                    <h3>No messages yet</h3>
                    <p>Start the conversation by sending a message</p>
                </div>
            </c:otherwise>
        </c:choose>

        <!-- Typing indicator -->
        <div id="typingIndicator" class="typing-indicator">
            <div class="typing-dot"></div>
            <div class="typing-dot"></div>
            <div class="typing-dot"></div>
        </div>
    </div>

    <!-- ═══════ INPUT AREA ═══════ -->
    <div class="input-container">
        <div class="input-wrapper">
            <input
                type="text"
                id="messageInput"
                placeholder="Type a message..."
                autocomplete="off"
                onkeypress="handleKeyPress(event)"
            />
            <div class="input-actions">
                <button class="input-btn" title="Emoji">
                    <i class="bi bi-emoji-smile"></i>
                </button>
                <button class="input-btn" title="Attach file">
                    <i class="bi bi-paperclip"></i>
                </button>
            </div>
        </div>
        <button id="sendBtn" class="send-btn" onclick="sendMessage()" title="Send message">
            <i class="bi bi-send-fill"></i>
        </button>
    </div>

</div>
</div>
<script>
    // ===== REQUIRED DATA =====
    let chatRequestId = "${chatRequestId}";
    let senderId = "${sessionScope.User_id}";
    let senderType = "USER";
    let senderName = "${sessionScope.User_name}";

    // ===== SCROLL TO BOTTOM =====
    function scrollToBottom() {
        const container = document.getElementById("messagesContainer");
        setTimeout(() => {
            container.scrollTop = container.scrollHeight;
        }, 100);
    }

    // Initial scroll
    scrollToBottom();

    // ===== SOCKET CONNECTION =====
    let socket = new SockJS("/chat-websocket");
    let stompClient = Stomp.over(socket);

    stompClient.connect({}, function () {
        console.log("✅ WebSocket Connected");

        // Subscribe to chat topic
        stompClient.subscribe("/topic/chat/" + chatRequestId, function (response) {
            console.log("📨 Received message:", response.body);
            let msg = JSON.parse(response.body);
            console.log("📩 Parsed message:", msg);
            showMessage(msg);
        });
    }, function(error) {
        console.error("❌ WebSocket connection error:", error);
    });

    // ===== SEND MESSAGE =====
    function sendMessage() {
        let input = document.getElementById("messageInput");
        let text = input.value.trim();

        if (text === "") return;

        console.log("📤 Sending message:", text);

        // Disable send button
        let sendBtn = document.getElementById("sendBtn");
        sendBtn.disabled = true;

        let messageData = {
            chatRequestId: chatRequestId,
            senderId: senderId,
            senderType: senderType,
            senderName: senderName,
            message: text
        };

        console.log("📤 Message data:", messageData);

        stompClient.send("/app/chat.send", {}, JSON.stringify(messageData));

        input.value = "";

        // Re-enable send button
        setTimeout(() => {
            sendBtn.disabled = false;
            input.focus();
        }, 300);
    }

    // ===== HANDLE ENTER KEY =====
    function handleKeyPress(event) {
        if (event.key === 'Enter' && !event.shiftKey) {
            event.preventDefault();
            sendMessage();
        }
    }

    // ===== SHOW MESSAGE =====
    function showMessage(msg) {
        const container = document.getElementById("messagesContainer");

        // Remove empty state if exists
        const emptyState = container.querySelector('.empty-state');
        if (emptyState) {
            emptyState.remove();

            // Add date divider
            const dateDivider = document.createElement("div");
            dateDivider.className = "date-divider";
            dateDivider.innerHTML = '<span>Today</span>';
            container.appendChild(dateDivider);
        }

        // Remove typing indicator if showing
        const typingIndicator = document.getElementById("typingIndicator");
        if (typingIndicator) {
            typingIndicator.classList.remove('active');
        }

        // Create message element
        const messageDiv = document.createElement("div");
        messageDiv.className = "message " + (msg.senderType === senderType ? "me" : "other");

        // Create message content wrapper
        const messageContent = document.createElement("div");
        messageContent.className = "message-content";

        // Add sender name for other users
        if (msg.senderType !== senderType) {
            const senderNameSpan = document.createElement("span");
            senderNameSpan.className = "sender-name";
            senderNameSpan.textContent = msg.senderName;
            messageContent.appendChild(senderNameSpan);
        }

        // Create bubble
        const bubble = document.createElement("div");
        bubble.className = "bubble";

        // Create message text
        const messageText = document.createElement("div");
        messageText.className = "message-text";
        messageText.textContent = msg.message;

        // Create time
        const messageTime = document.createElement("div");
        messageTime.className = "message-time";
        const now = new Date();
        const timeStr = now.getHours().toString().padStart(2, '0') + ':' +
                       now.getMinutes().toString().padStart(2, '0');
        messageTime.textContent = timeStr;

        // Assemble the message
        bubble.appendChild(messageText);
        bubble.appendChild(messageTime);
        messageContent.appendChild(bubble);
        messageDiv.appendChild(messageContent);

        // Add to container
        container.appendChild(messageDiv);
        scrollToBottom();
    }

    // ===== AUTO-FOCUS INPUT =====
    document.getElementById("messageInput").focus();
</script>
<script>
// ═══════════════════════════════════════════
// MODERN NAVIGATION TOGGLE
// ═══════════════════════════════════════════
document.addEventListener('DOMContentLoaded', function() {
    const mobileToggle = document.getElementById('mobileToggle');
    const mobileMenu = document.getElementById('mobileMenu');
    const mobileOverlay = document.getElementById('mobileOverlay');

    // Toggle mobile menu
    if (mobileToggle) {
        mobileToggle.addEventListener('click', function(e) {
            e.stopPropagation();
            mobileToggle.classList.toggle('active');
            mobileMenu.classList.toggle('active');
            mobileOverlay.classList.toggle('active');

            // Prevent body scroll when menu is open
            if (mobileMenu.classList.contains('active')) {
                document.body.style.overflow = 'hidden';
            } else {
                document.body.style.overflow = '';
            }
        });
    }

    // Close menu when clicking overlay
    if (mobileOverlay) {
        mobileOverlay.addEventListener('click', function() {
            mobileToggle.classList.remove('active');
            mobileMenu.classList.remove('active');
            mobileOverlay.classList.remove('active');
            document.body.style.overflow = '';
        });
    }

    // Close menu when clicking a link
    const mobileLinks = mobileMenu.querySelectorAll('a');
    mobileLinks.forEach(link => {
        link.addEventListener('click', function() {
            mobileToggle.classList.remove('active');
            mobileMenu.classList.remove('active');
            mobileOverlay.classList.remove('active');
            document.body.style.overflow = '';
        });
    });

    // Close menu on window resize if open
    window.addEventListener('resize', function() {
        if (window.innerWidth > 968 && mobileMenu.classList.contains('active')) {
            mobileToggle.classList.remove('active');
            mobileMenu.classList.remove('active');
            mobileOverlay.classList.remove('active');
            document.body.style.overflow = '';
        }
    });
});

</script>

</body>
</html>
