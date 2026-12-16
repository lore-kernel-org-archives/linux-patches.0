Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442576;
	b=bGp79wVFhpAxArxIQnih0h43SUJ3yh5YP9fyr9X6Rd+BTF3clXNV8zzkcrvQc5ggDg9J
	 Edp+ekH/PiJV9T+l2MsmkZQoSVfSctUkb1weqW69hyLcNLExt31hSY9DqKLLQ1W2JMtTe
	 mDbplzv6crNEKgu4VT67AUT0e/R5PeEMRcVtpidXUQJCGfPYkXWqsvaCYyfB0GCeDjFBz
	 H16cTC5KKzi0kz5geRvT3Vv/kUj5/yc7EW5ss7hS/7/PYypfQH3FYOpyttGdXUyN5UP4W
	 L2ju5Shluj4fX2jbu0ENoEz9bI8Xq5IiZ0alW6EB5eNzCExmLs3hoRI9bcKM6U9J5xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442576;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WTvAIEKSH6OUgZMHb6nSSdHC+TF3mOeknlYGV6B7g0U=;
	b=BV3pHeXepzne2oQpxS0ca2OgIGp3Bt/aHyNFmWiW7zDYq1yQQIKDIbjZ1q80tHAmSbLy
	 kybMq3WPWi+9IvhZ4pxxWGU8GfkTRny2D2LBYMCnd04L7HFth2HK0UcckHCHF2poRbcuE
	 LbAWySaNbG8cFiqgtqV9uLvhfsMlHSIrRF6Vds0fYyM4K7IYwKj5xkB1SPk1Dl9lkCEUA
	 KH3bxQqt6qb8JV2GcToT5+oqqeq4I5ZScwOQD6B2Qex0URePUIjm6FflH5Img5eN5Z0Ws
	 bDkQpoAWjFIQfs53hJ4r+zVgyZYqj/hwIua9kPINMkuU49lHCWOQMEYAa6T0OBS8NLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JBWFr7NW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE79A606A320;
	Wed, 16 Dec 2026 17:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JBWFr7NW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AD981F00936;
	Wed, 16 Dec 2026 17:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442576;
	bh=WTvAIEKSH6OUgZMHb6nSSdHC+TF3mOeknlYGV6B7g0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JBWFr7NWfKK+duwcNiWGU2eqOgt9JYuBttoTnygoLvtEg0R4ayOBdmrBQDJCiNy2s
	 S9tf1ez3ZSILPSFFr+Ag3aP0amnkeqBF6FIM9FmlyWbp7YEjJQcy4FzbJRImOBBomz
	 93Te9R5UvWtHQ9jTa6/n5IvTD84EClKu5PxIzSCc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 086/631] slimbus: messaging: hold lock until transaction is completed
Date: Wed, 16 Dec 2026 15:44:22 +0100
Message-ID: <20261216145256.346447173@linuxfoundation.org>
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

From: Changyul Lee <lcy8047@gmail.com>

[ Upstream commit f71224d54dde7448e81932b0b1d1a054367787b0 ]

slim_msg_response() releases ctrl->txn_lock right after idr_find()
and then uses txn. If the request times out in the meantime, it
returns, and txn is no longer valid.

Keep ctrl->txn_lock held until complete() returns, so the timeout
path in slim_free_txn_tid() waits until slim_msg_response() is done
with txn. Call idr_remove() directly, since slim_free_txn_tid() takes
the same lock.

Tested on v7.3 with a delay after idr_find(), in QEMU with KASAN
and on a DragonBoard 845c. Without this patch, both reproduced the
use-after-free in slim_msg_response(). With this patch, neither did.

Fixes: afbdcc7c384b ("slimbus: Add messaging APIs to slimbus framework")
Assisted-by: LLM
Signed-off-by: Changyul Lee <lcy8047@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232815.537957-2-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/slimbus/messaging.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/slimbus/messaging.c b/drivers/slimbus/messaging.c
index e9bb49bbbd082..782b1545bce60 100644
--- a/drivers/slimbus/messaging.c
+++ b/drivers/slimbus/messaging.c
@@ -29,22 +29,24 @@ void slim_msg_response(struct slim_controller *ctrl, u8 *reply, u8 tid, u8 len)
 
 	spin_lock_irqsave(&ctrl->txn_lock, flags);
 	txn = idr_find(&ctrl->tid_idr, tid);
-	spin_unlock_irqrestore(&ctrl->txn_lock, flags);
-
-	if (txn == NULL)
+	if (txn == NULL) {
+		spin_unlock_irqrestore(&ctrl->txn_lock, flags);
 		return;
+	}
 
 	msg = txn->msg;
 	if (msg == NULL || msg->rbuf == NULL) {
+		spin_unlock_irqrestore(&ctrl->txn_lock, flags);
 		dev_err(ctrl->dev, "Got response to invalid TID:%d, len:%d\n",
 				tid, len);
 		return;
 	}
 
-	slim_free_txn_tid(ctrl, txn);
+	idr_remove(&ctrl->tid_idr, txn->tid);
 	memcpy(msg->rbuf, reply, len);
 	if (txn->comp)
 		complete(txn->comp);
+	spin_unlock_irqrestore(&ctrl->txn_lock, flags);
 
 	/* Remove runtime-pm vote now that response was received for TID txn */
 	pm_runtime_mark_last_busy(ctrl->dev);
-- 
2.53.0



