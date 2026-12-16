Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399628;
	b=GPmBns7HYXWJVbfIl5YUWdi577wpj8vQOF8xqQmE1fMT6spMAZDaqVj7OywN1c2k4+Yf
	 OXjNG45vyHfPaijD5E5CnJdPtGrjLMfSSWebEmYH1k+550U3I1U8yLmdLt9uoEM+5VU6a
	 huv+lW5cA7G0Rgu+QPLGlANNRC79xJGXR7KpYXyvkOBLh4C9bLAIhCFJfU04MnatSnI0f
	 v3wPJwMe7nYmd6ez8bE95YY+SgtA06HU7/q0E/N16g0hyINNWveN3sRqeqGBQvJLdWj5r
	 bfx/gQT63IDu9GXMLZzbmKkUIZfjez1CMIiSS7lHubH0NS0Dx8SkA+U/DF6CxYZWLOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V52t8YUSz9ptK3atJLyRMXqBK4ID89bS9YGe7MarFV4=;
	b=XYmxu7pmFFyTBGgkWUGuaz1Y9Vaj4SI2GWni2T2IXEfvAs/iRBCzXlg1a6id2lkSRcae
	 POztaLzjeRQmZb24dlqAGDBQt5ngG4CXbRQ4d5Z2Ohfcqm1H+E99SR8L7/0tiCSHRlk3n
	 Mjq+a3aH2FWJ1m28KbL96TXTLRi6dgaSMogPIzwyu2IHzfOEByuH0Jb/oTYsvg8jFC4T3
	 fdjuuFCvIXFKufD6fBNSNl/RJC8e6dfbmpGl4iyHoQoZxAb7/O5EdbcL7LkBZwAF0d9DR
	 UROl3aWQe0YQGCCluK/27oVEkVbN2arJlGL/3Ja7pfHSdWVcJE6aaObnmOCoachfIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU47jOJ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B570606A31F;
	Wed, 16 Dec 2026 05:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU47jOJ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B511F0156B;
	Wed, 16 Dec 2026 05:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399627;
	bh=V52t8YUSz9ptK3atJLyRMXqBK4ID89bS9YGe7MarFV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nU47jOJ9E98rDKBvJZHIfxRdF6w5+QTQgjz+yymvUS2q3amTUrokjapmF1Ud+m9Ko
	 vxeeSjOODwTWD/KwS07xfWEl8XkqyhCFugLyccT0VRKgqm8YNPgLZRS4jmlRQQakmg
	 YaYFZrjcjFK7cNie+SI0ih/1DyfxCxGxrIBJGuZC4LccHOlVkyftF5akuVU5FCb6es
	 nv4Xcl+kDYc2dJf5PsbRLlYq65Lex+XkCqV5wNDgORJzKSOOzjuWULLpVy7HBqloJy
	 ezg3QEUgyBNDK97e3mfUOzPbgjrFBpOWBWF7viaYCve51C2M9yh/7M4dseYQ7KBAAY
	 kG26Tfe2m705A==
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
Subject: [PATCH v12 08/37] x86/sev: Preserve nonzeroing behavior for guest request buffers
Date: Wed, 16 Dec 2026 11:07:38 +0530
Message-ID: <20261216053807.127524-9-aneesh.kumar@kernel.org>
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

Use set_memory_decrypted_nozero() for the SNP guest request and response
buffers. These allocations did not previously request zeroed pages or
explicitly clear them at allocation time. Preserve that behavior before
set_memory_decrypted() starts clearing memory after successful
transitions.

These guest allocations can possibly be switched to alloc_cc_shared().
Defer that conversion, including its zeroing and transition failure
handling, to keep this patch limited to preserving behavior.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/coco/sev/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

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
-- 
2.43.0

