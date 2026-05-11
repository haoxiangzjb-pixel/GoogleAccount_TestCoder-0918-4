sealed class State {
    object Loading : State()
    data class Success(val data: String) : State()
    data class Error(val message: String) : State()
}

fun main() {
    val states = listOf(
        State.Loading,
        State.Success("Dados carregados"),
        State.Error("Falha na conexão")
    )

    states.forEach { state ->
        when (state) {
            is State.Loading -> println("Carregando...")
            is State.Success -> println("Sucesso: ${state.data}")
            is State.Error -> println("Erro: ${state.message}")
        }
    }
}
