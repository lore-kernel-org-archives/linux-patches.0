Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433340;
	b=SyhUlx9OfCpyB0ZAzdq1gTiyU4yWJVWnD41RL20wLeC3HEIoetgHnr6aB2QcJOLEXGGr
	 vJxXR3+UOnU8gDj+i/iJE59qyypjajR1lJ0cxdXxCf7LyLpE5d/exNLzvUcbNY/WCl/+8
	 EhvDvGUxbrefNngw8pcQO2dv/w/VYh6reU38zhtS0RAHTCOKUkJidxsGeUxGyMndE0vGo
	 Uj1PRCZXuH2aOmcbJA6XMOnlUDFa9l46XCY5+B8Ufv4v6KxPk+C7zw3kop9uVKYEgwozv
	 3rd5yong6r3L5RfnBbaRbae5ZqdBUYpyX7TdZk6SEWDewHYm/iEhTreC0XmY0+QdFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aFWsFJsqVorOcKQ354nR0JbHSSBeMfraRvefksmBR3w=;
	b=nb2eG9tYS2ocaweNw5O8R2iSEI5APcU5/72o4Kx1wolrRWva8Enz6gx28mAi2RI/qplw
	 kKgmqKLsVw7ZO4ekm+78Der144mciA3VRe3/LGgTyk6ukzsHojB8RTL1z8ZLlLZpeEaq3
	 Pz3bdrg5IFUATTZSG85lSq2tnrZC3WZVXZDS1gPalj19AbheDHOHRwEJODuwkBlVoisY0
	 Ec7HgKoUBfeWJO3InKg6Y4Hb9Ae3/C7OAJgGLOJ90oYoXKf+bGFLOSGISMJSqeIDTtSuM
	 vYdsObN8TAkDj+8SakG8i91mo20cRwYKNlVtBLuZh16odcfb4KGOYCwVdN60AQbm2qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1m37ij33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207DA606A320;
	Wed, 16 Dec 2026 15:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1m37ij33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E021F00936;
	Wed, 16 Dec 2026 15:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433339;
	bh=aFWsFJsqVorOcKQ354nR0JbHSSBeMfraRvefksmBR3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1m37ij33WaLRLsecjGGIAlvZKrmI2rGL0K4/An1r0/r0nSIj2JFSVUWIF9puX1DNf
	 oI8rUl5KvQlK0BJOTV2jiAHkegOu3y6benKHxt1VR2fzm0w9ZvwjOsA6ACjG5ZXyEl
	 /GypOXt2nl8w8jYmXjnXpywmAH/dsFvfWeteJ9Tg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tomasz Figa <tfiga@chromium.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0170/1124] media: videobuf2: Fix dma_buf reference leak on __prepare_dmabuf() error path
Date: Wed, 16 Dec 2026 15:38:31 +0100
Message-ID: <20261216145346.818808847@linuxfoundation.org>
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
index f017708e59068..eeafa4120a762 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1443,6 +1443,8 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
 					vb->planes[plane].dbuf_duplicated = true;
 					vb->planes[plane].dbuf = vb->planes[i].dbuf;
 					vb->planes[plane].mem_priv = vb->planes[i].mem_priv;
+					/* Reference transferred to vb->planes[plane] */
+					planes[plane].dbuf = NULL;
 					break;
 				}
 			}
@@ -1470,11 +1472,13 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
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
@@ -1485,7 +1489,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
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



