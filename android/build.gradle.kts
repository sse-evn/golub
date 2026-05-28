allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

subprojects {
    tasks.configureEach {
        val task = this
        if (task.name.contains("Kotlin", ignoreCase = true) || task.javaClass.name.contains("KotlinCompile", ignoreCase = true)) {
            try {
                val kotlinOptions = task.javaClass.getMethod("getKotlinOptions").invoke(task)
                val getLanguageVersion = kotlinOptions.javaClass.getMethod("getLanguageVersion")
                val setLanguageVersion = kotlinOptions.javaClass.getMethod("setLanguageVersion", String::class.java)
                val langVer = getLanguageVersion.invoke(kotlinOptions) as? String
                if (langVer == "1.6") {
                    setLanguageVersion.invoke(kotlinOptions, "1.8")
                }
                val getApiVersion = kotlinOptions.javaClass.getMethod("getApiVersion")
                val setApiVersion = kotlinOptions.javaClass.getMethod("setApiVersion", String::class.java)
                val apiVer = getApiVersion.invoke(kotlinOptions) as? String
                if (apiVer == "1.6") {
                    setApiVersion.invoke(kotlinOptions, "1.8")
                }
            } catch (e: Exception) {
                // Ignore if kotlinOptions or methods don't exist
            }
        }
    }
}
