Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913786;
	b=p0he3AkbfLEz7UFS9pWKz4u84IA9CimllDNNjglxwn8T03en1Y4h1lth+4e1E/620zyT
	 lZRITImjr9Tm7RP4IPyH0OlJKVFhgyL+2Z3MUogHioiAPxIy1uA5DbcQIc0dZpaNa6g4W
	 /JErEKEYxgfQIuoLiHrbh7jDaPaSd19N9l+j6Ra/tyZKaX26UNOQ4UzM6n9qJk5ymMCI3
	 GwYNeTrF1kmUhJVNY2bQWlcxdnXLiCqA40IUrUuP/kXOyYC9TqauFOUPCA6ogkM0Cxg/T
	 2y9Zb5obXh1EjUvh3R4L8urqju+9JZku1qUM2bg5gPoeC1znSSUdeE9jqT3eedo0G2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0b6gsCQDmsER0rZsFa4qMnHqb1bIsOfegp+UsrlPyDo=;
	b=sRPky9zUlEiKkyAMVO5CTT2XfQhyaIz0Q/CCMU5du3jFKWks6Brw+nLysNAoc/ZZYnNu
	 9K8S7DQdhSl3m4ONZd+R7ltntstADHeK1O69WbZue2EJB0pCrnsb17F9+5sJIAkNRulRN
	 ZgD1K+uHPns5nivFYGUGiRWvMwpOLU6RmOhhjCIZO7sW0qKgtXpIsSDxaTqlBXpJcMHWZ
	 f6qz5BPhT7X5WDHWdyX/ptSABgD/jyjAhscpRuel9CkZzFytA0XZ/2zRAMLyMvK3lLEqQ
	 uHxG5L36Yh9iBavW2VTh3SxhwQg4eYk3ZSJYD9tkINOX5rvwXKH5iH24Fh2vTUfItDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="IOo5L/jm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D16606A327;
	Thu, 10 Dec 2026 14:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IOo5L/jm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5A71F00A07;
	Thu, 10 Dec 2026 14:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913786;
	bh=0b6gsCQDmsER0rZsFa4qMnHqb1bIsOfegp+UsrlPyDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IOo5L/jmb0sAucyZO5sCKJ48eTDLeIw1LQt48PabhCRX5w2ssP76eKDzVfgrP1G4r
	 HVoRqIyUAIHXAGE6TBgsmR6po9sc3AJc5xrIMEzaWFu0DMJa72r4EQmZCJUwJ44Mxd
	 hwt209Z1DgqcYrW5KN6EPQupmYGgJ3VIG9cEuQ30=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Giorgi Kobakhia <gkobakhi@asu.edu>,
	Michael Kelley <mhklinux@outlook.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 035/592] dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE
Date: Thu, 10 Dec 2026 14:31:46 +0100
Message-ID: <20261210134033.214253782@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: adapted to older tree: kzalloc(sizeof(*mem), GFP_KERNEL) instead of kzalloc_obj, and the size fix applied to the plain set_memory_decrypted() call (no cc_shared/ret error handling). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/dma/swiotlb.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index c0cc95297222b..58eba9f70b0f6 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -1849,6 +1849,19 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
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
@@ -1870,7 +1883,7 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 		}
 
 		set_memory_decrypted((unsigned long)phys_to_virt(rmem->base),
-				     rmem->size >> PAGE_SHIFT);
+				     (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
 		swiotlb_init_io_tlb_pool(pool, rmem->base, phys_to_virt(rmem->base),
 					 nslabs,
 					 false, nareas);
-- 
2.53.0



