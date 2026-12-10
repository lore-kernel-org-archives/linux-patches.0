Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912499;
	b=ezmA0vHPmwTOuEiYzZGFcQQQzprywx0up5oEklpkYhXEDTqhNr0xvpNXsuXR5cD6Ykh2
	 da6NzfXnqWRatdgZdm1SWM7tm3hMuIGgjEl26bjYOtrTfbC7r1RAv+Da/g7jmQkW/2nvC
	 ds2aKlt16YUK5vLaq7S4SIiSpbONe55p5w+WlYRUslpo4VqAYU9+NI7a0lMNDQ2NXENla
	 AQfD90F+rt6HJN0vy4ze4CPpZThfQrGWEtNgGf0uGsFitDIlSnmHVf6eQMRD3xBFhdKZC
	 D0LD1cgiBkqY/rC1DLhGYFQogLpgQ2Mzz4C2kn5rmcvIDX4LV9OLOsNDR59oL//rIUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uu1bhjPUMBmW29dMPL7t1zVFDL4mQnduZ17J8Tb89PA=;
	b=yn/6/felae2XVDDLysOECbO5tSst13WVVLjQnYDWmm4bSDQAlMNZl6qxOz1oYa0ohn+K
	 DSeJ0kiz805zTmX3XXyxoBOG7L14irpProW+rUwsmdA/WSj/Q/chohLKWX3HsmhyThqIn
	 t850Azmf6yxJ7t67XWJtBLl2loaTU2BgXb+P4mmvdhPXdaE3cSpr1E0Yx2vShuQyicCo/
	 59IIBC428nHcxRHKVwdffNWiPH8MySP13UDEfenGkjS/r/AGnCEbH3n9C7Ht7tVnhmR91
	 mbCQtqAqRUvkVbe8iZdW2utQYbABFzeqH5W00fggPowHsQDINl59HPWaeCrkbh6RujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUbv52g0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E84C606A696;
	Thu, 10 Dec 2026 14:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUbv52g0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE27B1F00AD8;
	Thu, 10 Dec 2026 14:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912499;
	bh=uu1bhjPUMBmW29dMPL7t1zVFDL4mQnduZ17J8Tb89PA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sUbv52g0dD3bWqF1laf/bwNGCLwN46PENGltgjHb6yAaz3yy3qsdJqA08RhOBRYKu
	 5gD8serxUTpwisdmTKRnRzsEMj4kq91cHOH29bEIbp/X5mxAQVaLdMkOKtDwcAUnN7
	 u8pvTA7ixKrBzWbXjrtFgbEsLs+Awxi5KoFiKnyk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	sungbyeongchan <tjdqudcks0424@naver.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 336/588] virtio_ring: use shadow flags when detaching split descriptors
Date: Thu, 10 Dec 2026 14:36:48 +0100
Message-ID: <20261210134040.633329701@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: sungbyeongchan <tjdqudcks0424@naver.com>

[ Upstream commit e498eb93f961db1a1dfdabd373500f0d4019c9a4 ]

Split virtqueues save descriptor flags and next indexes in desc_extra
before publishing descriptors to the device. The detach path uses the
shadow next index, but decides whether to continue by rereading the NEXT
flag from the shared descriptor.

Use the shadow flags for the continuation decision as well. This keeps
all detach metadata in the same driver-owned snapshot and avoids an
unnecessary shared-ring read.

Fixes: 72b5e8958738 ("virtio-ring: store DMA metadata in desc_extra for split virtqueue")
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
Signed-off-by: sungbyeongchan <tjdqudcks0424@naver.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261008050423.32221-1-tjdqudcks0424@naver.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/virtio/virtio_ring.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index 22eba36a1c6d1..646a5023cbcf8 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -783,7 +783,6 @@ static void detach_buf_split(struct vring_virtqueue *vq, unsigned int head,
 {
 	struct vring_desc_extra *extra;
 	unsigned int i;
-	__virtio16 nextflag = cpu_to_virtio16(vq->vq.vdev, VRING_DESC_F_NEXT);
 
 	/* Clear data ptr. */
 	vq->split.desc_state[head].data = NULL;
@@ -793,7 +792,7 @@ static void detach_buf_split(struct vring_virtqueue *vq, unsigned int head,
 	/* Put back on free list: unmap first-level descriptors and find end */
 	i = head;
 
-	while (vq->split.vring.desc[i].flags & nextflag) {
+	while (extra[i].flags & VRING_DESC_F_NEXT) {
 		i = vring_unmap_one_split(vq, &extra[i]);
 		vq->vq.num_free++;
 	}
-- 
2.53.0



