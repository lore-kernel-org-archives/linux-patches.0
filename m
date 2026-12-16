Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399613;
	b=WodlMvrCFp4dTnfSrAhXFIpyd+BgYi1A6kQjkWTHuYO4KlsK7+K/cpzvP0NQxG6c4ix8
	 EvbSmhxdPdBOB0urrrFpyUGf1/fE3AUYlkDziY0KLukU4s2k8G6UfQMafsFAUKIKET7Fk
	 g9pfS4uWfG/Fb5lnFmC6VuGkird2WscckSxJrxd+3PRFJl9+c6qYblICj4G6aZ/xEyZYc
	 OhfcgVt4crN9zS4JZVUKgVrvBx2zsyGxoAXnWtGgTYpUKuHgV2C7zuI/jZ43F5OliOaNa
	 yl19CknAm41bxF1enbm+Ab31qbHi8L/VLCxCImaU2L0poqnEPivnXZAAIQszmbNefxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IGKtMDKdzwk5keZmJuzM6R8DqaW45bY4vlqAm+lt2j8=;
	b=mBanftBFzEB/QI6v+t2GPFGK7+0oEJRdK+04AFWF0Tts8pZ9ILMuvDJSvO3kHG11vDCY
	 sY2vRFU/C3AEKlPSTk2Ku8qzIDqho0HWW2PqfzsCi/aT/QIf6UEQFyQpU+dT9kOWWThFE
	 +lJ6IqVyDQ5NzzRRbyhXffKEDTumYHev5YAOphGgag2+vnUAp0rxczKsdYMFHS/FpqRF9
	 0NX7e3wbETMVqjzk+cUmPjdisMZ5Hr6u9TdUj+Ask6F4g5kQAWSUR85BcdSOuPXroW8B9
	 W6G8fXJbgz2NeG4mBpMFq8Xy1itkLt0k4w+M9l4Fwxq6xz4esxeZEdqZEqFeDdylxww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQPDDeEx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B941606A31D;
	Wed, 16 Dec 2026 05:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQPDDeEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0653E1F01566;
	Wed, 16 Dec 2026 05:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399612;
	bh=IGKtMDKdzwk5keZmJuzM6R8DqaW45bY4vlqAm+lt2j8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aQPDDeExSG7znz2eVy4c8jFgR/R8gio8NE+BaXXduHbjlOdqRYjVooyJdTWkap4te
	 zy7UGHKQ8XhNWocx8wfjHMh3EweUeqi4L/95+bWnVKBrEs4HDOI2VtNR410NDTz2YF
	 2EX36wKUG2wrgX/kNJmv/G7PA1N5G+G1D7w9tmWjZ1R6n3dPB9HVkumDa6BeLhl7j7
	 dOMzacuJGEIEvZBgmt5sn+IjhDPYJLeXnguZRQz4ox05mlWZiWArMribVPtOwHvkoW
	 jaufGWyDnvGu80TyALVbUSW46AJMwwwuWGaSb/804yNCPTIGRhQyqJDxM1NNMP7TTW
	 /+L5BhINmvf2Q==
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
Subject: [PATCH v12 07/37] x86: Preserve nonzeroing behavior for SME mappings
Date: Wed, 16 Dec 2026 11:07:37 +0530
Message-ID: <20261216053807.127524-8-aneesh.kumar@kernel.org>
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

Use set_memory_decrypted_nozero() for the real-mode trampoline, KVM PAE
root and SME kexec pages before set_memory_decrypted() gains explicit
zeroing.

These callers need to change the encryption mapping without introducing
an unconditional full-range clear. Leave initialization to the existing
caller-specific paths, including kexec's conditional __GFP_ZERO handling.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/kernel/machine_kexec_64.c | 2 +-
 arch/x86/kvm/mmu/mmu.c             | 2 +-
 arch/x86/realmode/init.c           | 3 ++-
 3 files changed, 4 insertions(+), 3 deletions(-)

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
 
-- 
2.43.0

