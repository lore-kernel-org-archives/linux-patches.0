Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205440;
	b=kaXjn4I+GRfF72ScFF2tzvdDaRKE5UVzC0j+oU3zICe/5H1skY387BlZQBsOVcesGqBI
	 tjmttNj8w7Hut3gYrG7zH7tKUKd34Tc8WJMgYQA7GqUPZGtub4NNwPrKyenHBBTU2Vv1c
	 MG4IlJo67kGp/PU6WiJdyviNDmgUNfNPIS4M3xs/Ty9JQBw26y1FnJTuONe8fmRUfM6SZ
	 wr4nl12GVGScdb2G9vFkqRCXxXIsu+qNabHmFSugmXjqjEfpxe2eGxtOxM1uFOzXy2xL2
	 zquH3G3JLu2Y/l62ZC81KTZqR8Adc76LrAr54cg+6yCCXhnHdWYK2TzDDYO33h/baGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Gf1ydc2xX1bF/SCiONQ92C2MPvxZDx76lwsO4iLGppo=;
	b=VC/ic6FFnI1v6CAMnmK/40/xJZuweaKEBm6WIqbLVpAomEpxXOzuLELfQvzInwbFMotI
	 P8B+G9zN2tqLpajANBF2a8B5EH7fCCRLlkrltwtDvtR21kqPZArR+tMZlihjlbkvbyxRv
	 McaNiInCyPOIFhph2rbn9CdthPMGE6qyrYGFx1wCHAdAG9NehDVkvF9hNqyxtUlZATqZc
	 12mhxPe7v7AtgoN6HqzYqlwM+yuvEgyb3ynvjmr96SOwxid8JotxsTUL/On1OC+pzKl48
	 YCm7TXM2eIo48BSWV0dqiAkpzbBMZR2AEaYN2GzQSD9xF0kuCo27uqpupGV+b6A+57A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWgC8qxB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B96606A31A;
	Wed,  2 Dec 2026 09:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWgC8qxB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4623E1F00935;
	Wed,  2 Dec 2026 09:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205440;
	bh=Gf1ydc2xX1bF/SCiONQ92C2MPvxZDx76lwsO4iLGppo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CWgC8qxBRabUlXy33MB7nmDq1wIyAwMq7ZEbfGqrfH6yd6Qf2X9BQdXTWp5x5OuG9
	 MaSNbhJuVZ+cj/lQ2JpgUBiC5Ih/OFBsX7hsJlTG6aB8c2ZnMfFASFqZ5XueAanA/G
	 JJ1x28Z3+aur1Cps4qQ+1IASsfZnpH+BXG5UN+fL2IJ6b/DhfIdmrJtpWKntd7NyzM
	 KMfcHU7ZP5u9swoIBRD/CRZryrOq+c9auQ99RpwR67BNkDtic55GtPR7C2WD0Yzx4z
	 F5njzy7+UChPbegRbjdPgx6cje8Lv2vVFuRWGsSJnwtXXDc7E+LzMaIiYj5fBnnLHh
	 nAcBkAluSizmg==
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
Subject: [PATCH v11 10/23] x86/kvmclock: Avoid clearing decrypted clock memory twice
Date: Wed,  2 Dec 2026 15:24:33 +0530
Message-ID: <20261202095446.2029567-11-aneesh.kumar@kernel.org>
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

set_memory_decrypted() now clears the range even when memory encryption
is inactive, so call it unconditionally and remove the separate
memset().

Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: x86@kernel.org
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/kernel/kvmclock.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1fa22..c7c306275a64 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -16,7 +16,6 @@
 #include <linux/mm.h>
 #include <linux/slab.h>
 #include <linux/set_memory.h>
-#include <linux/cc_platform.h>
 
 #include <asm/hypervisor.h>
 #include <asm/timer.h>
@@ -247,18 +246,13 @@ static void __init kvmclock_init_mem(void)
 	 * hvclock is shared between the guest and the hypervisor, must
 	 * be mapped decrypted.
 	 */
-	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		r = set_memory_decrypted((unsigned long) hvclock_mem,
-					 1UL << order);
-		if (r) {
-			__free_pages(p, order);
-			hvclock_mem = NULL;
-			pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
-			return;
-		}
+	r = set_memory_decrypted((unsigned long)hvclock_mem, 1UL << order);
+	if (r) {
+		__free_pages(p, order);
+		hvclock_mem = NULL;
+		pr_warn("kvmclock: set_memory_decrypted() failed. Disabling\n");
+		return;
 	}
-
-	memset(hvclock_mem, 0, PAGE_SIZE << order);
 }
 
 static int __init kvm_setup_vsyscall_timeinfo(void)
-- 
2.43.0

