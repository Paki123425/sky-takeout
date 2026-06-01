var app = getApp()

Page({
  data: {
    messages: [],
    inputMessage: '',
    isLoading: false,
    scrollToView: '',
    quickTags: [
      '推荐招牌菜',
      '想吃辣的',
      '有什么优惠套餐',
      '推荐清淡的菜'
    ]
  },

  onLoad() {
    this.loadHistory()
  },

  getToken() {
    return wx.getStorageSync('uni_id_token') || ''
  },

  loadHistory() {
    var that = this
    wx.request({
      url: 'http://localhost:8080/user/chat/history',
      header: {
        'authentication': that.getToken()
      },
      success(res) {
        if (res.data && res.data.code === 1 && res.data.data) {
          var history = res.data.data.reverse()
          that.setData({ messages: history })
        }
      }
    })
  },

  onInput(e) {
    this.setData({ inputMessage: e.detail.value })
  },

  sendMessage() {
    var text = this.data.inputMessage.trim()
    if (!text || this.data.isLoading) return

    var messages = this.data.messages
    var msgId = Date.now()

    messages.push({
      id: msgId,
      role: 'user',
      content: text
    })

    this.setData({
      messages: messages,
      inputMessage: '',
      isLoading: true,
      scrollToView: 'msg-bottom'
    })

    var that = this
    wx.request({
      url: 'http://localhost:8080/user/chat/stream?message=' + encodeURIComponent(text),
      header: {
        'authentication': that.getToken()
      },
      enableChunked: true,
      success(res) {
        var data = res.data
        if (typeof data === 'string') {
          that.appendAssistantMessage(data)
        } else if (data && data.msg) {
          that.appendAssistantMessage(data.msg)
        } else {
          that.appendAssistantMessage('AI 助手暂时不可用')
        }
        that.setData({ isLoading: false })
      },
      fail() {
        that.appendAssistantMessage('AI 助手暂时不可用，请稍后再试')
        that.setData({ isLoading: false })
      }
    })
  },

  appendAssistantMessage(content) {
    var messages = this.data.messages
    messages.push({
      id: Date.now(),
      role: 'assistant',
      content: content
    })
    this.setData({
      messages: messages,
      scrollToView: 'msg-bottom'
    })
  },

  sendQuick(e) {
    var tag = e.currentTarget.dataset.tag
    this.setData({ inputMessage: tag })
    this.sendMessage()
  }
})
