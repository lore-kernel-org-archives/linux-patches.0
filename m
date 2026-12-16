Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399657;
	b=PULsdpzha95WQDYJPVROb870cErcxSmHNeDoduk1YWqjnsJBcppl6fkxkpjlPTfvS94b
	 URx1R6MAN3dPua5fyoLZ+LnMCNvnZkBonHh+nJ6vb4Cv+Sp9gn0KePh8o41RdV9BH9xxZ
	 gsPT8D72HGFe7zRA3sKb4r30GR+W9QNIuKJrX3RoIllHuDf3N/hZQSJIxZhsYAvuiOKWa
	 inL8vB2Se9I1xeOIPtXDDkg97XcbfJwXuV2V028YOJ0Wv2SiT7foiCh0WtvcdCqR+AxWm
	 Y/QEKOiH1KtGDDnb2Lj99nfjtxNWGVa2Gh2yta5txspnNFIm0tt9MUvkufzJ4ZvUhHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=huEssHtkFTTBYIhOPLmOb/3+lORTnB9fmBDuszd0SUA=;
	b=2eNrtu5v7Ha6pQSE+n9PjHu6C8G3MEfr2GjlBHAQtXnAQF+2archPu6UNgvEzhC8IWAd
	 ZagsbOozPcx7PRjaBDDIgNLC4Icpxv1EnB5lW+k4VURah9XMYb390sxmr2/3eQlV1EhAA
	 TNV4gEZgCYIcH9N2EKis9o+k3QcdWFnumksOv4VjsWCVTpCnkKts92kygjcurXr6MZ0GC
	 OImU3oYGAmHw/chy2+fgW20kkA5evVQ4mtaZ4OYAqZfgJAuLUS3vBDG+ITxyO8O0GVh39
	 78vIgXt5F5ehSCOhbshTHlwsXlz9DEdejLnJRvefeivFwKA6dUom3lymGe+KihfopTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJaqlA7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A22D606A31F;
	Wed, 16 Dec 2026 05:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJaqlA7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BB2F1F00936;
	Wed, 16 Dec 2026 05:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399657;
	bh=huEssHtkFTTBYIhOPLmOb/3+lORTnB9fmBDuszd0SUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DJaqlA7ztMyDaAThxQg3uNei9r4KnwwRZlh4GCoJQr16X0nFfHJGYVMHKlZ5uxSDc
	 nHalTNXoUS4dBc+Z0qURTMJFgv2tdsFUealjn3LGmStp/h1fXnXCh0tYaIwgKHQ70U
	 mwXy02kixe2B6/O7THTK4jQBxFTzkuFlxPLGqEYsDtVRtvHcmaJ1xXN/hFRBz+N7l1
	 SmmbV165MGhEtaHrgyCcIq8e7k7OoplqURjgVPX5g4LhbRttcx0WKn8B+jPIPIU9Od
	 62E6bE46Rs3jv69uQEdf8YmOHZYyleYsn9zrhnGIdF3rFFdCA1IaVTYTzVEZpxjI3w
	 IrGiv9XP8Poxw==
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
Subject: [PATCH v12 10/37] mm: Document zeroing by set_memory_decrypted() and update the fallback
Date: Wed, 16 Dec 2026 11:07:40 +0530
Message-ID: <20261216053807.127524-11-aneesh.kumar@kernel.org>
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

