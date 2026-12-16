Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445467;
	b=tP1CsBEz9PaFoY/eaGC89pcbH1ZWfMNXu5rmZnD5t2YGL5IAcgAgyXxYWey6OoE0YW2t
	 NbTlWMlgdpk3P2boc+E8LlPgZXv39uYE3hKxkwAPJnPOpb0txNIdiVePDWQotjYy5c62j
	 1EfgWV3fs4wjsgPUY/urD72jZXRYAIEzfv/MRhNM2b5xCSk77meBeyLNqrG+o44DQoxlc
	 sANkxphq0K5HgIFI/YNx//M4O+o8b6PgoXRagueHA+YGqWQF2n6XT4xV1Wzy7CBQFb5za
	 3iVUEd0kAjcoQXferJKr/Un25FDVCpcnFLVIBwM87BCODbh/kwXqyczgIWWPmic5njg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sdIL5ms384m1wJGru/AQerkZxQ8cT1KSmkfPfcqjcfc=;
	b=Z2mMkcp/ORmV2OeJojTNYmdCDZ25jhGYdJMxfn7TYOWt2fLmMKC41qgi0WkfYRFeRRir
	 SGeXs9NJBVpGbil3y8ixePSdFFts5GVwuG8l9ZO7GGrNq6gyqkTu8oDISz774TvX5YDoE
	 aSuR8eDPXS9ZIh4i78+NoKoQzf4qTDVjqzGkDe8IDNPfRMYYj3wfdNoGIY6SA6Vol8llx
	 lkfuaaBOxS6O+t0OEvtjyTDLashDiUHy1Tvkxrqph+AeZoaNu0azLIbNOmP0gyo7JhmRf
	 Ahmq7k1AjMpvU2wvQUVt2XVj4BwaV/u3izsWAMvG/7IBBi3JcGSnRjgQHwRs2Q+gBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NXd85f7m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A170606A320;
	Wed, 16 Dec 2026 18:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NXd85f7m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B753A1F00936;
	Wed, 16 Dec 2026 18:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445467;
	bh=sdIL5ms384m1wJGru/AQerkZxQ8cT1KSmkfPfcqjcfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NXd85f7mFIy/HWuNztD9UdGtPYHxsbutsZ4LU2r/cXGamSl5w2pAlBPXzLlqF5njP
	 sBCkVLYbPIXYWRFI6+zmswZWI4MvfgvgQt6XoobgkB1Z7Y/lJmziVu13KK6Ojw+jag
	 QHM7MlBDofUN25FnN1t1sV5UJjDquZpkWbYX6W4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ye Weihua <yeweihua4@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 471/540] ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
Date: Wed, 16 Dec 2026 15:52:08 +0100
Message-ID: <20261216145259.272920800@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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

Fixes: 294c7ef97b26 ("ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
[ sashal: 6.1.y has the same leak from its own backport, 294c7ef97b26; point Fixes: at that commit ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_asrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_asrc.c b/sound/soc/fsl/fsl_asrc.c
index c906c6c2e4d69..69d185390bf9a 100644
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



