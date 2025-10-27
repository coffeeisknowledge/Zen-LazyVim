# 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

## Vim Motions

- `ci)` or `ci(` -> Change inside parenthesis
- `ci"` -> Change inside quotes


```markdown
# 🧠 VIM MOTIONS CHEAT SHEET

## 🧭 Navegación básica
| Motion | Descripción |
|:-------|:-------------|
| `h` / `l` | Mover el cursor izquierda / derecha |
| `w` | Siguiente palabra |
| `b` | Palabra anterior |
| `e` | Final de la palabra actual |
| `ge` | Final de la palabra anterior |
| `W`, `B`, `E` | Igual que los anteriores pero saltan entre palabras separadas por símbolos |

---

## 📜 Navegación por líneas y párrafos
| Motion | Descripción |
|:-------|:-------------|
| `0` | Inicio de línea |
| `^` | Primer carácter no vacío |
| `$` | Fin de línea |
| `+`, `-` | Siguiente / anterior línea |
| `{`, `}` | Párrafo anterior / siguiente |
| `gg` | Ir al inicio del archivo |
| `G` | Ir al final del archivo |
| `:n` | Ir a la línea `n` |

---

## 🧩 Navegación estructurada
| Motion | Descripción |
|:-------|:-------------|
| `%` | Saltar entre paréntesis, llaves, corchetes pareados |
| `[{` / `]}` | Inicio / fin de bloque de código |
| `[[` / `]]` | Saltar entre funciones o clases |
| `gd` | Ir a definición local |
| `gD` | Ir a definición global |
| `*` / `#` | Buscar palabra bajo el cursor adelante / atrás |

---

## 🔍 Búsqueda y salto rápido
| Motion | Descripción |
|:-------|:-------------|
| `/texto` | Buscar hacia adelante |
| `?texto` | Buscar hacia atrás |
| `n` / `N` | Repetir búsqueda hacia adelante / atrás |
| `f<char>` / `F<char>` | Saltar a siguiente / anterior ocurrencia de `<char>` |
| `t<char>` / `T<char>` | Saltar hasta antes / después de `<char>` |
| `;` / `,` | Repetir o invertir último salto (`f`, `t`, etc.) |

---

## ✂️ Operadores + Motions
| Combinación | Descripción |
|:-------------|:-------------|
| `dw` | Borra hasta la siguiente palabra |
| `d$` | Borra hasta el final de línea |
| `d0` | Borra hasta el inicio de línea |
| `di(` | Borra dentro de paréntesis |
| `da{` | Borra todo el bloque (incluyendo llaves) |
| `ci"` | Cambia texto dentro de comillas |
| `vi'` | Selecciona dentro de comillas simples |
| `yip` | Copia párrafo actual |
| `>ap` | Indenta párrafo actual |

---

## 🧱 Movimientos de pantalla
| Motion | Descripción |
|:-------|:-------------|
| `Ctrl-d` / `Ctrl-u` | Mover media pantalla abajo / arriba |
| `Ctrl-f` / `Ctrl-b` | Mover pantalla completa abajo / arriba |
| `zz` | Centra la línea actual |
| `zt` / `zb` | Mueve línea actual al tope / fondo |
| `H` / `M` / `L` | Ir al tope, medio o fondo de la pantalla |

---

## 🧠 Text Objects (muy útiles en desarrollo)
| Objeto | Descripción |
|:-------|:-------------|
| `iw` / `aw` | Palabra (inner / around) |
| `i"` / `a"` | Dentro / alrededor de comillas dobles |
| `ip` / `ap` | Dentro / alrededor de párrafo |
| `i)` / `a)` | Dentro / alrededor de paréntesis |
| `it` / `at` | Dentro / alrededor de etiqueta HTML |

Ejemplo:  
- `ciw` → cambia palabra actual  
- `da"` → borra string completa  
- `yip` → copia párrafo actual  

---

## ⚡ Otras joyas
| Comando | Descripción |
|:---------|:-------------|
| `gf` | Abre el archivo bajo el cursor (ej: import) |
| `Ctrl-o` / `Ctrl-i` | Navegar atrás / adelante en historial de saltos |
| `m{char}` / `` `{char}` `` | Marca y salta a una posición |
| `:%s/foo/bar/g` | Reemplazo global |

---

> 💡 **Tip maestro:**  
> Los motions brillan cuando los combinas con operadores:  
> `d` (delete), `c` (change), `y` (yank), `v` (visual).  
>  
> Ejemplos: `daw`, `ci"`, `yip`, `>ap`, `gUw`

---

### 🏁 Flujo mental de todo usuario eficiente de Vim:
```

OPERADOR + MOTION = ACCIÓN PRECISA

```
Ej: `daw`, `ci'`, `yip`, `>ap`, `gUw`, `vip`
```
