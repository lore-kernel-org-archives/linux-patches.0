Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442151;
	b=jD0xXqRK3fPvu7OHFRGZrTfmI3JMBMa3SQqWQNutp1cVrdT42X3hnsVKSYB4vf0QxEO5
	 mi7vCiFDFo+Tc56ujcxeee/E0rj3hIkxYjSHVttDKAwQmKLG1bL6uqI0+BwiP75KqnExW
	 tV1LH6Zcrcq4AMk5QJu/CpJR2YZk7v2kNU1sIIEtuikuxLWtPeSe/3RY3BPBlVzSHGDXF
	 vAJqCj9Yr+9oVlWXz07QdNTCg8eapsDIB9W3m5YBbNpOPgZ1ErcOMB3K7CqDgoDDhvkLQ
	 /CGDwSojFCL+MvBjpF2ydXQmJshjdk/dshnWa0Acn/shkXZ8o496Y+zmXYlAEh3rq0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ju3uxFz/+xtNrd34TZqVBX7T3JBNZzVbQ0oj4Tx63ig=;
	b=3qWvkq/IxpEgsa5RjWTi75PdOsfcD+5XIQQApinPDw7eBT84lOPTYhUuEPD8556iHR+k
	 1udEBPomro67btH8nGY5hVK2un9v5XGp2huw3p7IIfe65amCND6338iibyNWlrJ1s6/zt
	 RNP0cvelEMGmhCcyo6kO1l09Z4BABStzIhkUcljBrExYJWhv7RYSUAo0ESrDahTghDFoK
	 6q/6RpjK/y4RABYdPZeXZiB4GZnDYfLN3zPJ/b0/2ibR70ICFQ3lCc7zEuwCTzeChQYRn
	 1bsOZCe4tSXQ15lS5lpJetLVZAcI6yZIXT36wrhWnjWJgUsnem13Bg6LGT/FIC5smfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJ7Dt2a9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6998606A31D;
	Wed, 16 Dec 2026 17:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJ7Dt2a9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36A831F00936;
	Wed, 16 Dec 2026 17:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442151;
	bh=Ju3uxFz/+xtNrd34TZqVBX7T3JBNZzVbQ0oj4Tx63ig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJ7Dt2a9FvNOL5RYESp9W6siEB2b5r6eNd2wCk7GpWzxy1xxAuOXQCK0FNjSOu60c
	 ix6KGMdTJI2u+6towtZaNasAeu68w8C5tZ/liyGOs7N2UBW9Bi8yAUMJmVSJuKlhLv
	 aafJivTt2T86h1PbKs6pJAQHjp2ilMDNwV8XP0R8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 680/747] nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
Date: Wed, 16 Dec 2026 15:52:30 +0100
Message-ID: <20261216145323.681721300@linuxfoundation.org>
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


