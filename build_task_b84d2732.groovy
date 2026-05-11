// Groovy DSL 构建任务定义

plugins {
    id 'java'
    id 'application'
}

group = 'com.example'
version = '1.0.0'

repositories {
    mavenCentral()
}

dependencies {
    implementation 'org.apache.commons:commons-lang3:3.14.0'
    testImplementation 'junit:junit:4.13.2'
}

// 自定义构建任务
tasks.register('customBuild') {
    group = 'Build'
    description = '执行自定义构建任务'
    
    doLast {
        println '开始执行自定义构建...'
        println "项目版本: ${version}"
        println "项目分组: ${group}"
        println '构建完成!'
    }
}

// 编译任务
tasks.register('compile') {
    group = 'Build'
    description = '编译源代码'
    
    doLast {
        println '正在编译源代码...'
    }
}

// 打包任务
tasks.register('package') {
    group = 'Build'
    description = '打包应用程序'
    dependsOn 'compile'
    
    doLast {
        println '正在打包应用程序...'
    }
}

// 清理任务
tasks.register('cleanBuild') {
    group = 'Build'
    description = '清理构建产物'
    
    doLast {
        println '正在清理构建目录...'
    }
}

// 设置主类
application {
    mainClass = 'com.example.Main'
}
