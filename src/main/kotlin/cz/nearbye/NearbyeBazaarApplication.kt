package cz.nearbye

import org.springframework.boot.autoconfigure.SpringBootApplication
import org.springframework.boot.runApplication

@SpringBootApplication
class NearbyeBazaarApplication

fun main(args: Array<String>) {
    runApplication<NearbyeBazaarApplication>(*args)
}
