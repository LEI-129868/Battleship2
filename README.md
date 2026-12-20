# ⚓ Battleship 2.0

[![Java CI with Maven](https://github.com/LEI-129868/Battleship2/actions/workflows/maven.yml/badge.svg)](https://github.com/LEI-129868/Battleship2/actions/workflows/maven.yml)
![Java Version](https://img.shields.io/badge/Java-21-blue)
![License](https://img.shields.io/badge/license-MIT-green)

> A modern take on the classic naval warfare game, designed for the XVII century setting with updated software engineering patterns.

📽️ [Battleship2 Video test](https://youtu.be/JkrqcFanhJA)

---

## 📖 Table of Contents
- [Project Overview](#project-overview)
- [Key Features](#key-features)
- [Technical Stack](#technical-stack)
- [Installation & Setup](#installation-setup)
- [Documentation](#documentation)
- [Interação com o LLM](#interacao-com-llm)
- [Roadmap](#roadmap)
- [Contributing](#contributing)

---

<a id="project-overview"></a>
## 🎯 Project Overview
This project serves as a template and reference for students learning **Object-Oriented Programming (OOP)** and **Software Quality**. It simulates a battleship environment where players must strategically place ships and attempt to sink enemy vessels.

### 🎮 The Rules
The game is played on a grid (typically 10x10). The coordinate system is defined as:

$$(x, y) \in \{0, \dots, 9\} \times \{0, \dots, 9\}$$

Hits are calculated based on the intersection of the shot vector and the ship's bounding box.

---

<a id="key-features"></a>
## ✨ Key Features
| Feature | Description | Status |
| :--- | :--- | :---: |
| **Grid System** | Flexible $N \times N$ board generation. | ✅ |
| **Ship Varieties** | Galleons, Frigates, and Brigantines (XVII Century theme). | ✅ |
| **AI Opponent** | Heuristic-based targeting system. | 🚧 |
| **Network Play** | Socket-based multiplayer. | ❌ |

---

<a id="technical-stack"></a>
## 🛠 Technical Stack
* **Language:** Java 17
* **Build Tool:** Maven / Gradle
* **Testing:** JUnit 5
* **Logging:** Log4j2

---

<a id="installation-setup"></a>
## 🚀 Installation & Setup

### Prerequisites
* JDK 17 or higher
* Git

### Step-by-Step
1. **Clone the repository:**
   ```bash
   git clone https://github.com/britoeabreu/Battleship2.git
   ```
2. **Navigate to directory:**
   ```bash
   cd Battleship2
   ```
3. **Compile and Run:**
   ```bash
   javac Main.java && java Main
   ```

---

<a id="documentation"></a>
## 📚 Documentation

You can access the generated Javadoc here:

👉 [Battleship2 API Documentation](https://britoeabreu.github.io/Battleship2/)

### Core Logic
```java
public class Ship {
    private String name;
    private int size;
    private boolean isSunk;

    // TODO: Implement damage logic
    public void hit() {
        // Implementation here
    }
}
```

### Design Patterns Used:
- **Strategy Pattern:** For different AI difficulty levels.
- **Observer Pattern:** To update the UI when a ship is hit.

### Logic Flow
```mermaid
graph TD
    A[Start Game] --> B{Place Ships}
    B --> C[Player Turn]
    C --> D[Target Coordinate]
    D --> E{Hit or Miss?}
    E -- Hit --> F[Check if Sunk]
    E -- Miss --> G[AI Turn]
    F --> G
    G --> C
```

---

<a id="interacao-com-llm"></a>
## 🤖 Interação com o LLM

### Parte C — Treino do protocolo JSON

- LLM utilizado: ChatGPT | modelo GPT-6.1 Sol
- [Consultar a conversa de treino](https://chatgpt.com/share/6ad39d01-03f4-83eb-9d64-2b5de8f1fff1)

A conversa apresenta as instruções, os exemplos e a troca de
rajadas e resultados JSON produzidos pelo programa.

### Parte D — Estratégia de jogo

Prompt final para o jogo da Batalha Naval

[ESpromptAI.txt](https://github.com/user-attachments/files/33641554/ESpromptAI.txt)



---

<a id="roadmap"></a>
## 🗺 Roadmap
- [x] Basic grid implementation
- [x] Ship placement validation
- [ ] Add sound effects (SFX)
- [ ] Implement "Fog of War" mechanic
- [ ] **Multiplayer Integration** (High Priority)

---

## 🧪 Testing & Continuous Integration (CI)

We use high-coverage unit testing with **JUnit 5** to ensure game stability and avoid regression during refactoring.

### Automated CI with GitHub Actions
As part of our CI/CD pipeline, the repository includes an automated workflow [`.github/workflows/maven.yml`](.github/workflows/maven.yml) (**Java CI with Maven**) that triggers on:
- Every `push` to any branch in the repository.
- Every `pull_request` targeting the `main` branch.

The workflow sets up JDK 21 (Temurin distribution), restores cached Maven dependencies, compiles the source code, and automatically runs the complete test suite with:
```bash
mvn -B test --file pom.xml
```

### Running Tests Locally
Run tests locally using Maven:
```bash
mvn test
```

> [!TIP]
> Use the `-Dtest=ClassName` flag to run specific test suites during development (e.g., `mvn test -Dtest=TasksTest`).

---

<a id="docker-hub"></a>
## 🐳 Docker Hub — Ficha 6, parte D

A imagem do jogo é publicada automaticamente no Docker Hub pelo workflow [`docker-publish.yml`](.github/workflows/docker-publish.yml) (e também pela pipeline [`completeWorkflow.yaml`](.github/workflows/completeWorkflow.yaml)) a cada push para `main`, para `linux/amd64` e `linux/arm64`.

- **Imagem:** [`lei129868/battleship-game`](https://hub.docker.com/r/lei129868/battleship-game)
- **Executar:**
  ```bash
  docker pull lei129868/battleship-game:latest
  docker run -it --rm lei129868/battleship-game:latest
  ```
  O jogo é de consola, por isso a opção `-it` é obrigatória.

> **Nota sobre a conta do Docker Hub:** o guião indica que a conta deve ser criada pelo elemento que criou o repositório na Ficha 1 (Tomás Costa, 129836). Como o Tomás não conseguiu criar a conta, a conta `lei129868` foi criada por Francisco Silva (129868), dono do repositório Battleship2, que configurou também os secrets `DOCKERHUB_USERNAME` e `DOCKERHUB_TOKEN`.

### Evidências

| Evidência | Imagem |
|---|---|
| D.3 — Workflow "Docker - publicar imagem" concluído com sucesso | [ver](evidencias/D3_workflow_docker_publish.png) |
| D.3 — Tags `latest` e SHA no Docker Hub (amd64 + arm64) | [ver](evidencias/D3_dockerhub_tags.png) |

| Membro | D.4 — contentor executado no Docker Desktop |
|---|---|
| Francisco Silva (129868) | [screenshot](evidencias/D4_129868_contentor_a_correr.png) |
| Ricardo Paiva (129822) | [screenshot](evidencias/D4_129822_contentor_a_correr.png) |
| Tomás Costa (129836) | _por adicionar_ |
| Daniel Silva (129859) | _por adicionar_ |

---

<a id="contributing"></a>
## 🤝 Contributing
Contributions are what make the open-source community such an amazing place to learn, inspire, and create.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a **Pull Request**

---

## 📄 License
Distributed under the MIT License. See `LICENSE` for more information.

---
**Maintained by:** [@britoeabreu](https://github.com/britoeabreu)  
*Created for the Software Engineering students at ISCTE-IUL.*
