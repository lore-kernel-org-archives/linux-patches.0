Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220713;
	b=kfyNudRumamWdTz3AcYeCadSgukVcQDkifa79gLYtRxOtUSYbZ6R93iar03C6e1fsqHp
	 mML02dO6ycdkxlDyDchpPjRkUITvltQzHjoHdNAZJJvnnxABsZDdHIyhsiZ3o8lxOMx/y
	 N/9eEEoUcK6BMIK9hBJxq8lQE6okVMtz8EZ4+RFtgwYo56G/gNWXOwhmpjgAcPOMtaq4I
	 hvgA0hBE/oM5GraLBdTRgYvUT3EVt+p07lKApdfSbQ9cs60P3MIFUF0fdlu+Bai6s2eLZ
	 1+lflMKc/WEzbkwNrvSN5MPTt3Rq0hH1FGy+3r+/kTh9FbsgIpMt5HZFlUqyFF646mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220713;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=FteMOIdsOM8rmZDw0is7yG6mmFUwEEpeiDVVi2zMLDQ=;
	b=q2vNV39J4EsfnhzBuUZn4JHSx4p08NmW3p0Ln9Mcv8RHAl1zxSJbipCnmPTNO2pm5maW
	 KSK9o7e4pzGI/Xk/0v2N+Ra9W2A2cMUv84qqAYd/Rlls+w8n7fjGYBpy4hzdqAddm3bQu
	 p4LZ6WlaxVU34/OiI63rFMUFjbZW02+Z0kO4dh8G/5nRXVXgJOZc9UBeQpzcxLjuyotun
	 vKofoq7Ro5dTnpvoHNguN2OtcIj0L/DV8FFAxuWLf5F1pykiJ+F6BDwCSISMv5AbeA/Z+
	 knx+1OixArG2qKWPXcsoe8eqvPMboxXCyDAyhIk3MmPZrhdNnv6WG2oIvqvgtTu4bhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkZyAC7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F629606A31D;
	Mon, 14 Dec 2026 03:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EkZyAC7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78EB21F00936;
	Mon, 14 Dec 2026 03:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220713;
	bh=FteMOIdsOM8rmZDw0is7yG6mmFUwEEpeiDVVi2zMLDQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=EkZyAC7RlngFP1L1QQ1IpSR6PemomjboEx6u1EGVbRNAr+GYS9yzJiDLs0GBaUtJk
	 M04hhGmHULLCXMOr1j+YNLT//KmGTHWV/XHp2HkVX8Vrra45p8C3gSXOM4BCsklS7o
	 M1x/uUuwn2Wp90jknr5r2t2vSD72/P7N0biDubsmJ8V29BsZBa9UwxAAYuxm2s5fI5
	 uUKe1rcUCivc2hXr5yvpSxUuHC3JhIXeinSKQ7+z2Bbc4TOHWxlBNEl3OAkKaYiR7i
	 VxEpoIFXgb+uFmXLYMmqZNcGnWMpDFYQeN2qaUF4NF5W7QG8JahP1UPJSQSGWtkn8g
	 44BSjpfslI7GQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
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
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
 <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
Date: Mon, 14 Dec 2026 09:28:17 +0530
Message-ID: <yq5ase00344m.fsf@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Borislav Petkov <bp@alien8.de> writes:

> On Sun, Dec 13, 2026 at 05:06:38PM +0530, Aneesh Kumar K.V wrote:
>> The VGA mapping use case on x86 is handled by adding
>> set_memory_decrypted_nonzero(). All other callers expect zero-filled
>> memory, which can result in the memory being cleared multiple times.
>
> Found one who doesn't: arch/x86/coco/sev/core.c: alloc_shared_pages().
>
> Oh, another one:
>
> kimage_alloc_pages
> |-> arch_kexec_post_alloc_pages
>     |-> set_memory_decrypted
>
> now here it does:
>
>                 if (gfp_mask & __GFP_ZERO)
>                         for (i = 0; i < count; i++)
>                                 clear_highpage(pages + i);
>
> *only* *if* __GFP_ZERO is set.
>
> So unconditional memory clearing is a non-starter.
>

Most of these callers are in arch/x86, and I missed them in the previous
series.

I took another look at the arch/x86 callers and identified additional
users that do not need zeroing. I am updating the series to preserve
their existing behavior by switching them to the x86-only
set_memory_decrypted_nozero() helper. This includes the SEV guest
buffers, kexec pages you pointed out, the real-mode trampoline and KVM
PAE root.

The SEV guest buffers could potentially switch to alloc_cc_shared() in a
separate change. The SME host memory-encryption only users serve a
different purpose and should retain control over allocation and
initialization.

For allocation paths that already explicitly clear the memory, such as
the dynamic KVM clock buffers, I am switching to alloc_cc_shared() and
removing the separate clear.

Are you OK if we do something like the below?


diff --git a/arch/x86/coco/sev/core.c b/arch/x86/coco/sev/core.c
index eb2e853e950a..30f86eb3c44d 100644
--- a/arch/x86/coco/sev/core.c
+++ b/arch/x86/coco/sev/core.c
@@ -1517,7 +1517,8 @@ static void *alloc_shared_pages(size_t sz)
 	if (!page)
 		return NULL;
 
-	ret = set_memory_decrypted((unsigned long)page_address(page), npages);
+	ret = set_memory_decrypted_nozero((unsigned long)page_address(page),
+					  npages);
 	if (ret) {
 		pr_err("failed to mark page shared, ret=%d\n", ret);
 		__free_pages(page, get_order(sz));
diff --git a/arch/x86/hyperv/hv_init.c b/arch/x86/hyperv/hv_init.c
index b90e6f487533..d8ec65f76b92 100644
--- a/arch/x86/hyperv/hv_init.c
+++ b/arch/x86/hyperv/hv_init.c
@@ -156,8 +156,7 @@ static int hv_cpu_init(unsigned int cpu)
 			 * page in non-root partition here.
 			 */
 			if (*hvp && !ms_hyperv.paravisor_present && hv_isolation_type_snp()) {
-				WARN_ON_ONCE(set_memory_decrypted((unsigned long)(*hvp), 1));
-				memset(*hvp, 0, PAGE_SIZE);
+				WARN_ON_ONCE(set_memory_decrypted_nozero((unsigned long)(*hvp), 1));
 			}
 		}
 
diff --git a/arch/x86/include/asm/set_memory.h b/arch/x86/include/asm/set_memory.h
index 39271a5ea925..dfac1dde3714 100644
--- a/arch/x86/include/asm/set_memory.h
+++ b/arch/x86/include/asm/set_memory.h
@@ -52,6 +52,7 @@ int set_memory_4k(unsigned long addr, int numpages);
 bool set_memory_enc_stop_conversion(void);
 int set_memory_encrypted(unsigned long addr, int numpages);
 int set_memory_decrypted(unsigned long addr, int numpages);
+int set_memory_decrypted_nozero(unsigned long addr, int numpages);
 
 int set_memory_np_noalias(unsigned long addr, int numpages);
 int set_memory_nonglobal(unsigned long addr, int numpages);
diff --git a/arch/x86/include/asm/vga.h b/arch/x86/include/asm/vga.h
index 46f9b2deab4d..e1e91dfa399d 100644
--- a/arch/x86/include/asm/vga.h
+++ b/arch/x86/include/asm/vga.h
@@ -14,7 +14,7 @@
  *	On the PC, we can just recalculate addresses and then
  *	access the videoram directly without any black magic.
  *	To support memory encryption however, we need to access
- *	the videoram as decrypted memory.
+ *	the videoram as decrypted memory without clearing its contents.
  */
 
 #define VGA_MAP_MEM(x, s)					\
@@ -22,7 +22,7 @@
 	unsigned long start = (unsigned long)phys_to_virt(x);	\
 								\
 	if (IS_ENABLED(CONFIG_AMD_MEM_ENCRYPT))			\
-		set_memory_decrypted(start, (s) >> PAGE_SHIFT);	\
+		set_memory_decrypted_nozero(start, (s) >> PAGE_SHIFT);	\
 								\
 	start;							\
 })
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
diff --git a/arch/x86/kernel/machine_kexec_64.c b/arch/x86/kernel/machine_kexec_64.c
index c3f4a389992d..6516bb4684fd 100644
--- a/arch/x86/kernel/machine_kexec_64.c
+++ b/arch/x86/kernel/machine_kexec_64.c
@@ -693,7 +693,7 @@ int arch_kexec_post_alloc_pages(void *vaddr, unsigned int pages, gfp_t gfp)
 	 * pages are not encrypted because when we boot to the new kernel the
 	 * pages won't be accessed encrypted (initially).
 	 */
-	return set_memory_decrypted((unsigned long)vaddr, pages);
+	return set_memory_decrypted_nozero((unsigned long)vaddr, pages);
 }
 
 void arch_kexec_pre_free_pages(void *vaddr, unsigned int pages)
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index b122061b1fab..4498645224b6 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -6952,7 +6952,7 @@ static int __kvm_mmu_create(struct kvm_vcpu *vcpu, struct kvm_mmu *mmu, struct k
 	 * by 32-bit kernels (when KVM itself uses 32-bit NPT).
 	 */
 	if (!tdp_enabled)
-		set_memory_decrypted((unsigned long)mmu->pae_root, 1);
+		set_memory_decrypted_nozero((unsigned long)mmu->pae_root, 1);
 	else
 		WARN_ON_ONCE(shadow_me_value);
 
diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
index b1d5c5a0ffb4..bf4466ef1220 100644
--- a/arch/x86/mm/pat/set_memory.c
+++ b/arch/x86/mm/pat/set_memory.c
@@ -2545,10 +2545,27 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
 
 int set_memory_decrypted(unsigned long addr, int numpages)
 {
-	return __set_memory_enc_dec(addr, numpages, false);
+	int ret = __set_memory_enc_dec(addr, numpages, false);
+
+	/*
+	 * Firmware may scrub pages with nonzero values during private-to-shared
+	 * conversion. Clear the final shared mapping after the transition so
+	 * that callers receive zeroed memory.
+	 */
+	if (!ret)
+		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(set_memory_decrypted);
 
+/* Device memory needs a decrypted mapping without writes to its contents. */
+int set_memory_decrypted_nozero(unsigned long addr, int numpages)
+{
+	return __set_memory_enc_dec(addr, numpages, false);
+}
+EXPORT_SYMBOL_GPL(set_memory_decrypted_nozero);
+
 int set_pages_uc(struct page *page, int numpages)
 {
 	unsigned long addr = (unsigned long)page_address(page);
diff --git a/arch/x86/realmode/init.c b/arch/x86/realmode/init.c
index 65110b2ee1a1..51086186ba56 100644
--- a/arch/x86/realmode/init.c
+++ b/arch/x86/realmode/init.c
@@ -111,7 +111,8 @@ static void __init setup_real_mode(void)
 	 * successfully. This is not needed for SEV.
 	 */
 	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT))
-		set_memory_decrypted((unsigned long)base, size >> PAGE_SHIFT);
+		set_memory_decrypted_nozero((unsigned long)base,
+					    size >> PAGE_SHIFT);
 
 	memcpy(base, real_mode_blob, size);
 


