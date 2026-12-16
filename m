Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443972;
	b=2Iln1kWISVTRko27fVDy0oyUsApwJd1M84otwNo8Kzc2BIKDPyz4fDZ40Q5cETVcECV7
	 j/oPdGAel3g4HjWnkGUALu77D+2HESY3i0zitJKnJecj+wzlOBubpzxYkbceQX0yYIFE7
	 BS1rSMpoviWAax9rjer0O3InCt344S4Ztr0ppnEhTdqJBU6SIx5reyWb/IrXc5hdocYAo
	 +/FA5ULQQUqrluAPCmr5hA0hwcV0lXcqqT82ivhZoCYybv4rcDoNUlul2h23nQdFlB59P
	 Tcic2saJ+CMgTmPZEXh9WZM76+05p9ZZRMbG0CqwGa7eHMAuR6S+agl/uEk047vlm6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWdkasUWS6TiCjW9wkHA6T+1aG7hE1ornVBfeRRkBvI=;
	b=txg3kbzm2q8y1swmw3nfZ1h9esI/DOF2TEqdCtxG8BEForaJnlP96NAT8EzgRRwcRBJZ
	 jyd2TBlF6N4kReJErVgRQI84qhLqqG+8PWSUeKJVHLNdabTmQKFTilzdVPDot17bnoBzN
	 vglLEpnS0qZMBPDZt95fvbaehDrbIoGvDr3FlvC6e4L1FUcO4smXlCnh/w+W5hQjjDY8B
	 8zh3/kOkYejXdakH0+2ydkp7J07r9BNgXjczZMuHHvgHAo5kkB8tNed3I+hLklhs5yGKq
	 MO/9uPjp6fcP+cY24CqUKpJfaKcHsqn+GMsj1DnMrg5jImnZkieS1C39d63yViGMljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IwUQjSA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB856606A338;
	Wed, 16 Dec 2026 17:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IwUQjSA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B30B1F01565;
	Wed, 16 Dec 2026 17:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443971;
	bh=IWdkasUWS6TiCjW9wkHA6T+1aG7hE1ornVBfeRRkBvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IwUQjSA4WvDtg95t1j3885zvmKLtpt02wN/DWvYpyWN/7hhca7WHosxYFv3vzmBH5
	 kKzm9VTx+IHOeKx9Ec+l1vmOF5FuCTybbWwOA7iL9d1SkMBHRnre/XZ1eQWQNxS8mv
	 F6MPTeIl29tDB7nJ5OCGFS4ufpgjDJaVq0Kyyspk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 577/631] nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
Date: Wed, 16 Dec 2026 15:52:33 +0100
Message-ID: <20261216145309.556536251@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1462,29 +1462,31 @@ nvme_fc_match_disconn_ls(struct nvme_fc_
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


