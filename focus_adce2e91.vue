// Vue 自定义指令：v-focus
// 用于在元素插入 DOM 时自动聚焦输入框

export default {
  mounted(el) {
    // 确保元素是可聚焦的，然后聚焦
    if (typeof el.focus === 'function') {
      el.focus()
    }
  }
}
