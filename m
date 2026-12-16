Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437975;
	b=RPeepV/w/E41/GcMssuer9Z4h7ELN2fWL5MSm0tEVdhL8vuD1Q54h8itcfn6x1F7f6rU
	 PffmhBM7USwz9+MJH8CHqy4nydIFdV+FFbpjS1Klnu8sVhF87BNIQg0M2QcPy/MQDiSu6
	 DbYs0HdFKQ4mUzsj1w8tcjeVan3ubBojWOqnTCkbVgOfK/jiueW7TcgZmJ8Fc0IWsd92A
	 32dJTen0MhuFQiKTz979aHqlVjfhva/clBYgMJR/vsN1+yPL1f+OTdjEZo0hZLOh4sO/M
	 EEdRKABsHG0hFSGNgF2sjt3qIs0L1a15O7b6kUf/ChwN+emEVnhNLh90ts/c2q0RE5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TG8eFrouIMz4mbbcvd5STQwKHw1RbQRYTFSyndD3w8g=;
	b=drvoymgIp3GcEN2SLf6tFED6QN0mcOjGsAgIwnBXrp3vJ+XhGDdFA3mAyXwwmijnnJqe
	 0kgZIbXQg8eK9mN8MhX2GkoNELRLfQGiD97mSrp8Kf9RvItCI/RfUiWsABZERYZwYCS8r
	 SG61luT7B3hlUEeRSRuxcK1C6lMkoNHJMbLOZyaavn3vux+ScGWpBUJje3zmjwo2QKsK8
	 IY/Exjtg/G5EmPG79tutrwYvmUyAAIrxIOA4F+9RAfXprQPch0NBCu16+5CfhZX50cBuI
	 FzX8H/rG9BT+a0kL5jrd5LVO/Yl7yUhVOtdBOAeRagjKdQD95hWNvyjmKajkmJ+GnLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dyRqWy5z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCD2606A31D;
	Wed, 16 Dec 2026 16:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dyRqWy5z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308B91F01565;
	Wed, 16 Dec 2026 16:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437975;
	bh=TG8eFrouIMz4mbbcvd5STQwKHw1RbQRYTFSyndD3w8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dyRqWy5zWOyX8ibcyLboNcKbYknADME3aEfErOzoYgladVc0lFpdfit9R7a4Ji/u5
	 RN+JtVu9JVORiyDrHioJq3pUwAsHebc0I9gFQgp1xVcF2EJSOJTcOu4WJiLrTbYFyS
	 PWnH5RebFY/tY02UVkjE+cMhVSJa390B49F2LARw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tomasz Figa <tfiga@chromium.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 176/986] media: videobuf2: Fix dma_buf reference leak on __prepare_dmabuf() error path
Date: Wed, 16 Dec 2026 15:40:35 +0100
Message-ID: <20261216145333.743088760@linuxfoundation.org>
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

[ Upstream commit 53cd6d2839785e258b207927de350c82f28a8a51 ]

In __prepare_dmabuf(), the initial validation loop calls dma_buf_get()
for every plane and stores the references in the local planes[] array.
When reacquired is true, ownership of each plane's dma_buf reference is
transferred to vb->planes[] only after either deduplicating an existing
attachment or succeeding in attach_dmabuf().

However, if attach_dmabuf() or map_dmabuf() fails, execution jumps to
err_put_vb2_buf, bypassing err_put_planes. Because
__vb2_plane_dmabuf_put() skips any plane with a NULL mem_priv, the
dma_buf references held in planes[] for the failing plane (when
attach_dmabuf() fails) and all subsequent unacquired planes are never
released.

Clear planes[plane].dbuf once ownership transfers to vb->planes[plane]
and jump to err_put_planes on attach_dmabuf() and map_dmabuf() failures
so all remaining unacquired dma_buf references are released.

Fixes: 95af7c00f35b ("media: videobuf2-core: release all planes first in __prepare_dmabuf()")
Signed-off-by: Tomasz Figa <tfiga@chromium.org>
Message-ID: <20261111083102.1288423-3-tfiga@chromium.org>
Signed-off-by: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/media/common/videobuf2/videobuf2-core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index 635e727017d18..b8b87a8fdee6a 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1449,6 +1449,8 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 					vb->planes[plane].dbuf_duplicated = true;
 					vb->planes[plane].dbuf = vb->planes[i].dbuf;
 					vb->planes[plane].mem_priv = vb->planes[i].mem_priv;
+					/* Reference transferred to vb->planes[plane] */
+					planes[plane].dbuf = NULL;
 					break;
 				}
 			}
@@ -1476,11 +1478,13 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 			if (IS_ERR(mem_priv)) {
 				dprintk(q, 1, "failed to attach dmabuf\n");
 				ret = PTR_ERR(mem_priv);
-				goto err_put_vb2_buf;
+				goto err_put_planes;
 			}
 
 			vb->planes[plane].dbuf = planes[plane].dbuf;
 			vb->planes[plane].mem_priv = mem_priv;
+			/* Reference transferred to vb->planes[plane] */
+			planes[plane].dbuf = NULL;
 
 			/*
 			 * This pins the buffer(s) with dma_buf_map_attachment()). It's done
@@ -1491,7 +1495,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 			if (ret) {
 				dprintk(q, 1, "failed to map dmabuf for plane %d\n",
 					plane);
-				goto err_put_vb2_buf;
+				goto err_put_planes;
 			}
 			vb->planes[plane].dbuf_mapped = 1;
 		}
-- 
2.53.0



