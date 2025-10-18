<template>
  <div class="container">
    <h2>Vue 自定义聚焦指令示例</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会自动获得焦点" 
      class="input-field"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框不会自动获得焦点" 
      class="input-field"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 当被绑定元素插入到 DOM 中时……
      mounted(el) {
        // 聚焦元素
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
.container {
  padding: 20px;
}

.input-field {
  padding: 10px;
  margin: 5px;
  border: 2px solid #ccc;
  border-radius: 4px;
}

.input-field:focus {
  border-color: #409eff;
  outline: none;
}
</style>