Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436820;
	b=lOwtRFtwdLibWhDn0qwjGR+e9ao9ZmDJuTw/007LmCzWx3ToXiHncQhrSXcfAw/oywCG
	 f4a4Yd/+v5Wa0xP0A/OMUxAHwTT0v3ze91GnTFkFCMQ3zLjD92Lufdo92LVvnANnWWL7h
	 7l+ZrOSNikInU5JUz2206x6tL5X1tyBIw/l0abxtXiv8Oxck3Kn3z05DexKcOTQZ/mw2g
	 RebVWEsRz3TbWAdX9h07V+IhRS4EbMMTTidoANbNvzOBH9LmikvYnVG4Qq37NXe82d1lL
	 wLzYNAFeB5PK8kWdAoLrVTm1Oon6dI8tWLuJlsOj02N6rMqKTGOv3s3QsNag+2LA/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f10uRwU6lIn84hBgXxaHw5G25bF+EGTC84gqANl6jPY=;
	b=uJ8I5/pRvZUv9tD19zR4UOlbJo88F8QTfhBMzFPeEF3qwMH00oCoffnNro4qfBuU90vu
	 pf+77+yygo5JCjhwcvqPpGbvq2gT9rgWqgVnIpqNlyJty4y/0qeR5HTD5COOylVWG8pvv
	 iTZJJjcpE7X7UyI5W7CNhMYfu57zje1bAhvPN9xcAMB0aLQoG/ng8BnNQUWQRTeidAis1
	 7KsH17Kpr9H7Knb86gy9RRbYPoPPS4GihHEnpW57KehZ9Mi3pUu5B0aC7TsIhUIy9KL+o
	 +Ibum5Jy5G19KGwwjA3YOyt/oeUUuJP+XRjBZxVMxuvUvHCtI5QjBHPKfH/dZKB1HSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DRBymzpj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075BB606A32D;
	Wed, 16 Dec 2026 16:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DRBymzpj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 585D81F01567;
	Wed, 16 Dec 2026 16:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436819;
	bh=f10uRwU6lIn84hBgXxaHw5G25bF+EGTC84gqANl6jPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DRBymzpj3k3ixOk8FvsKZ/ddaMOV7ZnYMV2iF43jVe2oZU0SzeX3Efu3ZJZ6BPtaW
	 RvVvVDfL93Hak0Ocnax3kMnES7rgfkAIXxp/zmaSwd/TfZaxWhgD57A8o3Mo1ap2sg
	 ZAK5NkVYnKwrg+gunTEaT/XTBTJasz0TUC6ChWk4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 070/986] slimbus: messaging: hold lock until transaction is completed
Date: Wed, 16 Dec 2026 15:38:49 +0100
Message-ID: <20261216145331.318510340@linuxfoundation.org>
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
index ee127ef42046b..28a029623059c 100644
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



