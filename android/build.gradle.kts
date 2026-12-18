plugins {
    id("com.android.application") version "9.5.3" apply false
    id("dev.detekt") version "2.0.0-alpha.8" apply false
    id("io.github.ben-manes.versions") version "0.67.0"
    id("org.owasp.dependencycheck") version "13.1.0"
}

// ./gradlew dependencyUpdates lists libraries and plugins with newer stable releases.
tasks.named<com.github.benmanes.gradle.versions.updates.DependencyUpdatesTask>("dependencyUpdates") {
    rejectVersionIf { Regex("(?i)alpha|beta|rc|-m\\d|snapshot|dev").containsMatchIn(candidate.version) }
}

// ./gradlew dependencyCheckAggregate checks every library against known vulnerabilities.
// An NVD API key in the NVD_API_KEY environment variable makes its first database download much faster.
dependencyCheck {
    failBuildOnCVSS = 7.0f
    scanConfigurations = listOf("releaseRuntimeClasspath")
    formats = listOf("HTML", "JSON")
    nvd { apiKey = System.getenv("NVD_API_KEY") ?: "" }
    analyzers { assemblyEnabled = false; ossIndex { enabled = false } }
}
