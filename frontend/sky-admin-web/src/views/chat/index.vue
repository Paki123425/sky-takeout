<template>
  <div class="chat-container">
    <div class="chat-header">
      <h3>AI 智能助手</h3>
      <span class="chat-subtitle">苍穹外卖运营问答</span>
    </div>

    <div class="chat-messages" ref="messagesContainer">
      <div v-if="messages.length === 0" class="welcome-tips">
        <div class="welcome-icon">🤖</div>
        <p>你好！我是苍穹外卖的智能助手</p>
        <div class="quick-tags">
          <span
            v-for="tag in quickTags"
            :key="tag"
            class="quick-tag"
            @click="sendQuick(tag)"
          >{{ tag }}</span>
        </div>
      </div>

      <div
        v-for="(msg, index) in messages"
        :key="index"
        class="message-row"
        :class="msg.role"
      >
        <div class="avatar" v-if="msg.role === 'assistant'">🤖</div>
        <div class="bubble" :class="msg.role">
          <div class="bubble-text">{{ msg.displayText }}</div>
          <span v-if="msg.isStreaming" class="typing-cursor">|</span>
        </div>
        <div class="avatar" v-if="msg.role === 'user'">👤</div>
      </div>

      <div v-if="isLoading && !streamingMessage" class="message-row assistant">
        <div class="avatar">🤖</div>
        <div class="bubble assistant">
          <span class="typing-dots"><i>.</i><i>.</i><i>.</i></span>
        </div>
      </div>
    </div>

    <div class="chat-input-area">
      <el-input
        v-model="inputMessage"
        type="textarea"
        :rows="2"
        placeholder="输入你的问题，如：今天订单量多少？"
        @keydown.native.enter.exact.prevent="sendMessage"
      />
      <el-button
        type="primary"
        :disabled="!inputMessage.trim() || isLoading"
        @click="sendMessage"
      >
        发送
      </el-button>
    </div>
  </div>
</template>

<script lang="ts">
import { Component, Vue } from 'vue-property-decorator'
import { getChatHistory } from '@/api/chat'
import { getToken } from '@/utils/cookies'

interface Message {
  role: 'user' | 'assistant'
  content: string
  displayText: string
  isStreaming: boolean
}

@Component({ name: 'AiChat' })
export default class extends Vue {
  private messages: Message[] = []
  private inputMessage = ''
  private isLoading = false
  private streamingMessage: Message | null = null
  private eventSource: EventSource | null = null

  private quickTags = [
    '今天订单量多少？',
    '最近热销菜品有哪些？',
    '帮我分析营业额趋势',
    '有什么经营建议？'
  ]

  mounted() {
    this.loadHistory()
  }

  beforeDestroy() {
    this.closeEventSource()
  }

  async loadHistory() {
    try {
      const res: any = await getChatHistory({})
      if (res.code === 1 && res.data) {
        const history: any[] = res.data
        history.reverse().forEach((item: any) => {
          this.messages.push({
            role: item.role,
            content: item.content,
            displayText: item.content,
            isStreaming: false
          })
        })
      }
    } catch (e) {
      // silently handle
    }
  }

  sendMessage() {
    const text = this.inputMessage.trim()
    if (!text || this.isLoading) return

    this.messages.push({
      role: 'user',
      content: text,
      displayText: text,
      isStreaming: false
    })
    this.inputMessage = ''
    this.isLoading = true

    const aiMsg: Message = {
      role: 'assistant',
      content: '',
      displayText: '',
      isStreaming: true
    }
    this.messages.push(aiMsg)
    this.streamingMessage = aiMsg

    const token = getToken() || ''
    const url = `/api/chat/stream?message=${encodeURIComponent(text)}&token=${encodeURIComponent(token)}`

    const eventSource = new EventSource(url)
    this.eventSource = eventSource

    eventSource.onmessage = (event: MessageEvent) => {
      try {
        const data = JSON.parse(event.data)
        if (data.startsWith('[ERROR]')) {
          aiMsg.displayText = data.substring(7)
          aiMsg.isStreaming = false
          aiMsg.content = aiMsg.displayText
          this.finishStreaming()
          return
        }
        aiMsg.displayText += data
        this.$nextTick(() => this.scrollToBottom())
      } catch (e) {
        // not JSON, use raw
        if (event.data.startsWith('[ERROR]')) {
          aiMsg.displayText = event.data.substring(7)
          aiMsg.isStreaming = false
          aiMsg.content = aiMsg.displayText
          this.finishStreaming()
          return
        }
        aiMsg.displayText += event.data
        this.$nextTick(() => this.scrollToBottom())
      }
    }

    eventSource.onerror = () => {
      if (!aiMsg.content && !aiMsg.displayText) {
        aiMsg.displayText = 'AI 助手暂时不可用，请稍后再试'
      }
      this.finishStreaming()
    }
  }

  sendQuick(tag: string) {
    this.inputMessage = tag
    this.sendMessage()
  }

  scrollToBottom() {
    const el = this.$refs.messagesContainer as HTMLElement
    if (el) {
      el.scrollTop = el.scrollHeight
    }
  }

  private closeEventSource() {
    if (this.eventSource) {
      this.eventSource.close()
      this.eventSource = null
    }
  }

  private finishStreaming() {
    if (this.streamingMessage) {
      this.streamingMessage.content = this.streamingMessage.displayText
      this.streamingMessage.isStreaming = false
      this.streamingMessage = null
    }
    this.isLoading = false
    this.closeEventSource()
  }
}
</script>

<style lang="scss" scoped>
.chat-container {
  display: flex;
  flex-direction: column;
  height: calc(100vh - 120px);
  background: #f5f7fa;
  border-radius: 8px;
  overflow: hidden;
}

.chat-header {
  padding: 16px 20px;
  background: #fff;
  border-bottom: 1px solid #ebeef5;

  h3 {
    margin: 0;
    font-size: 16px;
    color: #303133;
  }

  .chat-subtitle {
    font-size: 12px;
    color: #909399;
  }
}

.chat-messages {
  flex: 1;
  overflow-y: auto;
  padding: 20px;
}

.welcome-tips {
  text-align: center;
  padding: 60px 20px;

  .welcome-icon {
    font-size: 48px;
    margin-bottom: 12px;
  }

  p {
    color: #606266;
    margin-bottom: 20px;
  }
}

.quick-tags {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 8px;

  .quick-tag {
    padding: 6px 14px;
    background: #ecf5ff;
    color: #409eff;
    border-radius: 16px;
    font-size: 13px;
    cursor: pointer;
    transition: background 0.2s;

    &:hover {
      background: #d9ecff;
    }
  }
}

.message-row {
  display: flex;
  align-items: flex-start;
  margin-bottom: 16px;

  &.user {
    justify-content: flex-end;
  }

  .avatar {
    width: 36px;
    height: 36px;
    line-height: 36px;
    text-align: center;
    font-size: 20px;
    flex-shrink: 0;
  }
}

.bubble {
  max-width: 60%;
  padding: 10px 14px;
  border-radius: 12px;
  font-size: 14px;
  line-height: 1.6;
  word-break: break-word;

  &.user {
    background: #409eff;
    color: #fff;
    margin-right: 8px;
    border-bottom-right-radius: 4px;
  }

  &.assistant {
    background: #fff;
    color: #303133;
    margin-left: 8px;
    border-bottom-left-radius: 4px;
    box-shadow: 0 1px 2px rgba(0, 0, 0, 0.06);
  }

  .bubble-text {
    display: inline;
  }
}

.typing-cursor {
  display: inline;
  animation: blink 1s infinite;
  color: #409eff;
  font-weight: bold;
}

@keyframes blink {
  0%,
  50% {
    opacity: 1;
  }
  51%,
  100% {
    opacity: 0;
  }
}

.typing-dots {
  i {
    display: inline-block;
    animation: dotPulse 1.4s infinite;
    font-style: normal;
    font-weight: bold;
    color: #909399;

    &:nth-child(2) {
      animation-delay: 0.2s;
    }
    &:nth-child(3) {
      animation-delay: 0.4s;
    }
  }
}

@keyframes dotPulse {
  0%,
  80%,
  100% {
    opacity: 0;
  }
  40% {
    opacity: 1;
  }
}

.chat-input-area {
  display: flex;
  gap: 10px;
  padding: 12px 20px;
  background: #fff;
  border-top: 1px solid #ebeef5;

  .el-textarea {
    flex: 1;
  }

  .el-button {
    align-self: flex-end;
  }
}
</style>
