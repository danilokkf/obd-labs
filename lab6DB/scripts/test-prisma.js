const { PrismaClient } = require("@prisma/client");

const prisma = new PrismaClient();

async function main() {
  const productId = BigInt(1);

  const existingReview = await prisma.reviews.findFirst({
    where: { product_id: productId },
  });

  const review =
    existingReview ??
    (await prisma.reviews.create({
      data: {
        product_id: productId,
        rating: 5,
        comment: "Хороший товар для тестування Prisma",
      },
    }));

  const products = await prisma.products.findMany({
    where: { product_id: productId },
    include: { reviews: true },
  });

  console.log("Результат перевірки Prisma Client:");
  console.log({
    review_id: review.review_id.toString(),
    product_id: review.product_id.toString(),
    rating: review.rating,
    comment: review.comment,
  });

  for (const product of products) {
    console.log({
      product_id: product.product_id.toString(),
      name: product.name,
      sku: product.sku,
      reviews: product.reviews.map((item) => ({
        review_id: item.review_id.toString(),
        rating: item.rating,
        comment: item.comment,
      })),
    });
  }
}

main()
  .catch((error) => {
    console.error("Помилка Prisma Client:", error);
    process.exitCode = 1;
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
