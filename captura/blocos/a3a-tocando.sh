cd ~/formacao-competencia-contexto-kit && git checkout -q aula3
python3 ferramentas/medir.py loja --tocando api/rotas.py
python3 ferramentas/medir.py loja --tocando app/frete.py | tail -3
