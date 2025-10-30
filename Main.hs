import System.Random
import System.IO
import Control.Monad
import Data.Time
import Data.Time.Format

-- Função para gerar um nome de arquivo aleatório baseado em timestamp e número aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Obtém o timestamp atual
    currentTime <- getCurrentTime
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    
    -- Gera um número aleatório
    randomNum <- randomRIO (1000, 9999) :: IO Int
    
    -- Combina timestamp e número aleatório para formar o nome do arquivo
    return $ "entrada_" ++ timeStr ++ "_" ++ show randomNum ++ ".txt"

main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Ctrl+D para finalizar):"
    
    -- Lê todas as linhas de entrada do usuário
    userContent <- getContents
    
    -- Gera um nome de arquivo aleatório
    fileName <- generateRandomFileName
    
    -- Escreve o conteúdo no arquivo
    writeFile fileName userContent
    
    putStrLn $ "Conteúdo salvo no arquivo: " ++ fileName