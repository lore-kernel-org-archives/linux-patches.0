Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869768;
	b=W1Ysey1iR9N16MBLgVcQjGZwm1cSPL7byJHm1ln0BwgqiFLicLylh9/erIGfidotSB2l
	 4XRygtcSTShu8cNt7XlDgHLDMXag2rqNLGgvF3W3Z5fpVOD6jtJm5V8ca4GcEmKQy69NW
	 aESJTaqXauSS17oLLIvTWoeT+1zH2JoUcFBUrWE9J5B/XQMrDgtO0PfGViztLKQAgHw1L
	 QVGMnrw8tKA68MpYaBGmPAeMOa9JQ7HRRwI55/O7wncUOmesHcyW/CvNAeZsdAg6DGqqr
	 g9HlIIbfg5NMF7/UOwJM6nY6t7A1HlZFjzswlVrpfL2YjyY2J6oWBC0TmUzkBbA7j/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bbyp1M+z0kDZL8vE/WijBuoK3clV55J0HoJePSwRSMg=;
	b=nTvZW1JgJFr8SzGthOyY/k+osY2Sr8T75o3nkx+bjqXH3A8l7Wj742jOgnrL+w/9Fdqc
	 Z9n4GXV1rnc+eBWFdbdLwqsJNEbIb9CGw7fDq2bqzsTuskrlyb8fFbFrNKAKdUAwaVO9Y
	 VG0ndZ58SabnIGqvXXqD3MlipDgomgCStguWzcsct8tTgoZLsXbj3d+0/IMPAlWOUHI9C
	 lBX9wv2+/8Etb1o5x4hJmWhuQL8xhDOEg6fgR/Gt+8WGvSrgSpz/kRtPdAnDN27u3Kfaf
	 V5rkYd7ESRcn6oG7v/lNYOgUo5/+rhos4JC7+P66sj52hAWfANsA/k8dRx4+4Yb2SAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGQUeIB8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EE9606A31A;
	Mon, 21 Dec 2026 16:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGQUeIB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 507B41F000D9;
	Mon, 21 Dec 2026 16:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869767;
	bh=bbyp1M+z0kDZL8vE/WijBuoK3clV55J0HoJePSwRSMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGQUeIB8VGsKuzQZ2Eyq5M903JToJyDnECa2FclxFuRPHtQhwzQPp/Kk+CwQy4GyQ
	 J1SQ3ovcD36WsP0Z4SjYilghOUgnH0ThSfYPoaZNU+b506KXDnVSrvf5AnPqfqsbXD
	 8Hjnjcs6EBmlrJQQDtqPSzuoMKc6fu2IEUDKcHnk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 166/336] LoongArch: Fix preemptible warnings from smp_processor_id()
Date: Mon, 21 Dec 2026 16:51:47 +0100
Message-ID: <20261221155107.198172307@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


