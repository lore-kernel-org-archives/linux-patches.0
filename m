Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440789;
	b=0mt9tkIoYKlNZfIkQ0i2wVGZn8XocjEFEG6dFMP1jiAPPFmM4hemez6Nkur4fxTcavMl
	 Du7w+V1k+qjlT97Yw8e5otQZXpuz6t1xYq1SmLXPNoBGmoaqR2NO0E5H/L0UWGL4yTAUu
	 kMNCqh+v1u3PCMiVH5AuJqLNFLl5bj21G1sL+isVyPIuHriqjEmFhdXW0wEvu2Kvrcraw
	 eqGZ2kxmewhL8o3Xl3oIzA4PuPU9UJ8d3C81DKdw0lyq9WKCks1dO0Ma6SyyFfppqu8AG
	 Cw40Eq+xzgpZxz03StikgCu/KDgD+PEx1735yHL83iuvAHypIzicdKu/gzTS37n5whA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iqLgO9QURzrHLCBWVhblM23O1hiGBjalbu1fFHzLz3E=;
	b=Swp/+gEUG0y+w+rn5xERiHcR83JK1Z7guVAgPoPqf0fjhVtinfhMjAVnEOcNidhkbDz8
	 UNJBwM6JMKSwFk4HuoMPUHTx33okguY/EgFyYDVDIHYF0SdbHvWrm6S7+nUr6XIG/G9iL
	 8C3c2k1cXDy6OXXjvRN3N5e1Ges8Lh4eKD0y7X726KwEVhC/Uy5qRcZSp7AvgLIqXDxrx
	 Gn5E72lBXxZCn9TlCSlZYEP+Y4NIMjDw02Y6OluFR3lrGlkUxvGRdwbhERFQkQ3wLqe1t
	 RWgDcA71tzOjD3WT9Kh5aXjLWlVlav8/pAlKryb/j3fpnGEA/GqrPfQz/YuJazBsWtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lYu5w/Xb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1C4606A31D;
	Wed, 16 Dec 2026 17:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lYu5w/Xb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A2D51F01562;
	Wed, 16 Dec 2026 17:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440788;
	bh=iqLgO9QURzrHLCBWVhblM23O1hiGBjalbu1fFHzLz3E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lYu5w/XbL993EtKbQkHi8h6UnFLWgj8vbOSk4Ka6QqQ0+n0gmgGzMdvPTZrad0pYp
	 U93ijIhxMK6XQUUwvTz4XA5zjONTCU6TxlgT1DJaKyh4nT8LHG8SlpM5u9gLRZWfbW
	 aASq3OVQ9j4OqtyA8GmHV2krOpaVNHdCj1h9ltd4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tomasz Figa <tfiga@chromium.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 194/747] media: videobuf2: Fix dma_buf reference leak on __prepare_dmabuf() error path
Date: Wed, 16 Dec 2026 15:44:24 +0100
Message-ID: <20261216145310.946976329@linuxfoundation.org>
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
index 0b2e1b28bfc94..6e6998abdddf0 100644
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



