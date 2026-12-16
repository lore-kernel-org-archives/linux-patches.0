Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399728;
	b=bQo/gDpWLo+85xstwBM6syrvL/xqZgmgNDxXirPg3c1NB02npBgIRBiaTIhStrtvII0O
	 Rb2d52sDJ3YvxB/V6gOAcycnu1mZdEl8kvtyJvW+1kh1JEzeytkV/EPVcboQkdrC35DBL
	 WU9Zk04He7anUCBxbjf+5oP/z3Hj2Jy1CJXISGxS+af98gIXV9CVX1Ky4yOoe30ilqvo0
	 csNyaftYs8eVg/CXx4VnmIMgi23SUnDCfrhoNKBxw0LEF/eiMBJ8buUngUfeaOaLm7aVs
	 2leGtiWoOMW8yp71miYO3TT7nn4J+MgvyXFTukwUYEvq8HA3VTQeX7z2THlOtUZDfFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=akglNamF/kLtbDMd8Bnc6bgnKpTojQka91kh//er1NE=;
	b=qdIuS+N5o03lUN/+swQmbhy1qiHOJkQ/CW+87xvNBTunj+9jNG70V0Ie0nE8XUhUnVHf
	 W/Qb/9DLS17d47qY1CoDj6/ir1SK2ap8PDD6bnJb0ryG2CcFQcFG7hO8wLM9Oo/7Avqfl
	 PJQBPGCFqll/wwatir/O40OefEnAgZuTq0XspttzpcRw2RyIr/ZieSJ+vSnYUZVVrowFa
	 MCJPRScFbjGvd5dmidNIKnso8vSZwntBE3FRzQ8d3sNSJ96Ft5t24JrZiuwCBtOg4lFhT
	 8nGCk3FN+LqNBJWcWHa+mND4ir+4KxVNt5u6KRnVcgc8B1cXkpekkfsnuW+VeoUbAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVvQgI4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8457F606A31D;
	Wed, 16 Dec 2026 05:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVvQgI4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB5C1F0156B;
	Wed, 16 Dec 2026 05:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399728;
	bh=akglNamF/kLtbDMd8Bnc6bgnKpTojQka91kh//er1NE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oVvQgI4GbFOw4gW0rjv8cJFb3Emby10BDTWU2/zlY+1pP1GtDPUnDCrGcViCoSZIf
	 2L5AccvQevvgdT2Pv6qYNcLAivsB+FiThpIa9PvUVspu/s/R4mT6+gJriAIl/tVGxW
	 SYJVOEOTCZK5SB582iP80GlP+sKZGOWbuzv6pSGNtg/UuNMwzoMGQQCnxoDa5lsJRU
	 CaF/+LCpRWSP2oD924af0bkbNqHqrZF6brUdhK+LytFXoSgImisbUDbJ+xcOH8qhqp
	 IhgCDDcm0vapLzNBbQyK/q7PUbLMO6+n4Ahof9OVg2QzcDBUfOeUta91hNumGrJ0h0
	 8zbbnIZZWyLRg==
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
Subject: [PATCH v12 15/37] virt: tdx-guest: Allocate quote buffer with alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:45 +0530
Message-ID: <20261216053807.127524-16-aneesh.kumar@kernel.org>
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
and the shared/private transitions. The allocator rounds the requested
byte count and records the full allocation size, so the driver no longer
needs to calculate page counts for either transition or cleanup.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/virt/coco/tdx-guest/tdx-guest.c | 29 +++----------------------
 1 file changed, 3 insertions(+), 26 deletions(-)

diff --git a/drivers/virt/coco/tdx-guest/tdx-guest.c b/drivers/virt/coco/tdx-guest/tdx-guest.c
index 11d741da3b35..a7c1cf71f7a6 100644
--- a/drivers/virt/coco/tdx-guest/tdx-guest.c
+++ b/drivers/virt/coco/tdx-guest/tdx-guest.c
@@ -7,13 +7,13 @@
 
 #define pr_fmt(fmt)			KBUILD_MODNAME ": " fmt
 
+#include <linux/cc_shared.h>
 #include <linux/kernel.h>
 #include <linux/miscdevice.h>
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/string.h>
 #include <linux/uaccess.h>
-#include <linux/set_memory.h>
 #include <linux/io.h>
 #include <linux/delay.h>
 #include <linux/sockptr.h>
@@ -227,35 +227,12 @@ static size_t get_quote_buf_size(void)
 
 static void free_quote_buf(struct tdx_quote_buf *buf)
 {
-	size_t alloc_size = PAGE_ALIGN(get_quote_buf_size());
-	unsigned int count;
-
-	count = alloc_size >> PAGE_SHIFT;
-
-	if (set_memory_encrypted((unsigned long)buf, count)) {
-		pr_err("Failed to restore encryption mask for Quote buffer, leak it\n");
-		return;
-	}
-
-	free_pages_exact(buf, alloc_size);
+	free_cc_shared(buf);
 }
 
 static struct tdx_quote_buf *alloc_quote_buf(void)
 {
-	size_t alloc_size = PAGE_ALIGN(get_quote_buf_size());
-	struct tdx_quote_buf *buf;
-	unsigned int count;
-
-	count = alloc_size >> PAGE_SHIFT;
-
-	buf = alloc_pages_exact(alloc_size, GFP_KERNEL | __GFP_ZERO);
-	if (!buf)
-		return NULL;
-
-	if (set_memory_decrypted((unsigned long)buf, count))
-		return NULL;
-
-	return buf;
+	return alloc_cc_shared(GFP_KERNEL, get_quote_buf_size());
 }
 
 /*
-- 
2.43.0

