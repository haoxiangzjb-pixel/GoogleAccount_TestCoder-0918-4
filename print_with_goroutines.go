package main

import (
	"fmt"
	"time"
)

func printNumber(num int) {
	fmt.Println(num)
}

func main() {
	// 使用WaitGroup等待所有goroutines完成
	var wg struct {
		done chan struct{}
	}
	wg.done = make(chan struct{})

	// 启动一个goroutine来打印数字1到10
	go func() {
		defer close(wg.done)
		for i := 1; i <= 10; i++ {
			go printNumber(i)
			// 添加短暂延迟以确保输出顺序更清晰
			time.Sleep(10 * time.Millisecond)
		}
	}()

	// 等待所有goroutines完成
	<-wg.done
	
	// 再等待一点时间以确保所有goroutine都完成打印
	time.Sleep(100 * time.Millisecond)
}