Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444346;
	b=sKu+4iIrwUm5IpwdkPBt897FbRzckyLyhZ9Tl1imZgvqmw2JMr02vlqp5gaM1BABPGvU
	 sQjmxXvJwiIReSG7iZRhioCTIIshdFLeeG97EfqwpYCDed+p7U+elXVu7PalbP8j2sVLD
	 +hi8fWxAeDkqTAxLL2QfEFaXI82Q42i4gFr3MdsJbkNIbHus33EponM/a9QbIZi+HvP1k
	 R4f2255yDYYK+0hTMCcgrU902byKbsUmhW+bEfeG1m6MWUi8Vdy+4ivFvfoC1HElvKzpV
	 Gny+SXV6XqBpmCeTSjfsJdqIPsxNvznDdjty1VCHuXnNYgvvlJbtjZbc3mIfem2Dw8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HW6gkUf1wwLXAW4F2JkYBoGmuhSbi7rR9yzmtNbnVnI=;
	b=c8mRmP/PS5No78ofA5AxrkjvNIBZZ7kASX4Yv3YbGNr2LM7UuaM3pl2KF8QCtZjIoZIY
	 dJ6fB5EXkeFx6gY1iqk43EtT29e9X2gs/bwnQqVFYbUR17Upr7Put7qxh0zlr6nTljfDd
	 c8WNbY6ZnOsQfNXBywIB3rtGkT1cl1rOeIr5FcZ5d25vrxJL+BfyzqN88VIS8xkxHNrfB
	 8Wfcsn8AVX6z7EPIA96yjLqDOaZBNoWn39n6pKWQh4O4fTOBh7kfAdwbJMkBTSXHMRARR
	 Nmf6wklmCG0C7+EUSQRU72H2CcUz4UDSFKA4xLOgJ7xY3S0r+m7mVqfAGU2IgZwAMvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SxqD5rhV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8769606A691;
	Wed, 16 Dec 2026 18:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SxqD5rhV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAE031F00936;
	Wed, 16 Dec 2026 18:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444346;
	bh=HW6gkUf1wwLXAW4F2JkYBoGmuhSbi7rR9yzmtNbnVnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SxqD5rhV3mccNVjAdcgpi/oZbxUqCVhY27nAEqq1zKshHFFDyJaiUVHUQkJvaBuUA
	 yZ00Mkj4cIPF/F0Kl6ddP2M97f6GgLSoKt94G9Wf/jn8FQtQkRW5DSZ05Q9fakxbVg
	 YLTMvMdQx2B2aNNCuvb1t+NFPBrIaDYLBCMucBMw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 041/540] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
Date: Wed, 16 Dec 2026 15:44:58 +0100
Message-ID: <20261216145247.326378085@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ard Biesheuvel <ardb@kernel.org>

commit 14e3460321430a3f9ed2260f3c6198bdeaba5792 upstream.

The NEON intrinsics code in xor-neon.c and arm64/xor-eor3.c includes xor_impl.h
for the definition of __DO_XOR_BLOCKS(), which pulls in <linux/types.h> via
<linux/init.h> and <linux/minmax.h>. This only works because
asm/neon-intrinsics.h overrides the compiler's predefined macros that
<stdint.h> uses to define the C99 types, so that they match the kernel's
definitions in <linux/types.h>.

So instead, follow the approach taken by LoongArch, and instantiate the
dispatch routines using DO_XOR_BLOCKS() in the glue code, which already
includes the kernel headers, and does not use NEON intrinsics itself.  This
requires the NEON routines that handle a fixed number of sources to be exposed
to the glue code, which means that the arm64 glue code can use __xor_neon_2()
directly for the EOR3 flavor as well, and so the __xor_eor3_2() alias can be
dropped.

This makes the NEON intrinsics code independent of the kernel's own headers,
which will allow the macro overrides in asm/neon-intrinsics.h to be removed.

Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Tested-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
[nathan: Completely rework for older stable branches, as the
         lib/raid/xor consolidation does not exist yet. Perform the same
         separation for arch/arm64/lib/xor-neon.c by turning it into a
         composite module to allow the code that includes
         neon-intrinsics.h to avoid linux/types.h as the original
         upstream patch does]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/lib/Makefile        |  3 ++-
 arch/arm64/lib/xor-neon-init.c | 40 ++++++++++++++++++++++++++++++++++
 arch/arm64/lib/xor-neon.c      | 40 +++++-----------------------------
 arch/arm64/lib/xor-neon.h      | 37 +++++++++++++++++++++++++++++++
 4 files changed, 85 insertions(+), 35 deletions(-)
 create mode 100644 arch/arm64/lib/xor-neon-init.c
 create mode 100644 arch/arm64/lib/xor-neon.h

diff --git a/arch/arm64/lib/Makefile b/arch/arm64/lib/Makefile
index d1c2254e4fd1c..2663ce0afa56b 100644
--- a/arch/arm64/lib/Makefile
+++ b/arch/arm64/lib/Makefile
@@ -10,7 +10,8 @@ lib-y		:= clear_user.o delay.o copy_from_user.o		\
 		   strnlen.o strchr.o strrchr.o tishift.o
 
 ifeq ($(CONFIG_KERNEL_MODE_NEON), y)
-obj-$(CONFIG_XOR_BLOCKS)	+= xor-neon.o
+obj-$(CONFIG_XOR_BLOCKS)	+= xor-neon-arm64.o
+xor-neon-arm64-y := xor-neon-init.o xor-neon.o
 CFLAGS_REMOVE_xor-neon.o	+= -mgeneral-regs-only
 CFLAGS_xor-neon.o		+= -ffreestanding
 # Enable <arm_neon.h>
diff --git a/arch/arm64/lib/xor-neon-init.c b/arch/arm64/lib/xor-neon-init.c
new file mode 100644
index 0000000000000..5cb8a660056df
--- /dev/null
+++ b/arch/arm64/lib/xor-neon-init.c
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * arch/arm64/lib/xor-neon-init.c
+ *
+ * Authors: Jackie Liu <liuyun01@kylinos.cn>
+ * Copyright (C) 2018,Tianjin KYLIN Information Technology Co., Ltd.
+ */
+
+#include <linux/raid/xor.h>
+#include <linux/module.h>
+#include "xor-neon.h"
+
+struct xor_block_template xor_block_inner_neon __ro_after_init = {
+	.name	= "__inner_neon__",
+	.do_2	= xor_arm64_neon_2,
+	.do_3	= xor_arm64_neon_3,
+	.do_4	= xor_arm64_neon_4,
+	.do_5	= xor_arm64_neon_5,
+};
+EXPORT_SYMBOL(xor_block_inner_neon);
+
+static int __init xor_neon_init(void)
+{
+	if (IS_ENABLED(CONFIG_AS_HAS_SHA3) && cpu_have_named_feature(SHA3)) {
+		xor_block_inner_neon.do_3 = xor_arm64_eor3_3;
+		xor_block_inner_neon.do_4 = xor_arm64_eor3_4;
+		xor_block_inner_neon.do_5 = xor_arm64_eor3_5;
+	}
+	return 0;
+}
+module_init(xor_neon_init);
+
+static void __exit xor_neon_exit(void)
+{
+}
+module_exit(xor_neon_exit);
+
+MODULE_AUTHOR("Jackie Liu <liuyun01@kylinos.cn>");
+MODULE_DESCRIPTION("ARMv8 XOR Extensions");
+MODULE_LICENSE("GPL");
diff --git a/arch/arm64/lib/xor-neon.c b/arch/arm64/lib/xor-neon.c
index 96b171995d198..c75868e76b9f0 100644
--- a/arch/arm64/lib/xor-neon.c
+++ b/arch/arm64/lib/xor-neon.c
@@ -6,9 +6,8 @@
  * Copyright (C) 2018,Tianjin KYLIN Information Technology Co., Ltd.
  */
 
-#include <linux/raid/xor.h>
-#include <linux/module.h>
 #include <asm/neon-intrinsics.h>
+#include "xor-neon.h"
 
 void xor_arm64_neon_2(unsigned long bytes, unsigned long * __restrict p1,
 	const unsigned long * __restrict p2)
@@ -172,15 +171,7 @@ void xor_arm64_neon_5(unsigned long bytes, unsigned long * __restrict p1,
 	} while (--lines > 0);
 }
 
-struct xor_block_template xor_block_inner_neon __ro_after_init = {
-	.name	= "__inner_neon__",
-	.do_2	= xor_arm64_neon_2,
-	.do_3	= xor_arm64_neon_3,
-	.do_4	= xor_arm64_neon_4,
-	.do_5	= xor_arm64_neon_5,
-};
-EXPORT_SYMBOL(xor_block_inner_neon);
-
+#ifdef CONFIG_AS_HAS_SHA3
 static inline uint64x2_t eor3(uint64x2_t p, uint64x2_t q, uint64x2_t r)
 {
 	uint64x2_t res;
@@ -191,7 +182,7 @@ static inline uint64x2_t eor3(uint64x2_t p, uint64x2_t q, uint64x2_t r)
 	return res;
 }
 
-static void xor_arm64_eor3_3(unsigned long bytes,
+void xor_arm64_eor3_3(unsigned long bytes,
 	unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3)
@@ -226,7 +217,7 @@ static void xor_arm64_eor3_3(unsigned long bytes,
 	} while (--lines > 0);
 }
 
-static void xor_arm64_eor3_4(unsigned long bytes,
+void xor_arm64_eor3_4(unsigned long bytes,
 	unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3,
@@ -270,7 +261,7 @@ static void xor_arm64_eor3_4(unsigned long bytes,
 	} while (--lines > 0);
 }
 
-static void xor_arm64_eor3_5(unsigned long bytes,
+void xor_arm64_eor3_5(unsigned long bytes,
 	unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3,
@@ -316,23 +307,4 @@ static void xor_arm64_eor3_5(unsigned long bytes,
 		dp5 += 8;
 	} while (--lines > 0);
 }
-
-static int __init xor_neon_init(void)
-{
-	if (IS_ENABLED(CONFIG_AS_HAS_SHA3) && cpu_have_named_feature(SHA3)) {
-		xor_block_inner_neon.do_3 = xor_arm64_eor3_3;
-		xor_block_inner_neon.do_4 = xor_arm64_eor3_4;
-		xor_block_inner_neon.do_5 = xor_arm64_eor3_5;
-	}
-	return 0;
-}
-module_init(xor_neon_init);
-
-static void __exit xor_neon_exit(void)
-{
-}
-module_exit(xor_neon_exit);
-
-MODULE_AUTHOR("Jackie Liu <liuyun01@kylinos.cn>");
-MODULE_DESCRIPTION("ARMv8 XOR Extensions");
-MODULE_LICENSE("GPL");
+#endif
diff --git a/arch/arm64/lib/xor-neon.h b/arch/arm64/lib/xor-neon.h
new file mode 100644
index 0000000000000..f0a30af1ef335
--- /dev/null
+++ b/arch/arm64/lib/xor-neon.h
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * arch/arm64/lib/xor-neon.h
+ *
+ * Authors: Jackie Liu <liuyun01@kylinos.cn>
+ * Copyright (C) 2018,Tianjin KYLIN Information Technology Co., Ltd.
+ */
+
+void xor_arm64_neon_2(unsigned long bytes, unsigned long * __restrict p1,
+	const unsigned long * __restrict p2);
+void xor_arm64_neon_3(unsigned long bytes, unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3);
+void xor_arm64_neon_4(unsigned long bytes, unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3,
+	const unsigned long * __restrict p4);
+void xor_arm64_neon_5(unsigned long bytes, unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3,
+	const unsigned long * __restrict p4,
+	const unsigned long * __restrict p5);
+void xor_arm64_eor3_3(unsigned long bytes,
+	unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3);
+void xor_arm64_eor3_4(unsigned long bytes,
+	unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3,
+	const unsigned long * __restrict p4);
+void xor_arm64_eor3_5(unsigned long bytes,
+	unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3,
+	const unsigned long * __restrict p4,
+	const unsigned long * __restrict p5);
-- 
2.53.0



