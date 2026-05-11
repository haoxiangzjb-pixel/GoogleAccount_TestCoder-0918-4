// Groovy DSL 构建任务定义

plugins {
    id 'java'
    id 'application'
}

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
    description = '执行自定义构建流程'
    
    doLast {
        println '========================================='
        println '       自定义构建任务开始执行'
        println '========================================='
        println "项目名称: ${project.name}"
        println "项目版本: ${project.version ?: '未指定'}"
        println "Java 版本: ${sourceCompatibility}"
        println '========================================='
    }
}

// 编译任务
tasks.register('compile') {
    group = 'Build'
    description = '编译源代码'
    
    dependsOn 'classes'
    
    doLast {
        println '源代码编译完成!'
    }
}

// 打包任务
tasks.register('package') {
    group = 'Build'
    description = '打包应用程序'
    
    dependsOn 'compile', 'jar'
    
    doLast {
        println '应用程序打包完成!'
        println "输出文件: ${jar.archiveFile.get()}"
    }
}

// 清理任务
tasks.register('cleanBuild') {
    group = 'Build'
    description = '清理构建产物'
    
    doLast {
        delete layout.buildDirectory
        println '构建目录已清理!'
    }
}

// 运行任务配置
application {
    mainClass = 'com.example.Main'
}

// 默认任务
defaultTasks 'customBuild', 'package'
