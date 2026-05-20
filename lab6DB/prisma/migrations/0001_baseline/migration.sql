-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateTable
CREATE TABLE "public"."addresses" (
    "address_id" BIGSERIAL NOT NULL,
    "customer_id" BIGINT NOT NULL,
    "country" VARCHAR(60) NOT NULL DEFAULT 'Україна',
    "city" VARCHAR(60) NOT NULL,
    "street" VARCHAR(100) NOT NULL,
    "building" VARCHAR(10) NOT NULL,
    "apartment" VARCHAR(10),
    "postal_code" VARCHAR(10) NOT NULL,

    CONSTRAINT "addresses_pkey" PRIMARY KEY ("address_id")
);

-- CreateTable
CREATE TABLE "public"."categories" (
    "category_id" BIGSERIAL NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,

    CONSTRAINT "categories_pkey" PRIMARY KEY ("category_id")
);

-- CreateTable
CREATE TABLE "public"."customers" (
    "customer_id" BIGSERIAL NOT NULL,
    "first_name" VARCHAR(50) NOT NULL,
    "last_name" VARCHAR(50) NOT NULL,
    "email" VARCHAR(100) NOT NULL,
    "phone" VARCHAR(20) NOT NULL,
    "registered_at" TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "customers_pkey" PRIMARY KEY ("customer_id")
);

-- CreateTable
CREATE TABLE "public"."deliveries" (
    "delivery_id" BIGSERIAL NOT NULL,
    "order_id" BIGINT NOT NULL,
    "address_id" BIGINT NOT NULL,
    "delivery_method_id" BIGINT NOT NULL,
    "delivery_status_id" BIGINT NOT NULL,
    "shipped_at" DATE,
    "delivered_at" DATE,

    CONSTRAINT "deliveries_pkey" PRIMARY KEY ("delivery_id")
);

-- CreateTable
CREATE TABLE "public"."delivery_methods" (
    "delivery_method_id" BIGSERIAL NOT NULL,
    "code" VARCHAR(30) NOT NULL,
    "name" VARCHAR(50) NOT NULL,

    CONSTRAINT "delivery_methods_pkey" PRIMARY KEY ("delivery_method_id")
);

-- CreateTable
CREATE TABLE "public"."delivery_statuses" (
    "delivery_status_id" BIGSERIAL NOT NULL,
    "code" VARCHAR(30) NOT NULL,
    "name" VARCHAR(50) NOT NULL,

    CONSTRAINT "delivery_statuses_pkey" PRIMARY KEY ("delivery_status_id")
);

-- CreateTable
CREATE TABLE "public"."order_items" (
    "order_item_id" BIGSERIAL NOT NULL,
    "order_id" BIGINT NOT NULL,
    "product_id" BIGINT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "unit_price" DECIMAL(10,2) NOT NULL,

    CONSTRAINT "order_items_pkey" PRIMARY KEY ("order_item_id")
);

-- CreateTable
CREATE TABLE "public"."order_statuses" (
    "order_status_id" BIGSERIAL NOT NULL,
    "code" VARCHAR(30) NOT NULL,
    "name" VARCHAR(50) NOT NULL,

    CONSTRAINT "order_statuses_pkey" PRIMARY KEY ("order_status_id")
);

-- CreateTable
CREATE TABLE "public"."orders" (
    "order_id" BIGSERIAL NOT NULL,
    "customer_id" BIGINT NOT NULL,
    "order_status_id" BIGINT NOT NULL,
    "order_date" DATE NOT NULL DEFAULT CURRENT_DATE,
    "total_amount" DECIMAL(10,2) NOT NULL DEFAULT 0.00,

    CONSTRAINT "orders_pkey" PRIMARY KEY ("order_id")
);

-- CreateTable
CREATE TABLE "public"."payment_methods" (
    "payment_method_id" BIGSERIAL NOT NULL,
    "code" VARCHAR(30) NOT NULL,
    "name" VARCHAR(50) NOT NULL,

    CONSTRAINT "payment_methods_pkey" PRIMARY KEY ("payment_method_id")
);

-- CreateTable
CREATE TABLE "public"."payment_statuses" (
    "payment_status_id" BIGSERIAL NOT NULL,
    "code" VARCHAR(30) NOT NULL,
    "name" VARCHAR(50) NOT NULL,

    CONSTRAINT "payment_statuses_pkey" PRIMARY KEY ("payment_status_id")
);

-- CreateTable
CREATE TABLE "public"."payments" (
    "payment_id" BIGSERIAL NOT NULL,
    "order_id" BIGINT NOT NULL,
    "payment_method_id" BIGINT NOT NULL,
    "payment_status_id" BIGINT NOT NULL,
    "payment_date" DATE NOT NULL DEFAULT CURRENT_DATE,
    "amount" DECIMAL(10,2) NOT NULL,

    CONSTRAINT "payments_pkey" PRIMARY KEY ("payment_id")
);

-- CreateTable
CREATE TABLE "public"."products" (
    "product_id" BIGSERIAL NOT NULL,
    "category_id" BIGINT NOT NULL,
    "name" VARCHAR(150) NOT NULL,
    "description" TEXT NOT NULL,
    "price" DECIMAL(10,2) NOT NULL,
    "stock_quantity" INTEGER NOT NULL DEFAULT 0,
    "is_active" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "products_pkey" PRIMARY KEY ("product_id")
);

-- CreateIndex
CREATE UNIQUE INDEX "categories_name_key" ON "public"."categories"("name" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "customers_email_key" ON "public"."customers"("email" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "customers_phone_key" ON "public"."customers"("phone" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "deliveries_order_id_key" ON "public"."deliveries"("order_id" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "delivery_methods_code_key" ON "public"."delivery_methods"("code" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "delivery_methods_name_key" ON "public"."delivery_methods"("name" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "delivery_statuses_code_key" ON "public"."delivery_statuses"("code" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "delivery_statuses_name_key" ON "public"."delivery_statuses"("name" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "uq_order_items_order_product" ON "public"."order_items"("order_id" ASC, "product_id" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "order_statuses_code_key" ON "public"."order_statuses"("code" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "order_statuses_name_key" ON "public"."order_statuses"("name" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "payment_methods_code_key" ON "public"."payment_methods"("code" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "payment_methods_name_key" ON "public"."payment_methods"("name" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "payment_statuses_code_key" ON "public"."payment_statuses"("code" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "payment_statuses_name_key" ON "public"."payment_statuses"("name" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "payments_order_id_key" ON "public"."payments"("order_id" ASC);

-- CreateIndex
CREATE UNIQUE INDEX "products_name_key" ON "public"."products"("name" ASC);

-- AddForeignKey
ALTER TABLE "public"."addresses" ADD CONSTRAINT "fk_addresses_customer" FOREIGN KEY ("customer_id") REFERENCES "public"."customers"("customer_id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."deliveries" ADD CONSTRAINT "fk_deliveries_address" FOREIGN KEY ("address_id") REFERENCES "public"."addresses"("address_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."deliveries" ADD CONSTRAINT "fk_deliveries_method" FOREIGN KEY ("delivery_method_id") REFERENCES "public"."delivery_methods"("delivery_method_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."deliveries" ADD CONSTRAINT "fk_deliveries_order" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("order_id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."deliveries" ADD CONSTRAINT "fk_deliveries_status" FOREIGN KEY ("delivery_status_id") REFERENCES "public"."delivery_statuses"("delivery_status_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."order_items" ADD CONSTRAINT "fk_order_items_order" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("order_id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."order_items" ADD CONSTRAINT "fk_order_items_product" FOREIGN KEY ("product_id") REFERENCES "public"."products"("product_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."orders" ADD CONSTRAINT "fk_orders_customer" FOREIGN KEY ("customer_id") REFERENCES "public"."customers"("customer_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."orders" ADD CONSTRAINT "fk_orders_status" FOREIGN KEY ("order_status_id") REFERENCES "public"."order_statuses"("order_status_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."payments" ADD CONSTRAINT "fk_payments_method" FOREIGN KEY ("payment_method_id") REFERENCES "public"."payment_methods"("payment_method_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."payments" ADD CONSTRAINT "fk_payments_order" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("order_id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."payments" ADD CONSTRAINT "fk_payments_status" FOREIGN KEY ("payment_status_id") REFERENCES "public"."payment_statuses"("payment_status_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."products" ADD CONSTRAINT "fk_products_category" FOREIGN KEY ("category_id") REFERENCES "public"."categories"("category_id") ON DELETE NO ACTION ON UPDATE NO ACTION;

