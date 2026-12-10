Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912494;
	b=Ll/NiP18xl04Wco5Hqj+f1Q/vNiqrMZwgbgS1ZQxa9U10ENWMWqnnAJUidCGYOf6ruYX
	 m2Sc+f11LREsUGSA9219aJ7gPH9T6MT2Qk7w8PQ/zs3829sSBORlsOtW2GFVTXvgc/Q6o
	 WNCbBxNueJqK0B8qfEEoVngCXlrR70NIOh20tHdaJgL1xT9bEGYjzsrWAy9oNMj1eu7Fi
	 QnpNBH5CnBegF+EOZf/adyT9y5pNMH13EMe+faLzmQxYrChX9sTHt7ME9TcEewUnb6qdZ
	 GLJRe2QUFcQSVLbt3hPV7w/Rn5UIiN/2ng/OdC1SvfS2e3CQRNOj/ZapbLd+hjXx4Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p/QDxQa5lHGc4KQggrq7ywhY6Ba27QTdaOhALyK70nQ=;
	b=w45aOXk78M/4/19M6B7zZUS/ALYoVkii2vJUHGoquGs7iMRMO7/C6t2hkHr5ih8h9s+/
	 JD0XhNg4saAjeySw6hZYUJMwrwp5zRVdu1m/EWeCF/1+QURDoBMGMGdM3PCicl653F7pd
	 dlRhsjSLBhX+Ud8M9cKmxl7XuKaFRx5F3wrtABYym56/CauSUUYjNMiAQkIMXoQKco0zY
	 ZN02OFvJYM8EuVFacfamOZeoZoQ1dYu198XCcxKQksJgc1kZDizTGbhJE0ZVXb5HaSRdd
	 gaqHMm3SC4ZpxXGXhJC9pdfj4H+r/R1kOoiOP0MmKrEVCtFfkFGdwqZz2o2xl5woO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k8wZu5bN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248DD606A696;
	Thu, 10 Dec 2026 14:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k8wZu5bN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5741F00AC9;
	Thu, 10 Dec 2026 14:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912493;
	bh=p/QDxQa5lHGc4KQggrq7ywhY6Ba27QTdaOhALyK70nQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k8wZu5bNcyadcToc3RiYZ4VuqwRLq5og6b0UM/doF0ZO3uFVnob+IyHIA9fHrZ9wE
	 58NbUZt89t2SK0TzeGe9dlaQ+Youz4omYmxQS2RRzPq1X76tLdMOAezY1L5EXbtI3C
	 MY+U1AJ+US2sO9+YmmpnBbp7RDm1yLZ/AnH54f4U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zhangdongchuan <zhangdongchuan@eswincomputing.com>,
	Jason Wang <jasowang@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 334/588] virtio_ring: code cleanup in detach_buf_split
Date: Thu, 10 Dec 2026 14:36:46 +0100
Message-ID: <20261210134040.583481826@linuxfoundation.org>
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

From: zhangdongchuan@eswincomputing.com <zhangdongchuan@eswincomputing.com>

[ Upstream commit 4b7bf8d5503287ed3bd661207b9d061999ac494e ]

Since the return value of vring_unmap_one_split() is exactly
vq->split.desc_extra[i].next, 'i = vq->split.desc_extra[i].next' is
redundant. Assign vring_unmap_one_split() to i instead.

Since vq->split.desc_extra is assigned to extra, use extra[i].next
instead of vq->split.desc_extra[i].next to improve readability.

No change in functionality.

Signed-off-by: zhangdongchuan <zhangdongchuan@eswincomputing.com>
Acked-by: Jason Wang <jasowang@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-Id: <202511261140162936986@eswincomputing.com>
Stable-dep-of: e498eb93f961 ("virtio_ring: use shadow flags when detaching split descriptors")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/virtio/virtio_ring.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index 63cf2a837e658..d7ee1fe4847d0 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -764,13 +764,12 @@ static void detach_buf_split(struct vring_virtqueue *vq, unsigned int head,
 	i = head;
 
 	while (vq->split.vring.desc[i].flags & nextflag) {
-		vring_unmap_one_split(vq, &extra[i]);
-		i = vq->split.desc_extra[i].next;
+		i = vring_unmap_one_split(vq, &extra[i]);
 		vq->vq.num_free++;
 	}
 
 	vring_unmap_one_split(vq, &extra[i]);
-	vq->split.desc_extra[i].next = vq->free_head;
+	extra[i].next = vq->free_head;
 	vq->free_head = head;
 
 	/* Plus final descriptor */
-- 
2.53.0



