Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913394;
	b=YkQ9p/Ctbrp/wCwTxIhDF5zQn6HZY55BYSdQH+1PFMraeB3II7QojFaRNeU9ibhUKqIM
	 PpF7pTOzpajSH3ExI7FLKzP8xY32OKHhwYIzs6PoC4tE1xC+2yP/nrheerHr/Ah9o2wM2
	 JHHgrzVc+uLluqsUAAMk/2+eTxNX30RniDLSbTcMM2KDbqalzcEGSPzsIdMgbssWGZz+0
	 EQ2ZsSBA2GqlxsdCqPWHUlXI0ClUOCC9UhU+XH5hFgICFhEVx5+A52Ly6EXz8JaDDHLzL
	 fo2gYjbCha/72/gEJwPdulG3m7rReqUWldF6vnmnkfbjJ90fepUjUrGDCTCypnkw2dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nc46wI+t4xy2oMvL27uXACvkThMQ8PeI3f/uDuYZoKk=;
	b=bGSxFf73KASFowMMts2Sg3aM1sjTA56M7dj92qMBAdl8QXVWEJr2TcmIHLCMPimDEgR5
	 7uJlkM5hCc5NfLrLPZsQ5CslWoyHlX1Xlme67xXPn5DHb6HdHHtk5khyIjnH/MjnzKstX
	 CcYckXMZ9LvXcr8+tGg0oGcHP+yjUeuKoOq1DmefqhATM5ujSec0fSt2p6pqIqNXeR8+1
	 bPtQo6EE2E6CeGX9LLLtzeg2Y52ANrW5ppFxBjzROJ2Ci+vAfb3CPUqb2Kdl0H5XgWWZm
	 tJXPAPYdS3OzRKYcxDj9A0qPtDLRX9pVGGsQaet8Ag7uPcPJCNcySEaA1G6sX23qe/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wo08ZQV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E915606A31A;
	Thu, 10 Dec 2026 14:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wo08ZQV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBE8F1F0092B;
	Thu, 10 Dec 2026 14:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913394;
	bh=nc46wI+t4xy2oMvL27uXACvkThMQ8PeI3f/uDuYZoKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wo08ZQV3ZW0wiAZE/foZBN+0lNzn1rxzP71q/IhP7p8BnlMdl3trWCBU6WBasIIM1
	 kiWtp+0miSECByoyPi6IVFss49wZHbhIKpUR4OU3/pht6pSd6MrKJLs5/TSYvjtO19
	 ikFu8GinvlR0N1cgzMxeYiRLPif6Ux+nIHXOVAL0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seohyeon Maeng <bioloidgp@gmail.com>,
	minki@morningstarsec.dev,
	Jason Wang <jasowangio@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 432/588] vhost: split out-of-order used ring batches at every wrap
Date: Thu, 10 Dec 2026 14:38:24 +0100
Message-ID: <20261210134042.925387302@linuxfoundation.org>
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

From: Michael S. Tsirkin <mst@redhat.com>

[ Upstream commit 5570a998b884c988dbe105430d7e2d8e9411e37e ]

When a completion batch larger than the remaining space in the used
ring is added without VIRTIO_F_IN_ORDER, vhost_add_used_n_ooo() splits
it at the ring boundary only once. vhost-net can batch up to
VHOST_NET_BATCH TX completions, so with a queue smaller than half the
batch the tail of the second chunk runs past the end of the used ring
and into whatever follows it in the vhost owner's address space: with
a 32 entry queue, last_used_idx % 32 == 3 and a 64 entry batch, three
used entries are written past the ring.

To fix, keep splitting the remaining batch at each wrap until it is
exhausted.

Cc: stable@vger.kernel.org
Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
Cc: minki@morningstarsec.dev
Fixes: 2b3b35eb989 ("vhost_net: batch used ring update in rx")
Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
Cc: Jason Wang <jasowangio@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/vhost.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index ae2ac36ce3d7d..da64eafa88887 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3110,18 +3110,21 @@ static int vhost_add_used_n_ooo(struct vhost_virtqueue *vq,
 				struct vring_used_elem *heads,
 				unsigned count)
 {
-	int start, n, r;
+	unsigned int n;
+	int r;
 
-	start = vq->last_used_idx & (vq->num - 1);
-	n = vq->num - start;
-	if (n < count) {
+	do {
+		unsigned int start = vq->last_used_idx & (vq->num - 1);
+
+		n = min(vq->num - start, count);
 		r = __vhost_add_used_n(vq, heads, n);
 		if (r < 0)
 			return r;
 		heads += n;
 		count -= n;
-	}
-	return __vhost_add_used_n(vq, heads, count);
+	} while (count);
+
+	return 0;
 }
 
 static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
-- 
2.53.0



