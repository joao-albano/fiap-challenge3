# Roteiro de Vídeo - HermesReply Fase 5

**Duração total**: 5 minutos  
**Formato**: YouTube (não listado)  
**Objetivo**: Demonstrar a solução completa de ML para sensores IoT industriais

---

## 🎬 0:00 - 0:30 | Introdução ao Problema

**[SLIDE: Título do projeto]**

> "Olá! Bem-vindos à apresentação da minha solução para a Fase 5 do desafio Hermes Reply. Hoje vou demonstrar um sistema completo de Machine Learning para sensores IoT industriais."

**[SLIDE: Objetivos da Fase 5]**

> "O desafio consiste em criar uma solução que integre modelagem de dados, geração de dados sintéticos e predição usando Machine Learning. Especificamente, vamos prever valores de temperatura de um forno industrial com base em dados históricos."

**Pontos-chave:**
- Contextualizar o desafio Hermes Reply
- Apresentar o problema de predição de temperatura
- Mencionar a abordagem end-to-end

---

## 🏗️ 0:30 - 1:30 | Modelagem de Dados e Arquitetura

**[TELA: Mostrar DER.png]**

> "Começamos com a modelagem relacional. Criei um DER simples mas eficaz com três entidades principais:"

**[APONTAR para cada entidade no diagrama]**

> "**ASSET** representa os equipamentos industriais - no nosso caso, uma Prensa Hidráulica e um Forno de Tratamento. **SENSOR** armazena os metadados dos sensores IoT, incluindo tipo, unidade e faixa de operação. E **READING** contém as leituras temporais com timestamp em UTC."

**[TELA: Mostrar sql/01_schema.sql]**

> "O schema PostgreSQL implementa essa modelagem com chaves estrangeiras, índices otimizados para consultas temporais e suporte a UUID para escalabilidade."

**Decisões de design:**
- Normalização adequada para evitar redundância
- Timestamps em UTC para consistência global
- Índices compostos para performance em consultas temporais
- Flexibilidade para diferentes tipos de sensores

---

## 📊 1:30 - 3:30 | Dados Sintéticos e Machine Learning

**[TELA: Abrir notebooks/model.ipynb]**

> "Para simular um ambiente real, gerei 1000 amostras sintéticas por sensor, coletadas a cada 5 minutos. Os dados incluem padrões realistas:"

**[EXECUTAR célula de geração de dados]**

> "Sazonalidade diária, tendência temporal e ruído gaussiano para simular variabilidade natural dos sensores industriais."

**[MOSTRAR dados gerados]**

> "Temos três sensores: temperatura do forno, vibração e pressão da prensa. O objetivo é prever o próximo valor de temperatura."

**[EXECUTAR preparação dos dados]**

> "Para o Machine Learning, criei features simples mas eficazes: valores anteriores (lag1, lag2), média móvel de 3 períodos e hora do dia para capturar sazonalidade."

**[EXECUTAR treinamento do modelo]**

> "Escolhi Regressão Linear pela simplicidade e interpretabilidade. O split é temporal - 80% para treino, 20% para teste, preservando a ordem cronológica."

**[MOSTRAR métricas]**

> "As métricas mostram [comentar valores de MAE e R²]. O modelo consegue explicar uma boa proporção da variância nos dados."

**[MOSTRAR gráfico]**

> "Este gráfico compara valores reais versus preditos. Podemos ver que o modelo captura bem as tendências principais, com alguns desvios esperados devido ao ruído natural."

---

## 🔧 3:30 - 4:30 | Reprodução e Integrações Futuras

**[TELA: Mostrar estrutura de arquivos]**

> "A solução está completamente documentada e reproduzível. O README inclui instruções passo-a-passo para configurar o PostgreSQL, executar o notebook e verificar os resultados."

**[MOSTRAR requirements.txt]**

> "Todas as dependências estão especificadas. O projeto usa apenas bibliotecas padrão: pandas, scikit-learn, matplotlib."

**[TELA: Mostrar outputs/]**

> "Os outputs incluem métricas em JSON e visualizações em PNG, facilitando integração com sistemas de monitoramento."

**Integrações futuras:**
- Conectores IoT (OPC-UA, MQTT)
- Modelos mais avançados (LSTM, Prophet)
- Dashboard em tempo real
- API REST para predições
- Sistema de alertas

---

## 🎯 4:30 - 5:00 | Encerramento e Próximos Passos

**[SLIDE: Resumo dos resultados]**

> "Em resumo, entregamos uma solução completa: modelagem relacional sólida, dados sintéticos realistas, modelo de ML funcional e documentação completa."

**[SLIDE: Próximos passos]**

> "Os próximos passos incluem implementar modelos mais sofisticados, adicionar detecção de anomalias e criar uma API para uso em produção."

**[SLIDE: Contato]**

> "O código está disponível no GitHub. Obrigado pela atenção e estou disponível para dúvidas!"

**Call-to-action:**
- Link para o repositório GitHub
- Convite para conexão no LinkedIn
- Agradecimento ao desafio Hermes Reply

---

## 📝 Notas de Produção

### Preparação
- [ ] Testar execução completa do notebook antes da gravação
- [ ] Verificar que todos os outputs são gerados corretamente
- [ ] Preparar slides de apoio (título, objetivos, resumo, contato)
- [ ] Configurar ambiente de gravação (resolução, áudio)

### Durante a Gravação
- [ ] Manter ritmo constante (não muito rápido)
- [ ] Pausar entre seções para facilitar edição
- [ ] Mostrar código executando em tempo real
- [ ] Destacar pontos-chave com cursor/anotações

### Pós-Produção
- [ ] Adicionar legendas em português
- [ ] Incluir links na descrição do vídeo
- [ ] Configurar como "não listado"
- [ ] Testar reprodução em diferentes dispositivos

### Recursos Visuais
- **Slides**: Título, objetivos, arquitetura, resultados, próximos passos
- **Código**: Notebook Jupyter executando ao vivo
- **Diagramas**: DER.png, gráficos de resultados
- **Arquivos**: Estrutura do projeto, outputs gerados

---

*Roteiro desenvolvido para demonstração técnica profissional*