# hello-genai Calculator

A simple Python calculator module.

## multiply(a, b)

Returns the product of `a` and `b`.

Defined in [calculator.py](./calculator.py):

```python
def multiply(a, b):
    """Return the product of a and b."""
    return a * b
```

### Parameters

| Name | Type        | Description       |
|------|-------------|-------------------|
| `a`  | `int`/`float` | First operand   |
| `b`  | `int`/`float` | Second operand  |

### Returns

The product `a * b` (`int` or `float`, depending on the operands).

### Usage

```python
from calculator import multiply

multiply(3, 7)    # 21
multiply(-4, 5)   # -20
multiply(2.5, 4)  # 10.0
multiply(0, 100)  # 0
```

### Demo

Run the included demo script:

```sh
python main.py
```

Output:

```
Demonstrating multiply():
3 * 7 = 21
-4 * 5 = -20
2.5 * 4 = 10.0
0 * 100 = 0
```

## Other functions

`calculator.py` also provides `add(a, b)`, `subtract(a, b)`, and `divide(a, b)` (raises `ValueError` on division by zero).
