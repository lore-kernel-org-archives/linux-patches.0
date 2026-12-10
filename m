Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916139;
	b=s2MPKfvSsPjBYTsWdcGtopEW4WNJ/qWtqbvaW0GIUsPgn0HBVy1Kw5hX77/ADnmuAEPF
	 KvLMMr8ZalaMe96HgGyJuJGAA8n49AH4UKJD/0tpfTcwn2H1Hn6kNLgifi6wWL9cUrwBH
	 Hrf6Fm+stik2d8/veSOmIVAAS4CX/F9UTioqxE+XOkHffYEA+XY70v+hobbMqVWAaS/e7
	 Le9lAWgVaIEo7VPUE3Ez/+cEFwsIIlRRwPSGCSNDtmg++/3WPitT8R+cplGzn+dwWrimN
	 IHMvb3FutGizxPWoYTnHuPoAoM5RtLX9FHG4iKRJYisIDyfcvzGqQe+jBeR2nbDDEsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DZ4oZO4TCLkdPKIOfeQUcvwfwGW630Dg14BK7SI33bo=;
	b=NTeAbBOffpfUWtXpca/leVkQoxekYtk3Q8K9FaxBzQpHc7+pguZX4MOvRFXOd3/4b4mB
	 SZlGL5eudAIigBoTqmUxwtf+tfSKlckBqS6nt0LwHTYTYiSeRZ/zto91XzJ8AKfx86Vek
	 6cJaQAX5DR7WlJhW0F//O7bqbw/b5cyXGB24ESH48HHYxb4T9NZA8GN77IB/mlHPdZVNL
	 AoMw+TxpOSHCFO/FgIeHZjR+h5VDV56rRSH8F8YFugvG1vEJGgaWhM2vcwP8epkbf1yxG
	 PrMsailSNGq0+q3Ya9KSu6cXaCDcn9kDu4MeRl4LEO2xmcKFABpHlpyVitvzxaLxHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Axt1IyJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06D7606A329;
	Thu, 10 Dec 2026 15:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Axt1IyJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031031F00A04;
	Thu, 10 Dec 2026 15:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916139;
	bh=DZ4oZO4TCLkdPKIOfeQUcvwfwGW630Dg14BK7SI33bo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Axt1IyJdxfywsbyDlqP0zs1m30cTM0vXYrf4FsQMKmChB4vjBkfS16jMv85nkRYRt
	 DCZEgblvSD/kn1itrIxcKbOj8FspMbb0r6OnNM67VFbDtLU589yCYkduI+3OBvZzeu
	 VMiGu6rkVeyk1zVQm++gml8d7OTlhRzgkmmlKsi8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Michael S. Tsirkin" <mst@redhat.com>,
	sungbyeongchan <tjdqudcks0424@naver.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 267/502] virtio_ring: use shadow flags when detaching split descriptors
Date: Thu, 10 Dec 2026 14:36:55 +0100
Message-ID: <20261210134030.276512858@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Cleared the shadow NEXT bit on every direct chain’s tail at enqueue so the existing detach_buf_split() walk can rely on it even when DMA unmapping is disabled. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/virtio/virtio_ring.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index 2d189b1d12032..035e39c035a3e 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -643,7 +643,7 @@ static inline int virtqueue_add_split(struct virtqueue *_vq,
 	}
 	/* Last one doesn't continue. */
 	desc[prev].flags &= cpu_to_virtio16(_vq->vdev, ~VRING_DESC_F_NEXT);
-	if (!indirect && vq->do_unmap)
+	if (!indirect)
 		vq->split.desc_extra[prev & (vq->split.vring.num - 1)].flags &=
 			~VRING_DESC_F_NEXT;
 
@@ -766,7 +766,6 @@ static void detach_buf_split(struct vring_virtqueue *vq, unsigned int head,
 			     void **ctx)
 {
 	unsigned int i, j;
-	__virtio16 nextflag = cpu_to_virtio16(vq->vq.vdev, VRING_DESC_F_NEXT);
 
 	/* Clear data ptr. */
 	vq->split.desc_state[head].data = NULL;
@@ -774,7 +773,7 @@ static void detach_buf_split(struct vring_virtqueue *vq, unsigned int head,
 	/* Put back on free list: unmap first-level descriptors and find end */
 	i = head;
 
-	while (vq->split.vring.desc[i].flags & nextflag) {
+	while (vq->split.desc_extra[i].flags & VRING_DESC_F_NEXT) {
 		vring_unmap_one_split(vq, i);
 		i = vq->split.desc_extra[i].next;
 		vq->vq.num_free++;
-- 
2.53.0



