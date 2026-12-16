Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432997;
	b=yHsGncZ8J4NU7x4+QbR9FyaMGF/DVdVBg8PrMCZ7qsoFBarWep6GKeBbZwHyghJj68vB
	 qxdyUgZa3Tb9ZG40lrC86tJMr4yCPx7BEkQ+WQqmkr22vgOYmzl154ZHmP5XJgDUbnArT
	 9JenNBNf/WTOOWsTqYxweVh4HOkt7qnU8j+dpFwjAJsywZ+Llm0oN50cJHDXVrCw/mjlc
	 6CAtgA+DKqnhNDtotKXAqueqwX0dpd3/LBTQQKjL04ZHCxDjjs2ESFmUFLQKRHon/Ryyr
	 dxBgGmD35Vkf3b/ThzrJ/WDJwdEfiSq1IMVkhQhrCrbXHT/sin4lEW/5Brvn+4MczRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v72V47S2ZzZdg36LRE1/PIC5n/JMA7pp3yIORZnhK00=;
	b=mLXKVL4KJ+v2ZlNE1unUdZVyfvATfPnZ9CzH3Wa1m9YmJ3rnl/1uXWNlba8ZNKCymHPQ
	 kZQjshpHiX92AvLw14Ln5t1THTs33R/81dqdRAqEc4/e4BL10qoTQ/omIHW6LJXl5cb4H
	 X6qLH77R5s4JE0MafrRQUkD6xIWBUT3VG6P68oQvpNyhXQHNjCUuWQtwMxjnbM1GfvYYZ
	 YXUEj7Ri0T7Kx4eE7mFEtwMSZeaO5O03+jZx+GelVuxlCib6BPQma35mD6EDIl5upwsdW
	 rHCn6xuXDfSGYtD+e+TEW3MR28cudAXhEfVJgT7SOs9N7hgiFA+VCNdKHUanKgGRWqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P+MGTDcu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197F3606A31D;
	Wed, 16 Dec 2026 14:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P+MGTDcu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EA01F00936;
	Wed, 16 Dec 2026 14:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432997;
	bh=v72V47S2ZzZdg36LRE1/PIC5n/JMA7pp3yIORZnhK00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P+MGTDcupjxqcYh16wST722T0haKXgDl/rpnMKjj2nvKYaubqLZ/FvQ3XrAxeszre
	 h6mqw+ceWlgBQq01JErwGyOUmR/WoSpxxDqWwoT+8bmEwgf0cM1oUlb1Xn/QZLs/43
	 4rFckAY6eI8/6GStJREvtf4oMYDxwuiEYkY8+7dA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0049/1124] slimbus: messaging: hold lock until transaction is completed
Date: Wed, 16 Dec 2026 15:36:30 +0100
Message-ID: <20261216145343.910466444@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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



