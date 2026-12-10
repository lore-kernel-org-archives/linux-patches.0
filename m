Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916829;
	b=uw4SzMJGf846rYOzeFvD6P4qO8vz0JrwPOBH4cbgD4A5TCWPZIzi3tPNqTBUdAMntfJy
	 IXjC7AAhiwL5am7FZC1pHejwWic70QqTP6M7EDrkRURO0kLzqLxsfcWF9brNvfbhJHXzS
	 F+7HzXwy8cYxgNTqR2DLN+UXo21LYRN/PSVeRkZvF3HG/aIaoYt7Wn8a+M87O9MY7SAys
	 v5Y+IPL0hSf7OjuReteJT5C3qDCVS9ARjYwZnacv1+lbXtZicrRg639lkFGkLPlltVgLl
	 7c6k+CmxlSlVcFduL87qFQu/Y1RYQV71v8RuQefsAYDCEEeR6jJ3qd7xMw8Q83kAECw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1g0KpLLpKEp3acE/NuoHw1D5HQydDfJ85oCrvxSIS5w=;
	b=4xrr8NJZQkTqh42bYkEjm0xjmXvhPaqTDXVVWgsnCXns+z5hs9jyhRu9/SIEovz3gpyz
	 B6RqZk/snRXo17u/qadnU91GkJe/k914dnKbEWN3IrgZyb6/iWYpptmHBWA0+dowxnn2b
	 KdUqmvfYOP0+zzqXAr/zQlHbeDRRgjhTASo2k9F1bR+fR8NtolGQqJFChGuILpwMa5OyA
	 Hab25wx1qSSPb+xkKavPWG986cfz6rYiE54YXj5+Z52QUDuwZm2AAskGPnVbzFCPPMRO/
	 udOUago72iwa0DJKFbECTwSZ5Af1UGFhvbKfPm7DX1FFj1BWmfuwITPjWKVQZx7RazQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zgQqEjFs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC20F606A325;
	Thu, 10 Dec 2026 15:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zgQqEjFs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099BA1F00936;
	Thu, 10 Dec 2026 15:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916829;
	bh=1g0KpLLpKEp3acE/NuoHw1D5HQydDfJ85oCrvxSIS5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zgQqEjFs8/BwHQCPD9b3Yn6V7aVSfKVpxyaU8j74RDNBzdLz9SpI0bg6pCS/3CxQO
	 zlGxcCxx5X0GRjl/vWUpVPpeLyIXQpE8BPIDaM8eZq1n5rEsVsS8diCUG9cpULNtDK
	 yXcQcuPLNaPRCuBr/hFfbrTcqxE8gpShalkpU2r4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Giorgi Kobakhia <gkobakhi@asu.edu>,
	Michael Kelley <mhklinux@outlook.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 015/443] dma: swiotlb: Round restricted DMA pool size down to IO_TLB_SEGSIZE
Date: Thu, 10 Dec 2026 14:33:38 +0100
Message-ID: <20261210134020.243756199@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Backported by rounding the pool to whole segments in the first-init branch, adapted to the older code that has no separate pool struct and a plain set_memory_decrypted() call without a return check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/dma/swiotlb.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 6df331909a3b5..28542069edf79 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -1069,6 +1069,20 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 	guard(mutex)(&rmem_swiotlb_mutex);
 	mem = rmem->priv;
 	if (!mem) {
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
+
 		mem = kzalloc(sizeof(*mem), GFP_KERNEL);
 		if (!mem)
 			return -ENOMEM;
@@ -1088,7 +1102,7 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 		}
 
 		set_memory_decrypted((unsigned long)phys_to_virt(rmem->base),
-				     rmem->size >> PAGE_SHIFT);
+				     (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
 		swiotlb_init_io_tlb_mem(mem, rmem->base, nslabs, SWIOTLB_FORCE,
 					false, nareas);
 		mem->for_alloc = true;
-- 
2.53.0



