Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433337;
	b=p31GwGgLVdT69UOESo7mGvQOsrWG7bkd33QYNfAPW3tdFJsAfvs79jUW0PP/Ai3lPSPy
	 PQokbqYUSfOItFryeG7wcFLkixTKVcB/8Z1bgl3XswQrbJYn+7T09O4UiGUSsG2BAJqZ1
	 EgjU5uXxSfJa4Gd1RdbUPrAufCKQ3CI8ljeghoNi4c0pRleKEQyw4znrdOoWkSRWl/KLS
	 VmbmSIEQ6I55naiNy+Fy9mfCcdSHPb7rFqpws9pDgzakisdDnpqJyeMWX8adbQTZtpwnq
	 X9LiRM0DTFvgRdOBdkljF/NrqCX+5Bw6yHT2dYGWFhx/Qkqw+paGNGEtK+tJ1tjCR7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=55/0zVoebnNdGhbrqvryKFiccGiJCDEpL/SfWNKjvA4=;
	b=qs+IQGYy57vhprVNvtMGSo38v+RMOJ3PeHWAqoW67vfxQEfqJ7rAAJwzjbkIwN0LI65q
	 WqQQT8YkOZEGBwRKOi78fxiJ0363YYxgA4L/duTAz6Tod2N1uyy4HhZvX9ESxV1MT9f8T
	 3vP80sTbkPahE5nUJtgrCs0xg7ueEA1EK+Zt0M7O5MppZXs2LYMHneHkZN3i1jZL6McI2
	 H2J+3EzNkzZgk+lNOpmchTLk/+ZBhdmgBiBx9tWpl3d0LkwFl+W0+Cb6pEFlsPmNmG5yg
	 AU0z2OUiz0c/YIpeSIr8EqXOitMdbu7wGF8NYlSLn3fkzxvHCbQUg/FXjiSNs7E4cPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lFfXVtyZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348A5606A31D;
	Wed, 16 Dec 2026 15:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lFfXVtyZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870341F01565;
	Wed, 16 Dec 2026 15:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433337;
	bh=55/0zVoebnNdGhbrqvryKFiccGiJCDEpL/SfWNKjvA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lFfXVtyZrjmqnNPqCp0TQseCZrZZPI/Qwc9U1GPPSgfhb9zm1dXlQ6prMdlxRdj8g
	 0gZU0LYRVWW1p7wkVTLJMDCPDPCc6ObnUjLg0U5bLGyKJKeK7s3yoar1Wr4XtVlTG/
	 avfXcJcM4a+Kp3xxzd/NU8sfq9zqSAaWP4ujf1n0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	on Sim <tlatkdgus1@gmail.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0169/1124] media: videobuf2: Attach deduplicated DMA-buf using maximum plane length
Date: Wed, 16 Dec 2026 15:38:30 +0100
Message-ID: <20261216145346.794791100@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 29e539ee002e9..f017708e59068 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1430,6 +1430,8 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 		}
 
 		for (plane = 0; plane < vb->num_planes; ++plane) {
+			unsigned int max_length = planes[plane].length;
+
 			/*
 			 * This is an optimization to reduce dma_buf attachment/mapping.
 			 * When the same dma_buf is used for multiple planes, there is no need
@@ -1448,12 +1450,23 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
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



