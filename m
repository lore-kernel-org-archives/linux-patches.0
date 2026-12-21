Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868849;
	b=jsZMhCw3OjGenOinALCbePw0h9unDwpF56gTE8uDGH70vIflMx4irfT5tahrN1X5cHcF
	 Mj72kxopaK4Jwo+Vfkci1GyGvJZr7/Yi7KL/rhaLxkNHheiEjHHzISMEFbLSp1q5kZfWg
	 /OOPnwZfIsor2bxpHIrU2q5PDIAl9o4BixAnyxSs1oidGEn2g6814CZ7qHDkKpvZ6WwAt
	 XkxIvv5Qg/DcsMytvi12UTohKdeqZUMr1koRz2nFLH8Y7amjmgxo3riGigmQyGcEuKVcf
	 MdVCCr7i3b/miFMfW8Iy+KSDy1yZ0h1pO2iFwOPpZPqzVk2xuUcRMthNqmUDvc94pxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FGXy5RlKpMHImT8ariq+7/4jGmbP+5dZ6+N64KxcuV4=;
	b=urWKVnKZ2OtJXQ73meHk6QSesBl/h8cJyPqSvX6vT5peOMNVKavX0Lq+n3dhrforbiJl
	 /GC1Gdnwa1U91Ihmr+TAsfJ23qIgVVqzExyxNA5VLeAnj5bO0WC6DKm//4ub/49isNCuj
	 QRU4iyMt3oBfmtEzcw+1jranOIHzbbS6ZwoqI102maS2jzoQKaQyEpVrwsWQQ9O8sUX6s
	 7mPRvbRxRyd0REnagMbXzBw4p837tHlbWxgwYuSAD0aGqJ91+79RvomhR4VBWQGd1KeQG
	 F/T3V+EFQzqTTifG+l957Sk2Av9WSp8pUbZgvu/dM6aerURKddbhU8DfKcwF3FZMw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hx7oRKzu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DF7606A31A;
	Mon, 21 Dec 2026 16:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hx7oRKzu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661851F000D9;
	Mon, 21 Dec 2026 16:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868848;
	bh=FGXy5RlKpMHImT8ariq+7/4jGmbP+5dZ6+N64KxcuV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hx7oRKzu1bFCRsyMnGAmsiPqqYxka1nwgXMj6GHAuO/2SM6kQfPzkyAj8ymE6+m0C
	 P7hw7j4nsOrtMbKlKgIs2ldf9Myc6Zvd/GfMbA1SeLd9C7DvtJD2NIcwCCPxqbNXMa
	 BrEAMTLSP179Z/S50f9gsLJDvTNdVFmAJaGigJI0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 160/359] LoongArch: Fix preemptible warnings from smp_processor_id()
Date: Mon, 21 Dec 2026 16:51:00 +0100
Message-ID: <20261221155109.793617750@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Tiezhu Yang <yangtiezhu@loongson.cn>

commit 15835c52feaa7025a20365a48f68a7268e52355d upstream.

When CONFIG_DEBUG_PREEMPT is enabled on a Non-SMP kernel, calls to
smp_processor_id() (including via current_cpu_data) in preemptible
contexts trigger numerous "using smp_processor_id() in preemptible"
warnings during cacheinfo setup and local TLB flushes.

Furthermore, disabling preemption in local TLB flushes is strictly
required for safety even on preemptible UP kernels. On !CONFIG_SMP,
flush_tlb_{mm,range,page}() API map directly to local_flush_tlb_*(),
bypassing the preemption protection in smp.c. So without preemption
disabled, a context switching after asid_valid() can trigger an ASID
generation rollover and corrupt the ASID state mid-operation.

Fix the callers properly:
- Use the passed-in 'cpu' parameter to index cpu_data[cpu] directly
  in init_cache_level() and populate_cache_leaves().
- Use get_cpu() and put_cpu() in local_flush_tlb_{range, page}(),
  and reuse cpu_data[cpu] in local_flush_tlb_range().
- Also convert local_flush_tlb_mm() to use get_cpu() and put_cpu()
  for consistency.

This eliminates warnings on Non-SMP builds while ensuring strict
preemption safety in preemptible UP configurations.

Cc: stable@vger.kernel.org
Fixes: 09cfefb7fa70 ("LoongArch: Add memory management")
Fixes: b61a40afca16 ("LoongArch: Refactor cache probe and flush methods")
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/cacheinfo.c |    8 ++++----
 arch/loongarch/mm/tlb.c           |   22 +++++++++++-----------
 2 files changed, 15 insertions(+), 15 deletions(-)

--- a/arch/loongarch/kernel/cacheinfo.c
+++ b/arch/loongarch/kernel/cacheinfo.c
@@ -11,11 +11,11 @@
 
 int init_cache_level(unsigned int cpu)
 {
-	int cache_present = current_cpu_data.cache_leaves_present;
+	int cache_present = cpu_data[cpu].cache_leaves_present;
 	struct cpu_cacheinfo *this_cpu_ci = get_cpu_cacheinfo(cpu);
 
 	this_cpu_ci->num_levels =
-		current_cpu_data.cache_leaves[cache_present - 1].level;
+		cpu_data[cpu].cache_leaves[cache_present - 1].level;
 	this_cpu_ci->num_leaves = cache_present;
 
 	return 0;
@@ -67,10 +67,10 @@ static void cache_cpumap_setup(unsigned
 
 int populate_cache_leaves(unsigned int cpu)
 {
-	int i, cache_present = current_cpu_data.cache_leaves_present;
+	int i, cache_present = cpu_data[cpu].cache_leaves_present;
 	struct cpu_cacheinfo *this_cpu_ci = get_cpu_cacheinfo(cpu);
 	struct cacheinfo *this_leaf = this_cpu_ci->info_list;
-	struct cache_desc *cd, *cdesc = current_cpu_data.cache_leaves;
+	struct cache_desc *cd, *cdesc = cpu_data[cpu].cache_leaves;
 
 	for (i = 0; i < cache_present; i++) {
 		cd = cdesc + i;
--- a/arch/loongarch/mm/tlb.c
+++ b/arch/loongarch/mm/tlb.c
@@ -40,25 +40,21 @@ EXPORT_SYMBOL(local_flush_tlb_kernel);
  */
 void local_flush_tlb_mm(struct mm_struct *mm)
 {
-	int cpu;
-
-	preempt_disable();
-
-	cpu = smp_processor_id();
+	int cpu = get_cpu();
 
 	if (asid_valid(mm, cpu))
 		drop_mmu_context(mm, cpu);
 	else
 		cpumask_clear_cpu(cpu, mm_cpumask(mm));
 
-	preempt_enable();
+	put_cpu();
 }
 
 void local_flush_tlb_range(struct vm_area_struct *vma, unsigned long start,
 	unsigned long end)
 {
+	int cpu = get_cpu();
 	struct mm_struct *mm = vma->vm_mm;
-	int cpu = smp_processor_id();
 
 	if (asid_valid(mm, cpu)) {
 		unsigned long size, flags;
@@ -67,9 +63,9 @@ void local_flush_tlb_range(struct vm_are
 		start = round_down(start, PAGE_SIZE << 1);
 		end = round_up(end, PAGE_SIZE << 1);
 		size = (end - start) >> (PAGE_SHIFT + 1);
-		if (size <= (current_cpu_data.tlbsizestlbsets ?
-			     current_cpu_data.tlbsize / 8 :
-			     current_cpu_data.tlbsize / 2)) {
+		if (size <= (cpu_data[cpu].tlbsizestlbsets ?
+			     cpu_data[cpu].tlbsize / 8 :
+			     cpu_data[cpu].tlbsize / 2)) {
 			int asid = cpu_asid(cpu, mm);
 
 			while (start < end) {
@@ -83,6 +79,8 @@ void local_flush_tlb_range(struct vm_are
 	} else {
 		cpumask_clear_cpu(cpu, mm_cpumask(mm));
 	}
+
+	put_cpu();
 }
 
 void local_flush_tlb_kernel_range(unsigned long start, unsigned long end)
@@ -112,7 +110,7 @@ void local_flush_tlb_kernel_range(unsign
 
 void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page)
 {
-	int cpu = smp_processor_id();
+	int cpu = get_cpu();
 
 	if (asid_valid(vma->vm_mm, cpu)) {
 		int newpid;
@@ -123,6 +121,8 @@ void local_flush_tlb_page(struct vm_area
 	} else {
 		cpumask_clear_cpu(cpu, mm_cpumask(vma->vm_mm));
 	}
+
+	put_cpu();
 }
 
 /*


