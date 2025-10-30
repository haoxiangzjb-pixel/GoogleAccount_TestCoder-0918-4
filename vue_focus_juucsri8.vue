<template>
  <div>
    <h1>Vue Focus Input Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    <br><br>
    <input type="text" placeholder="This input will not be focused" />
    <br><br>
    <input v-focus-delay="1000" type="text" placeholder="This input will be focused after a delay" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 自定义聚焦指令
    focus: {
      // 当被绑定的元素插入到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus();
      }
    },
    // 带有延迟的聚焦指令
    'focus-delay': {
      mounted(el, binding) {
        // 通过参数传递延迟时间，默认为500ms
        const delay = binding.value || 500;
        setTimeout(() => {
          el.focus();
        }, delay);
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>