# FIAP - Faculdade de Informática e Administração Paulista

<p align="center">
<a href= "https://www.fiap.com.br/"><img src="assets/logo-fiap.png" alt="FIAP - Faculdade de Informática e Admnistração Paulista" border="0" width=40% height=40%></a>
</p>

<br>

# Sistema de Machine Learning para Sensores IoT Industriais - Fase 5

## 🎥 Vídeo Demonstrativo

**Assista à demonstração completa do projeto**: [https://youtu.be/AuJX6i_xXR4](https://youtu.be/AuJX6i_xXR4)

---

## Nome do grupo

**HermesReply Challenge - Grupo 5**

## 👨‍🎓 Integrantes: 
- Gabriella Serni Ponzetta – RM 566296
- João Francisco Maciel Albano – RM 565985
- Fernando Ricardo – RM 566501
- João Pedro Abreu dos Santos – RM 563261
- Gabriel Schuler Barros – RM 564934

## 👩‍🏫 Professores:
### Tutor(a) 
- Lucas Gomes Moreira
- Leonardo Ruiz Orabona
### Coordenador(a)
- André Godoi Chiovato

---

## 📜 Descrição

Este projeto implementa uma solução completa de **Machine Learning para sensores IoT industriais**, desenvolvido para a **Fase 5 do desafio Hermes Reply**. O sistema inclui modelagem relacional, geração de dados sintéticos, treinamento de modelo de regressão e análise preditiva para sensores de temperatura, vibração e pressão em ambientes industriais. A solução prevê falhas em equipamentos usando análise preditiva, contribuindo para a manutenção preventiva e redução de custos operacionais.

---

## 🧠 Tecnologias Utilizadas

- **Python** - Linguagem principal para análise de dados e ML
- **Jupyter Notebook** - Ambiente de desenvolvimento interativo
- **PostgreSQL** - Banco de dados relacional para armazenamento
- **Pandas** - Manipulação e análise de dados
- **NumPy** - Computação científica e arrays multidimensionais
- **Scikit-learn** - Biblioteca de Machine Learning
- **Matplotlib** - Visualização de dados e gráficos
- **Psycopg2** - Conector Python para PostgreSQL

---

## 🏗️ Arquitetura da Solução

### Diagrama Entidade-Relacionamento (DER)

![DER](docs/DER.png)

### Componentes do Sistema

**🏭 ASSET (Equipamentos/Linhas)**
- Representa equipamentos industriais e sua localização física
- Normalização do contexto operacional
- Exemplos: Prensa Hidráulica, Forno de Tratamento

**📡 SENSOR (Sensores IoT)**
- Metadados dos sensores: tipo, unidade, faixa de operação
- Vínculo direto com o equipamento (asset)
- Suporte a múltiplos tipos: temperatura, vibração, pressão

**📊 READING (Leituras)**
- Dados atômicos de telemetria com timestamp UTC
- Valores numéricos de alta precisão
- Índices otimizados para consultas temporais

---

## 📁 Estrutura de Pastas

- **sql/**: Scripts SQL para criação do schema do banco de dados
- **data/**: Dados do projeto (raw e processed)
- **notebooks/**: Jupyter notebooks com pipeline de ML
- **outputs/**: Resultados do modelo (métricas e visualizações)
- **docs/**: Documentação técnica e diagramas
- **requirements.txt**: Dependências Python do projeto
- **README.md**: Este documento

---

## 🚀 Como Executar o Projeto

### Pré-requisitos
- Python 3.11+
- PostgreSQL 15+
- Jupyter Notebook

### Passos para Execução

1. **Clonar o repositório**
   ```bash
   git clone https://github.com/joao-albano/fiap-challenge3.git
   cd HermesReply-Fase5-SensorML
   ```

2. **Instalar dependências**
   ```bash
   pip install -r requirements.txt
   ```

3. **Configurar banco de dados**
   ```bash
   psql -U postgres -d seu_database
   \i sql/01_schema.sql
   ```

4. **Executar pipeline ML**
   ```bash
   jupyter notebook notebooks/model.ipynb
   ```

5. **Verificar resultados**
   - Métricas: `outputs/metrics.json`
   - Gráficos: `outputs/plot.png`

---

## 📊 Dados e Metodologia

### Dados Sintéticos Gerados

- **Volume**: 1000 leituras por sensor (3000 total)
- **Sensores**: Temperatura, Vibração e Pressão
- **Período**: Janeiro 2025 (35 dias de dados)
- **Características**: Sazonalidade diária, tendência temporal e ruído gaussiano

### Sensores Monitorados

| Sensor | Tipo | Unidade | Asset | Faixa |
|--------|------|---------|-------|---------|
| S_TEMP | Temperatura | °C | Forno | 0-120 |
| S_VIB | Vibração RMS | mm/s | Prensa | 0-30 |
| S_PRESS | Pressão | bar | Prensa | 0-16 |

### Modelo de Machine Learning

- **Algoritmo**: Regressão Linear (scikit-learn)
- **Objetivo**: Predição de temperatura baseada em histórico
- **Features**: Valores anteriores (lag1, lag2), média móvel e hora do dia
- **Split**: 80% treino / 20% teste (temporal)

---

## 📈 Resultados Obtidos

### Métricas de Performance
- **MAE (Mean Absolute Error)**: 2.17e-14
- **R² (Coefficient of Determination)**: 1.0

### Visualização dos Resultados
![Predição vs Real](outputs/plot.png)

*Gráfico comparativo entre valores reais e preditos no conjunto de teste*

---

## 📆 Roadmap de Desenvolvimento

| Fase | Atividade | Status |
|------|-----------|--------|
| 1 | Modelagem do banco de dados | ✅ Concluído |
| 2 | Geração de dados sintéticos | ✅ Concluído |
| 3 | Desenvolvimento do modelo ML | ✅ Concluído |
| 4 | Análise e visualização | ✅ Concluído |
| 5 | Documentação e entrega | ✅ Concluído |

---

## 🎯 Funcionalidades Implementadas

- ✅ **Modelagem relacional**: DER completo + SQL DDL para PostgreSQL
- ✅ **Dados sintéticos**: 1000+ leituras por sensor com padrões realistas
- ✅ **Machine Learning**: Modelo de regressão para predição de temperatura
- ✅ **Visualização**: Gráficos comparativos e métricas de performance
- ✅ **Documentação**: README completo + roteiro de vídeo

---

## 🔮 Próximos Passos

- Implementação de modelos mais avançados (LSTM, XGBoost)
- Detecção de anomalias em tempo real
- Dashboard interativo para monitoramento
- Integração com sistemas IoT reais
- API REST para predições em produção

---

## 📋 Licença

<img style="height:22px!important;margin-left:3px;vertical-align:text-bottom;" src="https://mirrors.creativecommons.org/presskit/icons/cc.svg?ref=chooser-v1"><img style="height:22px!important;margin-left:3px;vertical-align:text-bottom;" src="https://mirrors.creativecommons.org/presskit/icons/by.svg?ref=chooser-v1"><p xmlns:cc="http://creativecommons.org/ns#" xmlns:dct="http://purl.org/dc/terms/"><a property="dct:title" rel="cc:attributionURL" href="https://github.com/agodoi/template">MODELO GIT FIAP</a> por <a rel="cc:attributionURL dct:creator" property="cc:attributionName" href="https://fiap.com.br">Fiap</a> está licenciado sobre <a href="http://creativecommons.org/licenses/by/4.0/?ref=chooser-v1" target="_blank" rel="license noopener noreferrer" style="display:inline-block;">Attribution 4.0 International</a>.</p>