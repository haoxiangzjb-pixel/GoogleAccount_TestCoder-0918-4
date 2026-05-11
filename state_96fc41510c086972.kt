sealed class State<out T> {
    object Loading : State<Nothing>()
    data class Success<T>(val data: T) : State<T>()
    data class Error(val message: String, val cause: Throwable? = null) : State<Nothing>()
}

fun main() {
    val state: State<String> = State.Success("Dados carregados!")

    when (state) {
        is State.Loading -> println("Carregando...")
        is State.Success -> println("Sucesso: ${state.data}")
        is State.Error -> println("Erro: ${state.message}")
    }
}
