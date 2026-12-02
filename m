Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205359;
	b=uiNTTnnap5LbV4trCD6Ip1EkDVHbtgalMNamv6tMisIqd2Hk1ZsGq6XfshJGxOORJQrG
	 76S46ta2bEohHEuyUBA5zGzn/PxJojbkEi3kRXH3Pn7gHJAn8M4qe0nsYSBnv2oFCYMK7
	 leaDI2Qw0wNatgFMBKK27JPYto6msiWjKmKgB5fVeJlcz37jCnDf0r/bfsKmBHHTmpTmZ
	 l4eFMUH71yaDz0tjUsKjTmOJVQDl6BtWLGodd177qw29WN4anZea5x8zKCEkpMqihlheU
	 eIVxYeqiRYAj6F8zxD7OFnmitm5foSjmo74MCehlS04cygmCbF+GWGa9U9e5obNroBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sMR2FfXMexdPWzx8aynJF8oDFb6C2XFLgAtGE/lBIts=;
	b=si/oVuTJxvNhlxo6IDMmtcg24IGjgE/wtjRLEEZcoeYQCkBq2jdaqF0hUvf6Dc+p0diI
	 rEvwDb/7ZlleGiJAzM2/6jIVU+0CBd4NtP1sfMwrnnttg1J4ScubxpFNEfdmoWBoMDpCG
	 oDWTsdxMiuYBzlpNDdDsz6Yt+rVNEW3SzEDKVDQNLp5w8/xEIzE+DetkP6b8U9lYUQCko
	 yoifieigRWZkLhrUfngDA2qL8RcYmua1Pd5sNujVX4LdZcS31oL+o0AUNFgglmsABUqBa
	 beLbrI7QPX1oSmSYZZ9KHSvx/fMVvlc+FgYx6FL58ySPm5sL1KKO+d70hKP4qOFpXtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKoRHif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49AA606A31A;
	Wed,  2 Dec 2026 09:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKoRHif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341F21F0092B;
	Wed,  2 Dec 2026 09:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205358;
	bh=sMR2FfXMexdPWzx8aynJF8oDFb6C2XFLgAtGE/lBIts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ICKoRHifLgwsuldSAkqpgoFHTRdcm+TJaSQgiTrs7ygmL5Yi59Ew10Z5qzi0t5nly
	 xg7/KrvujBd2AhVlVB6JGiFfd7D1su0f2obZtdrmO/KtFfKZQxx52Yj7euj8qI/mGA
	 AZJ6GPhVL+3GUSvp0Bw4OIdlnseGd7Ilh7YQlIxK2+CqiXp1TSIYiUaBAFEM7LmquC
	 1TY5XKGYWZ1HO38v36Bnbcs0W+6vNol03QmJSJkTOoKbwSCN9pKaYjzJQKX78C8QWW
	 e7OkgfQRzMzesWToRpA6YqjgwRAG8DdW36hLAs+qVx1HP1TEZRQ3TWVQtdb6jLWtXA
	 HVec8AJwAnK3g==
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
Subject: [PATCH v11 04/23] s390/mm: Clear memory before making it shared
Date: Wed,  2 Dec 2026 15:24:27 +0530
Message-ID: <20261202095446.2029567-5-aneesh.kumar@kernel.org>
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

The comment in share() warns that sharing operates on whole pages and
can expose unintended data to the hypervisor. Memory whose previous
contents must remain private therefore needs to be cleared before
uv_set_shared() makes it accessible to the host.

The common CoCo allocator masks __GFP_ZERO because a private-to-shared
transition may modify memory contents, and currently clears the
allocation after sharing. On s390, that ordering could expose previous
contents before the clear.

Clear the range in set_memory_decrypted() before calling
uv_set_shared(). This also establishes the zeroing guarantee that
subsequent patches will use to remove redundant caller-side clears.

Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/s390/mm/init.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
index be7e009e7b59..fdacd9380286 100644
--- a/arch/s390/mm/init.c
+++ b/arch/s390/mm/init.c
@@ -129,6 +129,13 @@ int set_memory_encrypted(unsigned long vaddr, int numpages)
 int set_memory_decrypted(unsigned long vaddr, int numpages)
 {
 	int i;
+
+	/*
+	 * uv_set_shared() exposes existing contents to the host; see the data
+	 * leakage warning in share() in asm/uv.h. Clear private data first.
+	 */
+	memset((void *)vaddr, 0, (size_t)numpages << PAGE_SHIFT);
+
 	/* make specified pages shared (swiotlb, dma_alloca) */
 	for (i = 0; i < numpages; ++i) {
 		uv_set_shared(virt_to_phys((void *)vaddr));
-- 
2.43.0

