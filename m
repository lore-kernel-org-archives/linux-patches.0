Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443856;
	b=hfeI7w0gvws5iNg5z8OQ2NDxsXumEA+p1yxPAgx2nsEE8naqfaGoP/VjdzXmuh5ptFeq
	 fubCIdkp6reHiyWa0sLi3SburzMXVx4Z7KnZhlAVXa/VJS5mN5Ml4YzToky1iVGxGfDnQ
	 eHQtWqHf0HvTc4uWKQQfvhEpD9/eM8vFquNTmylDAUrba3Dnk2iQ3UzK3ilXtpniC9odm
	 RSyOybNKjio7Y6zhMZgxjSzpZx91XGim7zzegM97Iq0l6gRfIDWJpTJ3TUXVQ0+O6lfVJ
	 skglVo5Pysis6X0YRXyu78KeHDhXEBiHiU9xj0OwVnmczkUihT1afB4wBEq15bKH36A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5iyuEjnjhoKCSMoyaSmCOjxeZZrNXMFUsvRdSRHgtUQ=;
	b=ijtBgFAyTWjPapVJD221Ws5oxFj8PQDVtr28LKfXpkjXVYjZ8wIMFkM3AZJQeK8+8NFy
	 lW1SAyRqVKI+S+R8gmDfkgR/Ww3ZKK5voRnQpH4bDpkmho18gVjSAqcCl84R4+CySCLD+
	 XMxLklETWSipQaHLhC/9qVEUAVoQyPWKgswjJX+fsAgtEwIVulHf7ztpCW2+FvYZ68wXH
	 pdkM5rnaY4tXkSn0tLCBHWXXMzts703QyrOCVVP32DW/w4Ky3Pgqo7BTKGJPIBrlCdY4t
	 f3/P+Yy6YtJn6SAPWdH/8FO5UL5Xg9tULHTgkBFUQroN0iROtsuXda+KsUBno81+OEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gw4wVtq9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF163606A680;
	Wed, 16 Dec 2026 17:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gw4wVtq9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B431F00936;
	Wed, 16 Dec 2026 17:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443856;
	bh=5iyuEjnjhoKCSMoyaSmCOjxeZZrNXMFUsvRdSRHgtUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gw4wVtq9sBIpHDX8LgG8ag6CE3HLZf9BzrdTmRn06KyWE3dG3DZIS7UAgMLGf+EmT
	 Vu9MWfh30Y46wd6Thr5Ylj7zC7zIPD3+GxOlUfoKcUDGnOnOcmFWrRiQQja4ozmILU
	 n3t3TDJ8ftTSIzsP0VbegKbInacWEMcQ6iMCzadc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ye Weihua <yeweihua4@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 536/631] ASoC: fsl_easrc: fix lock leak in release_context()
Date: Wed, 16 Dec 2026 15:51:52 +0100
Message-ID: <20261216145308.447910138@linuxfoundation.org>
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

Fixes: a8da2b929a20 ("ASoC: fsl_easrc: fix context ownership on repeated hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_easrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index 9fc67b1e79f04..9a0febbddcda2 100644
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



