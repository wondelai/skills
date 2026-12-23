---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Review this Flask code and restructure it so that the business rules can be tested without Flask or PostgreSQL. Show the code for each part and the wiring.

presenter = OrderPresenter()  # has .body and .status, created once at startup
service = PlaceOrder(db, presenter)

@app.post('/orders')
def create():
    data = request.get_json()
    total = sum(i['unit_price'] * i['qty'] for i in data['items'])
    if total > 1000 and not data.get('manager_ok'):
        return {'error': 'needs approval'}, 400
    db.execute('INSERT INTO orders (customer_id, total, status) VALUES (%s, %s, %s)', (data['customer_id'], total, 'PENDING'))
    service.present(total)
    return presenter.body, presenter.status
