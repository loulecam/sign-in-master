package com.example.mobile_sign_in

import io.flutter.embedding.android.FlutterActivity
import java.io.File
import java.io.IOException
import java.nio.file.Files
import java.nio.file.Paths
import java.security.KeyFactory
import java.security.PrivateKey
import java.security.Signature
import java.security.spec.PKCS8EncodedKeySpec
import android.util.Base64
import androidx.annotation.NonNull
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity()
{
    private val CHANNEL = "com.example.mobile_sign_in/signature"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
                call, result ->
            if (call.method == "encrypt"){
                val sharedKey: String? = call.argument<String>("key")
                val hash: String? = call.argument<String>("hash")

                sharedKey?.let { sharedKey ->
                    hash?.let { hash ->
                        val exampleHash = hash.toByteArray()
                        val encryptedData = encryptHashWithPrivateKey(exampleHash, sharedKey)
                        result.success(Base64.encode(encryptedData, Base64.DEFAULT))
                    }?: result.error("-1", "No hash", null)
                }?: result.error("-1", "No sharedkey", null)
            } else {
                result.notImplemented()
            }
        }
    }

    /**
     * Encrypts a hash using a private key stored in the device.
     * @param hash The hash to be encrypted.
     * @param privateKeyPath The path to the private key file.
     * @return The encrypted hash as a Base64 encoded string.
     */
    fun encryptHashWithPrivateKey(hash: ByteArray, privateKeyString: String): ByteArray {
        // Load the private key from the specified file
        val privateKey = loadPrivateKey(privateKeyString)

        // Use the private key to sign the hash
        val signature = Signature.getInstance("SHA256withRSA")
        signature.initSign(privateKey)
        signature.update(hash)
        val signedHash = signature.sign()
        println(signedHash)
        // Return the signed hash as a Base64 encoded string
        //return Base64.getEncoder().encodeToString(signedHash)
        return signedHash
    }

    /**
     * Loads a private key from a file.
     * @param keyPath The path to the private key file.
     * @return The PrivateKey object.
     */
    fun loadPrivateKey(key: String): PrivateKey {
        /*val keyBytes = Files.readAllBytes(Paths.get(keyPath))
        val key = String(keyBytes)
            .replace("-----BEGIN PRIVATE KEY-----", "")
            .replace("-----END PRIVATE KEY-----", "")
            .replace("\n", "")*/
        val decoded = Base64.decode(key, Base64.DEFAULT)
        val keySpec = PKCS8EncodedKeySpec(decoded)
        val keyFactory = KeyFactory.getInstance("RSA")
        return keyFactory.generatePrivate(keySpec)
    }

    // Example usage
    fun main() {
        // Example hash to encrypt (replace with your actual hash data)
        val exampleHash = "fe4d431b56d0effa8573a82df7315934865c24ea4a04bbba1ac3a0f52536562c".toByteArray()

        // Path to the private key file stored on the device
        val privateKeyPath = "C:\\Users\\lesca\\Desktop\\int\\certificats\\device\\decrypted_device.key"
        //val outputfile = "C:\\Users\\lesca\\Desktop\\int\\testpython\\output.txt"

        // Encrypt the hash
        try {
            val encryptedHash = encryptHashWithPrivateKey(exampleHash, privateKeyPath)
            println("Encrypted Hash: ")
            //println(String(encryptedHash))
            //writeByteArrayToFile(encryptedHash, outputfile)
        } catch (e: Exception) {
            e.printStackTrace()
            println("Error during encryption: ${e.message}")
        }
    }
}
