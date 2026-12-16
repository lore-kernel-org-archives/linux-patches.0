Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435056;
	b=oeRPanj93fBwwSJnm0y9Yaau0GMcZWA6oDdtSAPIYe7q5R7L1xPsk+PdLjzge1xcJbm0
	 oUXDJesMk/3Z/IqEvYivBKwFqCy5kwZKr1DH4mer+GQcYR3GJrYuQZSoeoZsCwqUmx3VW
	 3keNiTOsYKHf6mzjYPn4mPNinNVrtVa16/Z73KiCaXbtXcn4Cx1N/wpPBLPCmHt6ufrN/
	 OkfGjpANjhPK5eipcedDsBMqF0HWy/3t7Yp6y/8BapCfeTus5dKzJq5GGcOSDhzMW15UL
	 DQnKlht1khs9pb17liHtHsxgrpNd/axfw2oMWOnzTDbHJKziIwB3NaSmATJJoHSXDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p7NVckHvzhaRFN2zYF89F8+sowwQNHsUy3wSUNKnTwU=;
	b=Id7blr/5KUrXns/RGVi1FXdY5vp3ZnZq5gfjczhEi2sPOP7rBM4gKnH3aglBHrUtlzRE
	 /8Xm61GpqLqRNRPkP/FYvTelYLwLDIdhnPs/duQKbP6c4lnpFujV1VEUR0RmLFPr2LIE/
	 aX4FUogVF4Ru8glI/e9vUJuxUsZ8FERs4gyF/VIB8cshnGkLT5rz+JclCN6bCUnUKpzOT
	 qSY4ZJ+0At5F1zfSMdVH3A5g53BRiT4OM2tL3W7qnuX146KiQ2kLpskcWc8zDwJHyM0d2
	 MY8ggK4LJydjsg2cj1ebWI/aTMZlZG0Wl3Uay3zCiyVbgrjtG/tEuOiEsWx/7hi485w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D5XbmZNV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F11606A320;
	Wed, 16 Dec 2026 15:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D5XbmZNV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211A51F00936;
	Wed, 16 Dec 2026 15:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435056;
	bh=p7NVckHvzhaRFN2zYF89F8+sowwQNHsUy3wSUNKnTwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D5XbmZNV+PPlT+6VNOLC6h2TaLtsSFTG3vnUVlkcLEr59jD5og1PQQyfS/aTLmNbu
	 WKKYrp+ffWJb65ZY7MEw/GXR49APxXMUDCGQJSo/A4+jvmIhBFc8OfRSx3eL6TZrLL
	 BY3XaUIVN2ADx+aLgw0MyFIRz1lhmtrn51hMgrk0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 7.3 0563/1124] arm64: Fix transient negative image size observed by the linker
Date: Wed, 16 Dec 2026 15:45:04 +0100
Message-ID: <20261216145356.645697083@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ard Biesheuvel <ardb@kernel.org>

commit caf9636865a8d7ca367d119d68459fc20d627077 upstream.

LLD occasionally errors out with a mysterious 'assignment to symbol foo
does not converge', usually with a 16k page size kernel config.

This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
macro using a preliminary value for _end that is below KIMAGE_VADDR,
resulting in the difference to become negative. Subsequent passes
usually recover from this, but not always, hence the config-dependent
error.

So ensure that SPAN_NR_ENTRIES() returns 1 for spans where the end
address is smaller than or equal to the start address. This never
occurs on the linker passes that matter, but prevents the iterative
algorithm that LLD implements from diverging.

This reverts commit dc0a08394804 ("arm64: Work around convergence
issue with LLD linker"), which is superseded by this change.

Fixes: dc0a08394804 ("arm64: Work around convergence issue with LLD linker")
Cc: <stable@vger.kernel.org>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Tested-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/include/asm/kernel-pgtable.h |   13 +++++++++++--
 arch/arm64/kernel/image-vars.h          |   11 -----------
 2 files changed, 11 insertions(+), 13 deletions(-)

--- a/arch/arm64/include/asm/kernel-pgtable.h
+++ b/arch/arm64/include/asm/kernel-pgtable.h
@@ -42,8 +42,17 @@
  */
 #define EXTRA_PAGE	__is_defined(CONFIG_RELOCATABLE)
 
+/*
+ * LLD may evaluate SPAN_NR_ENTRIES() before _end has assumed its final value,
+ * and if the chosen preliminary value happens to be below KIMAGE_VADDR, the
+ * linker may go off into the weeds due to the negative result, ultimately
+ * leading to a 'assignment to symbol foo does not converge' error.
+ *
+ * Work around this by ensuring that SPAN_NR_ENTRIES() returns '1' in such
+ * transient cases. The final pass will observe the correct result.
+ */
 #define SPAN_NR_ENTRIES(vstart, vend, shift) \
-	((((vend) - 1) >> (shift)) - ((vstart) >> (shift)) + 1)
+	((vend) <= (vstart) ? 1 : (((vend) - 1) >> (shift)) - ((vstart) >> (shift)) + 1)
 
 #define EARLY_ENTRIES(lvl, vstart, vend) \
 	SPAN_NR_ENTRIES(vstart, vend, SWAPPER_BLOCK_SHIFT + lvl * PTDESC_TABLE_SHIFT)
@@ -58,7 +67,7 @@
 #define INIT_DIR_SIZE (PAGE_SIZE * (EARLY_PAGES(SWAPPER_PGTABLE_LEVELS, KIMAGE_VADDR, _end, EXTRA_PAGE) \
 				    + EARLY_SEGMENT_EXTRA_PAGES))
 
-#define INIT_IDMAP_DIR_PAGES	(EARLY_PAGES(INIT_IDMAP_PGTABLE_LEVELS, KIMAGE_VADDR, kimage_limit, 1))
+#define INIT_IDMAP_DIR_PAGES	(EARLY_PAGES(INIT_IDMAP_PGTABLE_LEVELS, KIMAGE_VADDR, _end, 1))
 #define INIT_IDMAP_DIR_SIZE	((INIT_IDMAP_DIR_PAGES + EARLY_IDMAP_EXTRA_PAGES) * PAGE_SIZE)
 
 #define INIT_IDMAP_FDT_PAGES	(EARLY_PAGES(INIT_IDMAP_PGTABLE_LEVELS, 0UL, UL(MAX_FDT_SIZE), 1) - 1)
--- a/arch/arm64/kernel/image-vars.h
+++ b/arch/arm64/kernel/image-vars.h
@@ -154,17 +154,6 @@ KVM_NVHE_ALIAS(kvm_protected_mode_initia
 _kernel_codesize = ABSOLUTE(__inittext_end - _text);
 #endif
 
-/*
- * LLD will occasionally error out with a '__init_end does not converge' error
- * if INIT_IDMAP_DIR_SIZE is defined in terms of _end, as this results in a
- * circular dependency. Counter this by dimensioning the initial IDMAP page
- * tables based on kimage_limit, which is defined such that its value should
- * not change as a result of the initdata segment being pushed over a 64k
- * segment boundary due to changes in INIT_IDMAP_DIR_SIZE, provided that its
- * value doesn't change by more than 2M between linker passes.
- */
-kimage_limit = ALIGN(ABSOLUTE(_end + SZ_64K), SZ_2M);
-
 #undef ASSERT
 
 #endif /* __ARM64_KERNEL_IMAGE_VARS_H */


