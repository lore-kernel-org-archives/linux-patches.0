Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399757;
	b=1qlj0wUnGOQ+DViC2/WNCzFHd9zH6b6Je9/j24T71UkAsit+J1UdsUzREEzqV1C7z2rn
	 xQsgDln14+sOaeFsF0XQxKPhAOxTeYE9R5KI3oUKssqOcFSEF0wPKt+kq4rovXhzxC/Oo
	 emGya+5hQfBuVwTq8JMlnRqngAJ+QRkipGyvxrFsh0QNeziVwxqPfNlzFjYfcQfM8SIAZ
	 SDsju5arCewog+VIYIV+Mh7+23MJBSAs+9bIqWGddaFmtA8V12iGe3fPxxXdua4eKtauz
	 cx9xt+Gg4TF52Ye2nl4QhwaU8Tl1wQQBewAMgZ9gIxgjuuQiqqDIaPOAV+BDZQfsaBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+ydKeO5dix/NkvbeZhzTxlFyVk1+fcLs6+s7LyVWrv8=;
	b=jD176eCVO73tXN4G9CsDlFMZfL9YOjOTmJR5nj4dHbgVBNjIU9nhKGP54adFfeAj7qj9
	 zlVuiJRAjPEz5395r13GL3OKC2mj2ARbqjwmS68qWpZN5KcjW/cGVEJyxtDz0/Xaon+pB
	 30Scyra/uqMAWqxWGNjPRcK1+Y64ufTW2t+AbHmlTRqa1+/ST0rRwcYtLSyVQRwkBvCiW
	 iorH30+X7ATmZFROyf0RuWJsFMzsM1XQePu8pf4llRtl9TKr63K6KPtOavx6bfWhNFGkX
	 8sR71tUMz7oWSK9UNKI+GK7eE2bxxZRbki1X9mFoCRGBqcVJnWAXFxBBdiyhF/1lY3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc9UmcON;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7399C606A31D;
	Wed, 16 Dec 2026 05:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc9UmcON
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ADB31F01565;
	Wed, 16 Dec 2026 05:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399757;
	bh=+ydKeO5dix/NkvbeZhzTxlFyVk1+fcLs6+s7LyVWrv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mc9UmcON/dd7jsfrdS6tWS4LP5UivYlxQBuXUxmcByX/FwaDOpXq2MmZO77tBLA6L
	 Bfkhx6eh/OSwWthxjOBPh8nE8DJKMFiP3VvCWZpWt4nAyhvGGwif/1+hJhHoa2sp3B
	 png24Bb1cR4qehpvt+IsaQRAnjCdQKgJsodG8EJjZI1oNyQC+MQxFRVVhYYPnfSj61
	 AdWhBbZELZjgea9MkQcDWFp7nAqJUxt8Mym1IAJ2kchwYYU/UmUdkhJ/IRyvU8KPw+
	 EN8QQAG4nL6a8WuiXW/+nJpcdjVuE2iKSYf75Bx5eAQDK75SYdE2eA0eTu1EiERlIB
	 n5r83cxKXkOXw==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v12 17/37] ptp: kvm: Allocate clock pairing buffer with alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:47 +0530
Message-ID: <20261216053807.127524-18-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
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

Use alloc_cc_shared() and free_cc_shared() to handle allocation, zeroing
and the shared/private transitions.

Keep the CC_ATTR_GUEST_MEM_ENCRYPT checks, so ordinary KVM guests
continue to use the static clock pairing buffer. A sharing failure now
returns -ENOMEM through the allocator rather than propagating the
transition error.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/ptp/ptp_kvm_x86.c | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/drivers/ptp/ptp_kvm_x86.c b/drivers/ptp/ptp_kvm_x86.c
index 811758bd8b0d..27ac0617b55b 100644
--- a/drivers/ptp/ptp_kvm_x86.c
+++ b/drivers/ptp/ptp_kvm_x86.c
@@ -5,8 +5,11 @@
  * Copyright (C) 2017 Red Hat Inc.
  */
 
+#include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/pgtable.h>
 #include <asm/pvclock.h>
 #include <asm/kvmclock.h>
 #include <linux/module.h>
@@ -14,7 +17,6 @@
 #include <uapi/linux/kvm_para.h>
 #include <linux/ptp_clock_kernel.h>
 #include <linux/ptp_kvm.h>
-#include <linux/set_memory.h>
 
 static phys_addr_t clock_pair_gpa;
 static struct kvm_clock_pairing clock_pair_glbl;
@@ -22,24 +24,15 @@ static struct kvm_clock_pairing *clock_pair;
 
 int kvm_arch_ptp_init(void)
 {
-	struct page *p;
 	long ret;
 
 	if (!kvm_para_available())
 		return -EOPNOTSUPP;
 
 	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		p = alloc_page(GFP_KERNEL | __GFP_ZERO);
-		if (!p)
+		clock_pair = alloc_cc_shared(GFP_KERNEL, sizeof(*clock_pair));
+		if (!clock_pair)
 			return -ENOMEM;
-
-		clock_pair = page_address(p);
-		ret = set_memory_decrypted((unsigned long)clock_pair, 1);
-		if (ret) {
-			/* The page may be left shared, so leak it. */
-			clock_pair = NULL;
-			goto nofree;
-		}
 	} else {
 		clock_pair = &clock_pair_glbl;
 	}
@@ -61,16 +54,14 @@ int kvm_arch_ptp_init(void)
 
 err:
 	kvm_arch_ptp_exit();
-nofree:
 	return ret;
 }
 
 void kvm_arch_ptp_exit(void)
 {
 	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		/* Leak the page if it cannot be made private again. */
-		if (!WARN_ON(set_memory_encrypted((unsigned long)clock_pair, 1)))
-			free_page((unsigned long)clock_pair);
+		free_cc_shared(clock_pair);
+
 		clock_pair = NULL;
 	}
 }
-- 
2.43.0

