Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205469;
	b=VfGveYi8d32QUE9soFMmPU/9cVQSb+UnzAmkvlRnidYU4lGu7+CKiwReEgAQvWSgdbzs
	 U08JCQDsn8RTa+x2GLLPb+6oY/ak/LNpIYUL/5BYh6in4xFqY6gHHKqk8Q5QNHXRx+khQ
	 tAequp4SC4oCE+aSiz1YPEYpq7hP7Vp9vLBfFxDLDiIf1CIGxo7zZnh34tkaeAN2CLf02
	 UkSGScLdSeCPw7wgfuvVrFdmsXaeNWU3s6LNcSoj6Z1fjcpTQddZOOc3vzG7hIIfe2993
	 PnG5lXWl+XyLQZSp3wMcf4xAr1wHsjdyKiYlh3wtD6fT8NE+z1IDxdogyXmtJlQKokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2ghFFUhGi4LJtpOyiLentf64DCRMrHVc0FgBwcaEQyw=;
	b=GF7UL3ogKjBmJfDi32qwVcCzGY6Lav+66DZ7dEDX/B2h0Ec+2Dk/9SYnjVVrNV6QmFuu
	 p1Y1WCEfFi8BL4ck9pJ3l3tomWFr3w1x4jZd59/pdX7ZYCVcw1Q90Miwky6xSpTwH4M6w
	 1r1BaktLRYW9Vytrbdrup1Om4+Kh2aBAv0mY9g5GaQokGxNBL095oHpL1GrgjRh8zbhgq
	 +Lf5PKVhKHIuIlUqs/BlZ9I4fFqV8+WTwyYqRgr4BB50Ca7VK2QTQdnZ/l4Wte5yI1xfV
	 7RB9aTCWaWwa4paFavIH9WCEAYySgoRhcrJx5yxlhgLS5a4B7fiQb5NGpvo8rfi96Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Amzt5TGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABB7606A31A;
	Wed,  2 Dec 2026 09:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Amzt5TGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43E5E1F000C1;
	Wed,  2 Dec 2026 09:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205468;
	bh=2ghFFUhGi4LJtpOyiLentf64DCRMrHVc0FgBwcaEQyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Amzt5TGsdCXMcJZYVMxr5xCWgkdIyftb9ujncmNZDmIwTaKnpdkUgo/S0FKQG0fw0
	 A/kfy7rRTVkeDH4OpCCsp4Kgb/g4RYoIX2P558z/78FmtXvYJBhAHFsjV5m5Igmfc2
	 vsXwc7+0eig24xX0HlTQ1bAA2cNrNw78jjB48ja9gMEUP1eyFcYEcV7I29PyOoJb12
	 MUuoU1nz6NurN7wlteQEO84cTIq+0XtdHlKzxS1F8J+CaB3Ce6sb1KlmT6Rvak0PP5
	 CocT/FJrDqhvC4mhWyie36qbUsBPdXdRI53JZ5553XtjH1++SIYBJ0fJl0PcQyqTOE
	 5pehNID3OqB0A==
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
Subject: [PATCH v11 12/23] mm: Avoid zeroing CoCo shared allocations twice
Date: Wed,  2 Dec 2026 15:24:35 +0530
Message-ID: <20261202095446.2029567-13-aneesh.kumar@kernel.org>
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

cc_make_shared() now clears memory as part of the private-to-shared
transition. The subsequent memset() in alloc_cc_shared_node() therefore
clears the same allocation again.

Remove that memset() and leave __GFP_ZERO masked when memory encryption
is active. When encryption is inactive, set __GFP_ZERO so the page
allocator supplies zeroed memory.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 mm/cc_shared.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/mm/cc_shared.c b/mm/cc_shared.c
index e60e2269adb6..7f114ea68ae4 100644
--- a/mm/cc_shared.c
+++ b/mm/cc_shared.c
@@ -120,6 +120,9 @@ int cc_make_private(void *addr, size_t size)
  * allocation or free individual pages. Release the entire allocation with
  * free_cc_shared().
  *
+ * When memory encryption is active, making the allocation shared always
+ * zeroes it. Clear __GFP_ZERO before allocating to avoid zeroing it twice.
+ *
  * Must be called from sleepable context.
  * Return: The allocation's linear-map address, or NULL on failure.
  */
@@ -148,7 +151,10 @@ void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len)
 	 */
 	gfp &= ~(__GFP_HIGHMEM | __GFP_MOVABLE);
 	gfp |= __GFP_COMP;
-	gfp &= ~__GFP_ZERO;
+	if (encrypted)
+		gfp &= ~__GFP_ZERO;
+	else
+		gfp |= __GFP_ZERO;
 
 	if (nid == NUMA_NO_NODE)
 		page = alloc_pages(gfp, order);
@@ -171,7 +177,6 @@ void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len)
 		return NULL;
 	}
 
-	memset(addr, 0, size);
 	return addr;
 }
 EXPORT_SYMBOL_GPL(alloc_cc_shared_node);
-- 
2.43.0

