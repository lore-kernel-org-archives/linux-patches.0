Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205412;
	b=ly+6XRUFjXhc2hkocHbrnpIvQeShnLFkV8vxKV3wnbmtr7n7w9Zclsu6W11PXB3LvvV5
	 C31qZckExcGQcYdbkwGCawEJdorMM48vpIyfNXtRMkWes1GRiRPv6VBBctt8AnpTDxY64
	 w0WaUJe7sWxdU/9TcbotrcJT9LhNYCn9Sj3Z4M2aP3XuZU+xs9vIoipsdgKRiAUU0O0SJ
	 qmQ8Vkw4Y+tGL0H7yQ7n/CA0Klg6+QqNuKPKzHI6XRXzeZkXrqqCuvy6k0GkebkcX1XGD
	 tpne8rnDoSEoNfMJ5GyBFr1u4HAj1hcQ2i4h3ooMLHoTuGu/1yTGzz1UPlvNf1gZWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=huEssHtkFTTBYIhOPLmOb/3+lORTnB9fmBDuszd0SUA=;
	b=hIKG3gQ9Hx0Kvo5I8pO0jt+fwQ7hJWyfdIa4wtvvYEF65ygAyktrcgAXmHe9eEpa7txk
	 xP7svPDsPxm4UN6P0eqA5GX65tcwPblIf9rTwnpkhu2UbQjHpD8x1NHHKK+jXMqug/pS8
	 J8oFBob9Y2fVED+kCsxrVyEhHP7p5fQO0L7AxeWuxD8Slh9Pk1cVJcAkSlgK2z6RXfZNt
	 WcSHnu7Akm1W5gGZ3DSQkQpM7Je++eI/Vgec08tQPJP6TKiLPeQmaPDevPcWZCDEwILTg
	 hCgcja1r4iy75cAtO9x6VcpLJc0mVdj21V1V8xv3Q8eSHTYovJGBbVsiZE0QYrdy0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8i3ffnf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F65606A327;
	Wed,  2 Dec 2026 09:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8i3ffnf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A81731F00899;
	Wed,  2 Dec 2026 09:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205412;
	bh=huEssHtkFTTBYIhOPLmOb/3+lORTnB9fmBDuszd0SUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N8i3ffnfZBcsu+nBuYP/6/pxmlzoPeshePFtZBG/vZZ/Iw74JMFw/bCaZU2tFICQu
	 zk9WL16LwqV01qyteVhcNcpISusY9ByKIiWcWckmqDQrXvqoQPn7JH4ugmYqIRllMF
	 /BBEJUvp+Bcx3NF0dULXU7pA1sGiLGZZzYiuktO9fupQYbZFdIWIKKD8opeMQBtOts
	 9HrQ5O31LZH1cqGsQXM1UskN6GZr3tKeKWgXJDpLc28PlvCE7gahLU6l18L3nvwbXs
	 6puZ4izZdmWfsIfRjY1DxvtOVTZo9wQ4gFmE2Tpyrkum678HU+Ml48LgMTOnqqzuwi
	 g/mGx0LxI+K3g==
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
Subject: [PATCH v11 08/23] mm: Document zeroing by set_memory_decrypted() and update the fallback
Date: Wed,  2 Dec 2026 15:24:31 +0530
Message-ID: <20261202095446.2029567-9-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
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

The architecture implementations now clear memory during successful
private-to-shared transitions. Make the no-encryption generic fallback
clear the supplied range too.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 include/linux/set_memory.h | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..43ab0d62b87e 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -5,6 +5,10 @@
 #ifndef _LINUX_SET_MEMORY_H_
 #define _LINUX_SET_MEMORY_H_
 
+#include <linux/string.h>
+
+#include <asm/page.h>
+
 /**
  * DOC: Kernel page table permissions
  *
@@ -21,7 +25,8 @@
  *
  * When an architecture does not implement these APIs they succeed without
  * doing anything, so a return value of 0 does not mean that the permissions
- * were actually changed.
+ * were actually changed. set_memory_decrypted() also clears the range,
+ * including when no encryption change is needed.
  *
  * Callers that depend on the permissions being applied must ensure that the
  * architecture supports the required operation for the target addresses. The
@@ -186,6 +191,7 @@ static inline int set_memory_encrypted(unsigned long addr, int numpages)
 
 static inline int set_memory_decrypted(unsigned long addr, int numpages)
 {
+	memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
 	return 0;
 }
 #endif /* CONFIG_ARCH_HAS_MEM_ENCRYPT */
-- 
2.43.0

