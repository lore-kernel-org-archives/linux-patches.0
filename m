Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439694;
	b=RSykg7K0AkAS2BfvOl0rw8+1N4pWBB//qehWsAVJVoitiEmN9U3XVEJKlSjnOjWqblTo
	 DExTdvRYW/Xi6OdbnRP2NoYRzVLQ6vqYJTw+WTPz6avbJVIbeVThXqTwh5um7cYpxbHY1
	 uSzm0eGp2hpOVc52zpSyWzvTqpFcutxAZKJ2nqgSXG2+dfNiBsiraG+gw8/ebfczmiKz8
	 soFt8TRIJAJE2v+8Z3X/Aud8CK4zxfyqt9gnuBmruh0HPzSo5lOQBMkMTP4bngE/NIIxK
	 1fcFyTn8muebzaM3WD5K5cyzj0S+M9cwqPtbiUc2oVn52bTSE6+c+uhJqUCSzt987xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SVomnGzG8SHdYaEqdH6z4Hkr3XUtZ9R30WhIXlPjjBI=;
	b=Qy8UQ2emp49o8tS+Vo/Y2E15dzO15NMWpYe8KXRv5H2F1Bq2I9ekANaCNQN8adbFUw1S
	 q8zhfprK9JNrmzYHKleMPfFT3X5VRSNpWw3uBfEnDM+nyTrKg6mx7KXc2JhHAYE4E+tHH
	 G6y8cx3wnllEYJbX1SoVlk7NYWg79rVBWMUc3uKVMMIhT3+9lmopJHaBEuX8B6xeaCkr3
	 3B2t/zT8txznx9PLWy3X/9q+XmdCAlW3ZvSVwyFGH3/AvpwAolqfRnwqt0Ulfl4RiOP3o
	 VFtdAipBrL2XkKjbtxub5ljO66GJhwWRDTwJeHVHGcl/bYJ0kA5mmkpYmV6DY7DZytQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UtG74SYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B59606A32F;
	Wed, 16 Dec 2026 16:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UtG74SYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DC4A1F00936;
	Wed, 16 Dec 2026 16:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439693;
	bh=SVomnGzG8SHdYaEqdH6z4Hkr3XUtZ9R30WhIXlPjjBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UtG74SYdcJkMWLbJoXpV+mmuYqZnhwMzIh5h+xXnVuexZV/qzYfghywDI9As/rlni
	 O4omUF/KqKa4ccMKcBH1VoDTdH5nMat2035hGHTzupjop8sIZnTRWOFqB625PkCQ5+
	 3fhJnef8uIccbvv5Pvkw/r6BQj3SRzFeRk7u3KKI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 787/986] nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
Date: Wed, 16 Dec 2026 15:50:46 +0100
Message-ID: <20261216145347.787053103@linuxfoundation.org>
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
@@ -1468,29 +1468,31 @@ nvme_fc_match_disconn_ls(struct nvme_fc_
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


