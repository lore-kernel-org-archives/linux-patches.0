Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445563;
	b=WZ0T89CLFs4kKTUBEqIy0WRFGfhXACAB63iRHobK10Lv8QZ5DcVNJS7+SBZWI1D9+p37
	 kvVUYYPt9r/dBuICN1gtro61b/eXyN1z4BGSGpAxhpIQcAqm5BJ5sibBQgo6talz2mtrj
	 PrF9zMLoKJRZJ/TVM0AoyDhVWnjs/f0nsKlgVgEppzneINPRT6GaGKEWIoVsv3hz3Syuv
	 Jr/w+AirvMGj0k/JSao039oI1T++a0d/44KDbMk9pDnU1nyzeyv0Z4VHf5YNFVuotNYYH
	 sr0W0WIF2HqmIxFoDqMk4GqK5OYRVmnV5qSGiGjHlW8dOU8Zr/HsImCj0rUH7qgZKVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YboiwwzY5iqqh3J6hflK7b22NeBp2a80eZiPctIx2uQ=;
	b=d3Tvd/8JCmVefTAvSx6cSlAckFwY65ApuKq570wqlicvmeInz94oqO12JKrUr71iszf/
	 6cqHzLmV13vwJVsnTG5B9YFWWWfJdlb4+ECitBGsinLRDI61QN713o0w8WYcNUzH6vCnG
	 17ihtCB8eH50dFDOaA0taRlN63wyuAippYlRUF0ICowOfrpbyQOQZAjnzBKQxgk4W7W6q
	 uq/epyaZNFYncetaMTXHizIhpZsZIxgXXDS4dc9QpRH3f1yg1OQY6RDmlZ06odNys7TVF
	 D2QZrYs37RTd8EooaZkIgrFVaNWvFFwEZn/hc1Typ4GILepmRkq0AiGu4E/mqWEABBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e5SXEqGC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351C8606A320;
	Wed, 16 Dec 2026 18:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e5SXEqGC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B39CE1F01562;
	Wed, 16 Dec 2026 18:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445563;
	bh=YboiwwzY5iqqh3J6hflK7b22NeBp2a80eZiPctIx2uQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e5SXEqGCm7ETymJRfye7B95CUJc/YZzYiFIK/bUfzdaowo1QIq5jr9U7rXSZSDdyx
	 GYHYJCpPnALe+439tgCSjjODhWyd4Dgnyga5enMiL2pZb+UBxSxMjqSoQ005m6czqd
	 irEeDRbtopaKPWSNgWACJ/kTWZyYBqnTNS2yspG0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 506/540] nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
Date: Wed, 16 Dec 2026 15:52:43 +0100
Message-ID: <20261216145300.197221865@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Guixin Liu <kanie@linux.alibaba.com>

commit 02b9aa085f50f0a97d3e52a45a2eea86fbb79be2 upstream.

Commit b71cbcf7d170e ("nvme-fc: don't hold rport lock when putting ctrl")
dropped the rport lock inside the loop to put the reference of a
non-matching controller, because nvme_fc_ctrl_free() takes the rport
lock to unlink the controller. But no iterator is sound across that
drop: with list_for_each_entry_safe() the prefetched next entry can be
freed in the window, and with a plain iterator the loop's own
nvme_fc_ctrl_put() can be the final reference, freeing the current
entry before the iterator reads its ->next pointer.

The reference dance is unnecessary in the first place. An entry cannot
leave ctrl_list while rport->lock is held, as the final put unlinks it
under that very lock, so association_id can be inspected under
ctrl->lock without holding a reference. Take a reference only for the
matching controller, still under the rport lock, and hand it to the
caller as before. The loop then no longer needs to drop the lock at
all, which also removes the reason the lock was dropped for in the
first place.

Fixes: b71cbcf7d170e ("nvme-fc: don't hold rport lock when putting ctrl")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/fc.c |   22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1501,29 +1501,31 @@ nvme_fc_match_disconn_ls(struct nvme_fc_
 {
 	struct fcnvme_ls_disconnect_assoc_rqst *rqst =
 					&lsop->rqstbuf->rq_dis_assoc;
-	struct nvme_fc_ctrl *ctrl, *tmp, *ret = NULL;
+	struct nvme_fc_ctrl *ctrl, *ret = NULL;
 	struct nvmefc_ls_rcv_op *oldls = NULL;
 	u64 association_id = be64_to_cpu(rqst->associd.association_id);
 	unsigned long flags;
 
 	spin_lock_irqsave(&rport->lock, flags);
 
-	list_for_each_entry_safe(ctrl, tmp, &rport->ctrl_list, ctrl_list) {
-		if (!nvme_fc_ctrl_get(ctrl))
-			continue;
+	list_for_each_entry(ctrl, &rport->ctrl_list, ctrl_list) {
 		spin_lock(&ctrl->lock);
 		if (association_id == ctrl->association_id) {
-			oldls = ctrl->rcv_disconn;
-			ctrl->rcv_disconn = lsop;
-			ret = ctrl;
+			/*
+			 * Entries cannot leave the list while rport->lock is
+			 * held, so they can be inspected without a reference.
+			 * Only the match needs one, for the caller.
+			 */
+			if (nvme_fc_ctrl_get(ctrl)) {
+				oldls = ctrl->rcv_disconn;
+				ctrl->rcv_disconn = lsop;
+				ret = ctrl;
+			}
 		}
 		spin_unlock(&ctrl->lock);
 		if (ret)
 			/* leave the ctrl get reference */
 			break;
-		spin_unlock_irqrestore(&rport->lock, flags);
-		nvme_fc_ctrl_put(ctrl);
-		spin_lock_irqsave(&rport->lock, flags);
 	}
 
 	spin_unlock_irqrestore(&rport->lock, flags);


