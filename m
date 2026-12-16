Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437973;
	b=yDUAR+g4wteOVKJ/aNzjX6qeNSa9HbdjXFwBIdNIDZMIQJQnldN/f1f6vLUjIOmqvH02
	 3hed8PMWwDfp+k8hu/yOTWlZfo7JQ0BwM2WIE1aX5XV2u91DXq1M5/BL2s2AHLImNQS9B
	 qmH/X++9eR862mYvZqMphJLA6niWeRDi5recPf6HTnWPSnaJOO6eTT7a9lqNmJJ5lC9CZ
	 JKgfvfKcIE6azZnVCrgqkKGMpBAr+nbrRIGKGQCJqG9M+h3a9t3DOm79tA8dZvPugvCWO
	 VKwigirxzYZ3Zrcj+Maj4OeknOsT+t7gjul1hkQzpm9Ikm7FytkMTo7tqz5AP4ZatNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FF9TLcRJSdusbXIwkjBfw0T/ZiSn9BHP6hM90hdvnDc=;
	b=x32BGE370u4SLmPX6vvo/8phpOBDdCby+IXpDk3EQaSe0eZXG2zCegJAoLylFK7CWW62
	 iyi/FXK32M3X+TlfzZO7lNHF0ASV8UlmA/eTowSG9VuIqltFelz4Z+zk31/6jHZwyYQoR
	 o1dZGF3DNO4ryTLiQSbfJadEVXelFmSZXHmtim1AMd0fl88dPQ1A6dxrLf0/9L0osntib
	 g250pkMHS1OQoZ1zpONYZ5c6r3VM0gGjhMQtY55RukMQo/TlIyk3lajPBaPnJOQje1ior
	 f3p7ktNwPDwU3aXov2AVJpk7hLML21bWWB3HsdEuzThh/wH++cSZoYVT3cr9ZjqRFTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LhZQIPVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E77E606A320;
	Wed, 16 Dec 2026 16:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LhZQIPVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7485F1F01562;
	Wed, 16 Dec 2026 16:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437973;
	bh=FF9TLcRJSdusbXIwkjBfw0T/ZiSn9BHP6hM90hdvnDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LhZQIPVY8s1ZKWtmrYCkRQWbJmzkqd6D2KO6/ItOO3nhm6Q+Q3N9SMwuIm2w8ry2p
	 YPvLcrpvVpEhvca/b9B4QI1Ajm8X70DdcEYX5HSDENXeG+xH1dUB74tJDRljRUu1oz
	 NJTTz6exCAaqZdg52Z5cMK4XRIzZgqsNRKA+Evyc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	on Sim <tlatkdgus1@gmail.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 175/986] media: videobuf2: Attach deduplicated DMA-buf using maximum plane length
Date: Wed, 16 Dec 2026 15:40:34 +0100
Message-ID: <20261216145333.720090721@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 36b16f2db6836..635e727017d18 100644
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



