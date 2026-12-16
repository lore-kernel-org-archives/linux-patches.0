Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440646;
	b=3nAolFcP5F0f72xnNdUcjkt9R5ag3aXVckyTeNKg2rGKlQoQJTiwqRgtHGWTESmd0opa
	 9Va+i9NgGYVrOlMlNSlMmuu17/lsd+Rw1r+1sGY342eLazZvl1Ud2+1we/LElIWfeXxsu
	 ciL8Fen37fFlsEkBl0YlRA91UtntI+H8ejl+XcU30wFDpdYsbLXcoSrn6Bq3CAIUEi5q6
	 A4484B43+9RTu9LxPR9lsN+KREIaYTfupC96rKOg2nue3vMCeRXL6/b2xUfYHbS713C4o
	 kHKHg0xUQpEmTLZ3NS4ZXao+mJ30Zq8Y7skSlsek1ytwGB36yhMprO27/9DQDYtNEJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=//27iA3eFLoPhbcFuk4qeYbkVWNu5+BU6nS9PqdYhAI=;
	b=pxXuJsZXGiQCjK4+RVlByQohA+fR9oQzA5NPvXHnh55+8KPaEP1eg5absPXEasHgYBJJ
	 Rm8JDmTwM7SNsDZX1oydHIeN85AYXoqpkZfCv3bcYXxLlf0/PiY2zIUEvxaSX9DcT5ekY
	 up/aFsxiMqj6PbmUd4wDq2KWTDhfcjDsg/nQi5W/Slft7DIZPlXXqfK4lKCzJzI8RNpA+
	 LlG/hO6GWjq8P2UrpXDw23ANF6H2aOCh21tErtm2qeSlWiHV8P5bRXTcGQicQ40LtFUbo
	 zJU+KnEFHtRN4/CsoZ3k9PMO1Jawwed25DkYcylOy7LygcRKdP6lrGpyWqX+MRGF2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LYivCdU1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC2D606A33E;
	Wed, 16 Dec 2026 17:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LYivCdU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C52E1F01562;
	Wed, 16 Dec 2026 17:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440646;
	bh=//27iA3eFLoPhbcFuk4qeYbkVWNu5+BU6nS9PqdYhAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LYivCdU1fyQYHOz1gk2HlHBrCqGdIeHDKZzmKksHUO0IlrEcyrCOHNseLj9fsT+Ye
	 NvMpsbiOgBkSBpdjOeLEnU4xhDyjtCGJsWcuR2J4jYSbXmZGW6a386P4xHir87i5/Y
	 uezek9uYuxDhaSMaOIiOgOqmQpvd+G28TmFlp0aQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Changyul Lee <lcy8047@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 103/747] slimbus: messaging: hold lock until transaction is completed
Date: Wed, 16 Dec 2026 15:42:53 +0100
Message-ID: <20261216145308.447757190@linuxfoundation.org>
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
index f06c42f4a96b2..6638893ba42b5 100644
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



