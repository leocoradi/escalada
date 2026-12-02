package app.escalada.escalada

import android.content.Intent
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.content.pm.Signature
import android.os.Build
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

// FlutterFragmentActivity: o plugin health exige para a tela de permissões do Health Connect.
class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Canal da atualização (lib/atualizacao/atualizador.dart).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "escalada/instalador")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "versaoInstalada" -> {
                        val info = packageManager.getPackageInfo(packageName, 0)
                        val codigo = if (Build.VERSION.SDK_INT >= 28) info.longVersionCode
                            else @Suppress("DEPRECATION") info.versionCode.toLong()
                        result.success(codigo)
                    }
                    "instalar" -> {
                        val caminho = call.argument<String>("caminho")
                        val arquivo = caminho?.let { File(it) }
                        // Só aceita o APK salvo na pasta de cache do próprio app.
                        if (arquivo == null || !arquivo.exists() ||
                            !arquivo.canonicalPath.startsWith(cacheDir.canonicalPath)) {
                            result.error("ARQUIVO", "APK não encontrado", null)
                            return@setMethodCallHandler
                        }
                        // O Android só instala por cima com a mesma chave e, se não for,
                        // mostra só "App não instalado". Confere antes para explicar.
                        val novo = packageManager.getPackageArchiveInfo(
                            arquivo.path, PackageManager.GET_SIGNING_CERTIFICATES)
                        val atual = packageManager.getPackageInfo(
                            packageName, PackageManager.GET_SIGNING_CERTIFICATES)
                        val chavesNovo = novo?.let { assinaturas(it) }
                        // Sem conseguir ler a assinatura do arquivo, deixa o Android decidir.
                        if (chavesNovo != null && chavesNovo.isNotEmpty() &&
                            chavesNovo.intersect(assinaturas(atual)).isEmpty()) {
                            result.error("ASSINATURA", "Chave diferente da instalada", null)
                            return@setMethodCallHandler
                        }
                        val uri = FileProvider.getUriForFile(this, "$packageName.atualizacao", arquivo)
                        // O Android mostra a confirmação; na primeira vez, pede para
                        // permitir "instalar apps desconhecidos" para o Escalada.
                        startActivity(Intent(Intent.ACTION_VIEW).apply {
                            setDataAndType(uri, "application/vnd.android.package-archive")
                            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK)
                        })
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    // Certificados de quem assinou; com rotação de chave, inclui o histórico.
    private fun assinaturas(info: PackageInfo): Set<Signature> {
        val s = info.signingInfo ?: return emptySet()
        return (if (s.hasMultipleSigners()) s.apkContentsSigners
            else s.signingCertificateHistory).orEmpty().toSet()
    }
}
