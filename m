Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915435;
	b=EiQTZYnNkdpIi4BzGdufzJpPU77CqayxL5mRWCrcf3sDNemspnBJxhLOZzG+EVCcfDCA
	 4FJjot4Wn04z2RtGyLOhZDu3dKMW72Wo0LOMgV3dW/VPAAmZxp6MT+DKqLmlzg0Sp9AVG
	 EIhNK25VkgFicS/hRYvUJz766tSM4PKsuzPgy5N4PtxbaoVnPsU/S0DgQ+K4SnZ/PlrcM
	 tlfxyDKFxEbKzVwNILvuTvJMIjcG8qmKY9z5dqM5pbNtTr0Kdi2VJ22Wyh4e8/o9ovpWJ
	 oyuakx0J2UpXjAj9Vw+UslZ2sg7CVq5dCsNS2lvMkmaLVRzFFMIcZfZNEyzrDFWYUYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8kNn3+v0KQVrxq1tsCtZunykxDijHDDR8Tbcv05dkLI=;
	b=wQegxzCAElv/4KqKrJ3AYBDwVdyPQ6pmYmaYZ13nNh/OvmG8sugvwTCy1ZtfjaT3RvSz
	 Vwng0za+aVQthloVR7Csq8324VrJI4dYMfU7svCdvshZvxFzcDy45lIaSh1OmUGJFUcc7
	 WwrAdrrw+5jT+lQ6sbPXbecthPBnZhrB/7fUE2F4cumOtIdV/H3uoAUzGt+avmJ2gd3Lj
	 l+i5/rB3qa/sE1Ye62q2hrIfi7wobIdxfIZD+3y+9q8/Ul7uqISDXw8QwNr9N8w9qX1x0
	 4wYRTp/MPBOy8EEj+tNKTchon8sjHxqCwZH4kljRkGWWi0N9NgSHCYks/F70Eq2ekdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CoNnhEFT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8D6606A31A;
	Thu, 10 Dec 2026 15:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CoNnhEFT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31DCA1F00936;
	Thu, 10 Dec 2026 15:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915435;
	bh=8kNn3+v0KQVrxq1tsCtZunykxDijHDDR8Tbcv05dkLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CoNnhEFTAnNeDV2OjNsjcG3BTwYOIliB82E7ceNG6xDuGA8wGjQywzKWkjNvaSxXG
	 m2icShJSdMorsV03T8v+hAlOovRkLS411yC3Lj8T3AV6LI0fd/b42Bvi+gpABPBHEY
	 nOUzTSYqEKEmDm3qcjLoqxrXuvddDLt68E9JM6nE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Giorgi Kobakhia <gkobakhi@asu.edu>,
	Michael Kelley <mhklinux@outlook.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 033/502] dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE
Date: Thu, 10 Dec 2026 14:33:01 +0100
Message-ID: <20261210134024.014868436@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit 5b4b87935bf9c6c81b603558c2e167fc27c22a1b ]

All other paths creating a swiotlb pool ensure that nslabs is a multiple
of IO_TLB_SEGSIZE, and the swiotlb code relies on that. Since commit
0b84e4f8b793 ("swiotlb: Add restricted DMA pool initialization") a
restricted pool can have an arbitrary size taken from the device tree.

If the pool size is not a multiple of IO_TLB_SEGSIZE, the last segment is
partial and swiotlb_release_slots() reads mem->slots[index + nslabs],
which is one past the end of the slots array when the freed buffer ends
at the end of the pool:

 BUG: KASAN: slab-out-of-bounds in swiotlb_release_slots
 Read of size 2

Round the pool size down to a multiple of IO_TLB_SEGSIZE, wasting a bit
of memory, and warn about it.

Reported-by: Giorgi Kobakhia <gkobakhi@asu.edu>
Closes: https://lore.kernel.org/all/20261026032007.1957949-1-gkobakhi@asu.edu/
Fixes: 0b84e4f8b793 ("swiotlb: Add restricted DMA pool initialization")
CC: stable@vger.kernel.org
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
Link: https://lore.kernel.org/r/20261103155016.1107958-1-m.szyprowski@samsung.com
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
[ sashal: Replaced kzalloc_obj(*mem) with kzalloc(sizeof(*mem), GFP_KERNEL) and adapted the set_memory_decrypted size change to the older call without the cc_shared/error handling. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/dma/swiotlb.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index c52ffa66eacd8..590032cf21e74 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -1746,6 +1746,19 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 	mem = rmem->priv;
 	if (!mem) {
 		struct io_tlb_pool *pool;
+		unsigned long aligned_nslabs = ALIGN_DOWN(nslabs, IO_TLB_SEGSIZE);
+
+		if (aligned_nslabs != nslabs) {
+			dev_warn(dev, "Restricted DMA pool size %zu is not a multiple of %lu, rounding down to %lu bytes\n",
+				 (size_t)rmem->size,
+				 (unsigned long)IO_TLB_SEGSIZE << IO_TLB_SHIFT,
+				 aligned_nslabs << IO_TLB_SHIFT);
+			nslabs = aligned_nslabs;
+		}
+		if (!nslabs) {
+			dev_err(dev, "Restricted DMA pool is too small\n");
+			return -EINVAL;
+		}
 
 		mem = kzalloc(sizeof(*mem), GFP_KERNEL);
 		if (!mem)
@@ -1767,7 +1780,7 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 		}
 
 		set_memory_decrypted((unsigned long)phys_to_virt(rmem->base),
-				     rmem->size >> PAGE_SHIFT);
+				     (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
 		swiotlb_init_io_tlb_pool(pool, rmem->base, phys_to_virt(rmem->base),
 					 nslabs,
 					 false, nareas);
-- 
2.53.0



