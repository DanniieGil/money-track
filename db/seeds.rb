# Clear existing tips
Tip.destroy_all

Tip.create!([
  {
    title: "La Regla 50/30/20",
    content: "Divide tus ingresos: 50% para necesidades, 30% para deseos y 20% para ahorros o deudas.",
    category: "Presupuesto"
  },
  {
    title: "Fondo de Emergencia",
    content: "Intenta ahorrar de 3 a 6 meses de gastos esenciales para imprevistos.",
    category: "Ahorro"
  },
  {
    title: "Evita la Inflación de Estilo de Vida",
    content: "Si tus ingresos aumentan, intenta mantener tus gastos igual y ahorra la diferencia.",
    category: "Hábitos"
  },
  {
    title: "Paga tus Deudas con Intereses Altos",
    content: "Prioriza pagar las deudas con mayores tasas de interés para ahorrar dinero a largo plazo.",
    category: "Deudas"
  },
  {
    title: "Automatiza tus Ahorros",
    content: "Configura transferencias automáticas a tu cuenta de ahorros cada vez que recibas tu salario.",
    category: "Ahorro"
  }
])

puts "Tips seeded successfully!"
