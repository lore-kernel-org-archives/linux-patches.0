Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443853;
	b=fLcO12wbIyQ4iSEVV/SbT1/FXwUGLCKorjhfZf6XcXtxFqOWTNs7DJzmIqMLytc5iQyC
	 BPxUZ76wty9z5iKRHReWdQf6lCbUeY1NhkaUh4/V/cM6gkcwFp9mjvEPDOqMcw0m5qWFB
	 2cJj7sb6uu651LvvJmjzz+Rmo4Mu2eLOb3zQR9JCBsJh9Fv5zlB0mLiBPvqO3Hf6pbn6R
	 SxrRHWDrZTLWjwYhlgS4JJ2rAOVzfOO6SDqoTsN8Gzox9zwXFdECvzzeyYVBX+jgEN+hn
	 jpdnJlLui1xmydfY418WYzAFgJvAfEnBKhAQBtrmMyDcChufspOBoPr9EkBQzQPhCiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F8UObaq3bVmvF077dAQKmori0IBx6gv+gEatG0gSWys=;
	b=nKcekw+s8bavtKyvURaCm1/lMpxoVryVtiDIQ5M6Otf8MR8iwxNaYRYqkRTYCrQ/BXam
	 EwrhAx36g0Q6oD4xJ5aGacseA7aj7u5XtWOkIyNrGaKkwvdZvu5kVs5YqMY11bv9iNDtl
	 W0foJhgCIwH2xfTu39MAWDXy5ngp5Jw31MADsKAUy59ESigdw7CBsgvguvwqerIXhaUmh
	 stXLOy9RWB/xyV2cefO8ln6letnvPURNdKqfKiq2vJfxemIBmwlXnRL0BULXUftaBHTUC
	 +RisGzIq7lJkz1j163GEmOpJmku9jDxmnoYhbK5P+ysTH+214SyVFXSlS/L6g9UQsJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pSLtZTi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE46D606A33B;
	Wed, 16 Dec 2026 17:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pSLtZTi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40AC01F00936;
	Wed, 16 Dec 2026 17:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443853;
	bh=F8UObaq3bVmvF077dAQKmori0IBx6gv+gEatG0gSWys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pSLtZTi6YaxRvRVdvHTAXXsmKkMjA6KXEteDHkAEM8KNqWkO5a1nmq6pJtRMvqV77
	 lOSR09mDsUMetaGIFSLr3jtD3J3NkIFOWWaFA6t357PpMNVyCe6KLoO17T5Mdebx8e
	 gyzhoXy9tfI3EVg4gVecNDWzOaESuCGnLi8xu2+Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ye Weihua <yeweihua4@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 535/631] ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
Date: Wed, 16 Dec 2026 15:51:51 +0100
Message-ID: <20261216145308.422906439@linuxfoundation.org>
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

An already-owned pair can be requested again by a repeated hw_params()
issued without an intervening hw_free().  The 6.6.y backport of the
upstream pair ownership fix kept this tree's manual
spin_lock_irqsave()/spin_unlock_irqrestore() locking, so the newly added
early returns leave asrc->lock held with IRQs disabled:

	if (asrc->pair[pair->index] == pair) {
		if (asrc->channel_avail + pair->channels < channels)
			return -EINVAL;
		...
		return 0;
	}

Once this branch is taken the lock is never released and the local CPU
stays in IRQ-off context; any later fsl_asrc_request_pair() or
fsl_asrc_release_pair() on the same controller deadlocks.

Use guard(spinlock_irqsave), as upstream does, so every return path
releases the lock.  This is a 6.6.y-only fix; mainline uses guard() and
is not affected.

Fixes: d2f41139f27c ("ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_asrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_asrc.c b/sound/soc/fsl/fsl_asrc.c
index 01e3bab9a5d88..960b2bf02a260 100644
--- a/sound/soc/fsl/fsl_asrc.c
+++ b/sound/soc/fsl/fsl_asrc.c
@@ -218,10 +218,9 @@ static int fsl_asrc_request_pair(int channels, struct fsl_asrc_pair *pair)
 	enum asrc_pair_index index = ASRC_INVALID_PAIR;
 	struct fsl_asrc *asrc = pair->asrc;
 	struct device *dev = &asrc->pdev->dev;
-	unsigned long lock_flags;
 	int i, ret = 0;
 
-	spin_lock_irqsave(&asrc->lock, lock_flags);
+	guard(spinlock_irqsave)(&asrc->lock);
 
 	if (asrc->pair[pair->index] == pair) {
 		if (asrc->channel_avail + pair->channels < channels) {
@@ -259,8 +258,6 @@ static int fsl_asrc_request_pair(int channels, struct fsl_asrc_pair *pair)
 		pair->index = index;
 	}
 
-	spin_unlock_irqrestore(&asrc->lock, lock_flags);
-
 	return ret;
 }
 
-- 
2.53.0



