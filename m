Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205373;
	b=CPFAuPdaSpKK1rH+mo1qL1BuWMlufQAJg1MQ4BjBHmKSrE0gGZaOPtELUp9T+TkXLbJO
	 e3KG3jAh2IGwQFoWa4Q+I6TputE1uApvwnjJxp0dfs8ld5nSlem4kjPR9gAHAV1sFUDMM
	 MeiPzdriFRvcQAa9A9oUu7J09K3A1GRUaeONJS+c9I8BLzYr2pbyRqH7E98gkpguSG3Tz
	 UTFx/DD8qZSyVBgge0J4fSSfPmL9LFN0RS5v7gMYmqF5bPVUvh2uBhyYlQEpYeNVSTcLp
	 OsnP30fkHspfhYnvQAxRMtE/mP1qXWPL8fGYIjxhXQY+7BlpdT8H4Exm9Vq/27G8ySA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FlkQyuR4+McvuxWLS5Lp5NlWtzDB1aXeUnjIH9C+kwc=;
	b=18zchDPLkSnHQ0Zyp13pckpLPTAbRTQrfgxHFsTUF81bwTybhsuO0yH6xr9j5cMbUUCu
	 wMSWcQoyh1fQR4fSGWCuMcEK4O+KgzRidZJ1gyuMuOfFi7TP59xVGzt52U2J8V5ShwKAj
	 BN3RFunQidDT2xNs7rQfip1pyVy851msoufj/U39vURMJGAR5NuyXvO/habWL332C6O6J
	 SFxWKa06t+smGhaNpQS3r/aax/guQpBAs0FTtkqDLEFrjNFSU5jV7mah33BUYYq5fMKVF
	 /KN1xiqyluEKzBtw3PbyKaP9Ra/TjoU36Ob6ZM0G8TvJi7zFZeHvUn/E0hKubOg1PhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMlxMTeV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B6F606A31A;
	Wed,  2 Dec 2026 09:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMlxMTeV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD1A1F0089B;
	Wed,  2 Dec 2026 09:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205372;
	bh=FlkQyuR4+McvuxWLS5Lp5NlWtzDB1aXeUnjIH9C+kwc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZMlxMTeV0a6Vq49rwNTS/gVxmbq8StsSoo+bKBn4eriGu02ltqcPLrhDpxK6Gc954
	 XWkJBsVgAULzgAvY39qLVYEWdjFIaOqr+X6kAYA4qpk6f0XBqESSfGhHbfGvWWTkb6
	 sEYhpBfITjq6FhNWyEmstwK+Fn0i+4peQS4HE/+1i+dAMUO2kvKxSsdVQOm5HUF+C1
	 KUfg2wdJWcgJmU9ey9qh5Ov+YFdUxgclo5LT+pw+8VAdah7vw+TRA0ccilUrVymzzT
	 1F8hf5RbpbtXWXOV8mgQB9Fa74zclQuoHBWNCeB8mTHQ84a93rxzifFEa7kWFRkioo
	 3AtkLtmmhro5w==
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
Subject: [PATCH v11 05/23] powerpc/pseries: Clear memory after making it shared
Date: Wed,  2 Dec 2026 15:24:28 +0530
Message-ID: <20261202095446.2029567-6-aneesh.kumar@kernel.org>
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

Clear the final shared mapping after uv_share_page(). Firmware may scrub
memory with nonzero values during conversion, so clearing before sharing
would not guarantee a zeroed result. Also clear the range when memory
encryption is inactive.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/powerpc/platforms/pseries/svm.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/svm.c b/arch/powerpc/platforms/pseries/svm.c
index 7a403dbd35ee..0970f1fb76d7 100644
--- a/arch/powerpc/platforms/pseries/svm.c
+++ b/arch/powerpc/platforms/pseries/svm.c
@@ -9,6 +9,7 @@
 #include <linux/mm.h>
 #include <linux/memblock.h>
 #include <linux/mem_encrypt.h>
+#include <linux/string.h>
 #include <linux/cc_platform.h>
 #include <asm/machdep.h>
 #include <asm/svm.h>
@@ -53,13 +54,17 @@ int set_memory_encrypted(unsigned long addr, int numpages)
 
 int set_memory_decrypted(unsigned long addr, int numpages)
 {
-	if (!cc_platform_has(CC_ATTR_MEM_ENCRYPT))
-		return 0;
-
 	if (!PAGE_ALIGNED(addr))
 		return -EINVAL;
 
-	uv_share_page(PHYS_PFN(__pa(addr)), numpages);
+	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT))
+		uv_share_page(PHYS_PFN(__pa(addr)), numpages);
+	/*
+	 * Firmware may scrub pages with nonzero values during
+	 * private-to-shared conversion. Clear the final shared mapping
+	 * after the transition so that callers receive zeroed memory.
+	 */
+	memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
 
 	return 0;
 }
-- 
2.43.0

