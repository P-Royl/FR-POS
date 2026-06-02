const { PrismaClient } = require("@prisma/client");
const bcrypt = require("bcryptjs");

const prisma = new PrismaClient();

async function main() {
  const hashedPassword =
    await bcrypt.hash("123456", 10);

  const exist =
    await prisma.user.findUnique({
      where: {
        email:
          "superadmin@gmail.com",
      },
    });

  if (exist) {
    console.log(
      "SUPER_ADMIN already exists"
    );
    return;
  }

  const user =
    await prisma.user.create({
      data: {
        name: "Super Admin",
        email:
          "superadmin@gmail.com",
        password: hashedPassword,
        role: "SUPER_ADMIN",
        isVerified: true,
      },
    });

  console.log(
    "SUPER_ADMIN created:"
  );

  console.log(user);
}

main()
  .catch((e) => {
    console.error(e);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });