Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440786;
	b=C5BSGX0RH5Vk+YiwVJovj23Y0L0tV+wzPCfqmyFdLcUIYx5h8ezaCNU0zC5G6uCXyp0b
	 7AW1eMFafMo0AxKGyjSdAlH9zJWfSi+zzBV5zTMDoaFKn3zUk4AZd/IcCzIhdGTMDU76f
	 GNILCWuIEO6QR9tcjGCuvHMj6hAee8tEX96Iuo+0QRVRAaBL7uDcyWJBdrn0yVlUUgUIW
	 QevqWjkQPtFzOJHbzR3z8xJ/2QayegP0LU2LdxsFJTduiSzf96FFoQErKi0vKJwULaXzR
	 BW3yTS3eUKtMv0Gn7/fRYToQ5tYi8IyeW956sSmJa94a1zZcVnNLacXOfPo6H74cVMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=APVzxoQGsSpOH7ce/qR5eaeX5o1HOjpGpiwTVf2wNF0=;
	b=0Liz+afPGccXyarrkkNBq8e2en8Nx/MBf4u23QpmIJuyqbOALRf0OTzio5m145O1eE82
	 75DQ2M8wQifAiQFUrk0DOqI54k40LlwJAXAp/iHd7ilV4LNnBTFdYO1wd/SGczciVfdZq
	 5jwoY/gg1BIe3pv7WDYpSCi2Y/0ttVOhdaezU44vHKtZ9iM8Q9fET8k6srxT4CStHehRt
	 15/lX8XjfJgrRILH09rO0Gxa0GEOULHKAmALjdw6H//gmF5uWJLadb2wGLjf0d282jB87
	 ijqh+QBHKFwuDWGwBHhVF4goQo6goNdTB/FTzdawXr3YtAX/Giihq88fzn3ORYqk0cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ewSapHam;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4549B606A32D;
	Wed, 16 Dec 2026 17:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ewSapHam
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542301F01565;
	Wed, 16 Dec 2026 17:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440785;
	bh=APVzxoQGsSpOH7ce/qR5eaeX5o1HOjpGpiwTVf2wNF0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ewSapHamExqPFS+2XZP7/wt6s4a4bj7UmoYuOgiCCiLxkOWUn/J2u1iQVYjm52f+t
	 pfT51Ok2zf5M+DIacDbzx5Es637fAGRhmT8GN3vUwDWcOFsQUptt48fkfESRjIpsJy
	 yoylj2+i736ysA+JbKfvG7eDuucuoRzf+OnAYsrs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	on Sim <tlatkdgus1@gmail.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 193/747] media: videobuf2: Attach deduplicated DMA-buf using maximum plane length
Date: Wed, 16 Dec 2026 15:44:23 +0100
Message-ID: <20261216145310.918215751@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Tomasz Figa <tfiga@chromium.org>

[ Upstream commit 975beab5e8945bfbfc0b824c210a19293f2fba1b ]

videobuf2 reuses DMA-buf attachments and mappings across planes that
share the same dma_buf and alloc_dev to avoid redundant attachments and
IOVA consumption when multiple planes reside at different offsets within
a single DMA-buf.

Currently, __prepare_dmabuf() passes planes[plane].length of the first
matching plane to attach_dmabuf() and skips attach_dmabuf() and
map_dmabuf() for subsequent planes sharing that dma_buf and alloc_dev.
If a later plane requires a length larger than the first plane, neither
attach_dmabuf() nor map_dmabuf() validates that the underlying DMA-buf
(or contiguous segment for dma-contig) is large enough to cover the
later plane, allowing out-of-bounds access when an undersized DMA-buf is
imported for multiple planes.

Simply restricting deduplication to planes with length <= the first
plane's length would defeat deduplication for the standard OUTPUT_MPLANE
single-DMA-buf layout where planes at increasing data_offset values
require strictly increasing plane lengths (data_offset + payload).

Fix this by computing max_length across all planes sharing the same
dma_buf and alloc_dev when attaching the first such plane, and passing
max_length to attach_dmabuf(). This validates dbuf->size >= max_length
(and contig_size >= max_length for vb2-dma-contig) once while preserving
a single attachment and IOVA mapping regardless of plane length
ordering.

Fixes: 03a979b74dc1 ("media: videobuf2-core: attach once if multiple planes share the same dbuf")
Reported-by: on Sim <tlatkdgus1@gmail.com>
Signed-off-by: Tomasz Figa <tfiga@chromium.org>
Message-ID: <20261111083102.1288423-2-tfiga@chromium.org>
Signed-off-by: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/media/common/videobuf2/videobuf2-core.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index bdf243d394572..0b2e1b28bfc94 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1436,6 +1436,8 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 		}
 
 		for (plane = 0; plane < vb->num_planes; ++plane) {
+			unsigned int max_length = planes[plane].length;
+
 			/*
 			 * This is an optimization to reduce dma_buf attachment/mapping.
 			 * When the same dma_buf is used for multiple planes, there is no need
@@ -1454,12 +1456,23 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 			if (vb->planes[plane].dbuf_duplicated)
 				continue;
 
+			/*
+			 * Find the maximum length among all planes sharing
+			 * this dma_buf and alloc_dev so that attach_dmabuf()
+			 * and map_dmabuf() validate the full required size.
+			 */
+			for (i = plane + 1; i < vb->num_planes; ++i) {
+				if (planes[i].dbuf == planes[plane].dbuf &&
+				    q->alloc_devs[i] == q->alloc_devs[plane])
+					max_length = max(max_length, planes[i].length);
+			}
+
 			/* Acquire each plane's memory */
 			mem_priv = call_ptr_memop(attach_dmabuf,
 						  vb,
 						  q->alloc_devs[plane] ? : q->dev,
 						  planes[plane].dbuf,
-						  planes[plane].length);
+						  max_length);
 			if (IS_ERR(mem_priv)) {
 				dprintk(q, 1, "failed to attach dmabuf\n");
 				ret = PTR_ERR(mem_priv);
-- 
2.53.0



