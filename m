Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399743;
	b=sHt/ONTETh9sSJJiV7VnEUJopCyKRkMlOpvfXuCoA8gl5Iepp5FcPXDr0WeXpVqpfBIh
	 SG6ekwLapKo8s7ycTJRkD6cK0i2IOYkloFljrQ9h5lM6529MsCiTJry5D6RbAVL0jcTPv
	 9Iqvyo2EkTVGl39pwp2UpsucyUC2/kKeRfz36wLP8RCfHXsiVhcoNinJYCA3JfCFPQj+g
	 /1mbR6Fyfeus7gklcFteRO0nl6Rrj65OUwTWUmtpEQnNyu9sB5VysPbmQQStMpOxg9NlB
	 GGBNaqtBMTPzsgI9J4KU8VDBSgCnlQPUdTY0lNOHxir832604hbDMDk3BLAsrfVXgTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ozq/oMn8tyjBAa8QXSnSxeP8Rco4WHwbnKuTtilJFNc=;
	b=rQw+5FvWqYbb0pGTPeKyX7UBNuQH0ncckEFddD5CfkC5QIkXSVZAonKdIW04ZHYrDxDY
	 /oM46d82F9Jc4vipuGql8OHVqy54ubnWZKHYmx/mf1VJ6lv/wWKWfkYZwKpkKDoIx9iB5
	 Mjl+OrZY0F+XYEcPGJ8Z5mmbzrFnP/pzdtKaCVCjfht+uNYr1HKWvfq8csyv6uCIyuFJj
	 cCFEgLhYuQ8ckTIn2z+mqior8gDbpFA3Nrid9LsfgmyRzPJr83XwzDjiK5E+VJsxkRT/v
	 VLsb8uW6+EeIBDVIudX7ABsaID3DXk/WDrnODBPIuAM381nZtopwXKkwDw3mSGVemIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ttuc5ojG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0812C606A31D;
	Wed, 16 Dec 2026 05:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ttuc5ojG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F9EB1F01567;
	Wed, 16 Dec 2026 05:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399742;
	bh=Ozq/oMn8tyjBAa8QXSnSxeP8Rco4WHwbnKuTtilJFNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ttuc5ojG54W1DnchVIt0mKUu7jw9i6NpfLgChfWryiUUZSBye8hysuQ3Uux43cGCa
	 oTLow0CqOTNO4Tq7jg5cU/y/pRmHwyWHH33mVJ8EF4A9bm0yBZHwfqEPRBnPxQzG1b
	 2vAyBh6Wz2+bymbv1NzD2g5iUWjhW9h8YsOx/mjwLQf9wH8P03O8f2/VioT1O8A236
	 CBER6REFF6hpIAAnfhGVH2kx4gSUZ1S1SVSC25ox8277nCt9LaPVNRosFQ3JGg9Xq3
	 aQ+pPClNAYDvgrhGJUc8W5axQGovDbrB2ZOLkRpPiGDBkE+HfA3g1gPo8iu5cc4yJW
	 WwPHYg5WOlu+w==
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
Subject: [PATCH v12 16/37] x86/kvmclock: Allocate clock memory with alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:46 +0530
Message-ID: <20261216053807.127524-17-aneesh.kumar@kernel.org>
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

Use alloc_cc_shared() for the dynamically allocated KVM clock array.
Remove the separate memset() because the allocator supplies zeroed clock
array both with and without memory encryption.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/kernel/kvmclock.c | 32 ++++++--------------------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/arch/x86/kernel/kvmclock.c b/arch/x86/kernel/kvmclock.c
index cb3d0ca1fa22..bb429a7141f3 100644
--- a/arch/x86/kernel/kvmclock.c
+++ b/arch/x86/kernel/kvmclock.c
@@ -3,6 +3,7 @@
     Copyright (C) 2008 Glauber de Oliveira Costa, Red Hat Inc.
 */
 
+#include <linux/cc_shared.h>
 #include <linux/clocksource.h>
 #include <linux/kvm_para.h>
 #include <asm/pvclock.h>
@@ -15,8 +16,6 @@
 #include <linux/sched/clock.h>
 #include <linux/mm.h>
 #include <linux/slab.h>
-#include <linux/set_memory.h>
-#include <linux/cc_platform.h>
 
 #include <asm/hypervisor.h>
 #include <asm/timer.h>
@@ -225,40 +224,21 @@ void kvmclock_disable(void)
 static void __init kvmclock_init_mem(void)
 {
 	unsigned long ncpus;
-	unsigned int order;
-	struct page *p;
-	int r;
+	size_t size;
 
 	if (HVC_BOOT_ARRAY_SIZE >= num_possible_cpus())
 		return;
 
 	ncpus = num_possible_cpus() - HVC_BOOT_ARRAY_SIZE;
-	order = get_order(ncpus * sizeof(*hvclock_mem));
-
-	p = alloc_pages(GFP_KERNEL, order);
-	if (!p) {
-		pr_warn("%s: failed to alloc %d pages", __func__, (1U << order));
-		return;
-	}
-
-	hvclock_mem = page_address(p);
+	size = ncpus * sizeof(*hvclock_mem);
 
 	/*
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
-	}
-
-	memset(hvclock_mem, 0, PAGE_SIZE << order);
+	hvclock_mem = alloc_cc_shared(GFP_KERNEL, size);
+	if (!hvclock_mem)
+		pr_warn("%s: failed to allocate %zu bytes\n", __func__, size);
 }
 
 static int __init kvm_setup_vsyscall_timeinfo(void)
-- 
2.43.0

