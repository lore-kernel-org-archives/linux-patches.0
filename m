Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439573;
	b=xEFMERnG/ynYOtfYh255dfA8lCCJhDfYLw9OmxVx0H7x0km4i5uaZcbSiuJj08yzH46T
	 vmjQlhWw108GEbQ+ki/f1nSj5VT8Be3tu4489bj3pCGJ0WJHsjcOpQiTLZC3OeIHVUXWl
	 QaHlFBSN3QnwHwJTTLx/P2vhEELQq+XVvb/dgYCXs/I/Y3NlkVsdFf6Npgt3vroS21UFM
	 EHEC32tWImnX7sxd1cmkhbXKwvb8YHORD1SEAONWvsVEHsmHDb5hZXmZem0N1h7s8RmOg
	 DQSVUqnpc7XEwrhH2pRq0Oz+k0QaVzZ7m1iGmKQ8nUEM4R3mUYOYIUqRLZ4XpqCRlGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IxvHoY52ElU4qpP2kcGsnhnQN0jVznuPLtDSfPJYrms=;
	b=CFJunobVBed/X7mCgxDFRaNk7cdwq0EWA7+sTYvH/rh1hoaTfApZefFDamfjEJLeiyhU
	 9EZW1pANAPq+k1fJ0Mj4XTdNjDAKubPK1RAOQlnYT63+PzAmfT9ttq4JrODP6CM+xphdH
	 87j333G4SHgnOvsHNZUgMFTLfcFWDDTdNixgd/8XoMCNLxro/rnh35fGzWEiZ+JXVYDUF
	 6V7I78iE9oHMG/y++sGvHcY/0XD3CcRBwSMOugKiXl6/eiHbXNPDMDhmuWx+bzr+yDY5d
	 6KIvVnX7zacMsU76ZrAlK6wU51E7oF3d5he7wuSFX0rEIBfPo8QryzN5hjQBmwffNMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bKr7VCDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D07C606A31D;
	Wed, 16 Dec 2026 16:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bKr7VCDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F19CD1F00936;
	Wed, 16 Dec 2026 16:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439573;
	bh=IxvHoY52ElU4qpP2kcGsnhnQN0jVznuPLtDSfPJYrms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bKr7VCDCmr00zF27HUyF+qoZnW4tu/rg/72w5Zh10KCAQ1JZyv8RwZyJTJvpc687O
	 cFYRk0LP3iXE93IsjFTeso08AmNw4epIFxnarq7izxJ5mYV9HEhdwdHY7hH+h4nH3O
	 HSuVQBAS880EWVcavs7J5X2JpGXpqLjvowE2zV5Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ye Weihua <yeweihua4@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 718/986] ASoC: fsl_easrc: fix lock leak in release_context()
Date: Wed, 16 Dec 2026 15:49:37 +0100
Message-ID: <20261216145346.122749680@linuxfoundation.org>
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

From: Ye Weihua <yeweihua4@huawei.com>

The 6.6.y backport of the upstream context ownership fix converted
upstream's guard(spinlock_irqsave) to manual
spin_lock_irqsave()/spin_unlock_irqrestore() locking, but the new
"context is not owned" early return returns with easrc->lock still held:

	if (easrc->pair[ctx->index] != ctx)
		return;

This is precisely the ownership check the commit promises to support, so
when it is taken the lock is never released and the local CPU keeps IRQs
disabled; the next easrc lock user deadlocks.

Guard the whole function with guard(spinlock_irqsave), as upstream does,
so every return path releases the lock.  This is a 6.6.y-only fix;
mainline uses guard() and is not affected.

Fixes: fb6030d00803 ("ASoC: fsl_easrc: fix context ownership on repeated hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
[ sashal: 6.18.y has the same leak from its own backport, fb6030d00803; point Fixes: at that commit ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_easrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index 0b406039d8323..579678b55a224 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -1343,7 +1343,6 @@ static int fsl_easrc_request_context(int channels, struct fsl_asrc_pair *ctx)
  */
 static void fsl_easrc_release_context(struct fsl_asrc_pair *ctx)
 {
-	unsigned long lock_flags;
 	struct fsl_asrc *easrc;
 
 	if (!ctx)
@@ -1351,7 +1350,7 @@ static void fsl_easrc_release_context(struct fsl_asrc_pair *ctx)
 
 	easrc = ctx->asrc;
 
-	spin_lock_irqsave(&easrc->lock, lock_flags);
+	guard(spinlock_irqsave)(&easrc->lock);
 
 	/* Nothing to release if the context is not owned by @ctx */
 	if (easrc->pair[ctx->index] != ctx)
@@ -1361,8 +1360,6 @@ static void fsl_easrc_release_context(struct fsl_asrc_pair *ctx)
 
 	easrc->channel_avail += ctx->channels;
 	easrc->pair[ctx->index] = NULL;
-
-	spin_unlock_irqrestore(&easrc->lock, lock_flags);
 }
 
 /*
-- 
2.53.0



