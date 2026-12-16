Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439543;
	b=qcM7UZmWtdNMBPeLhK1j/JUB5LOriGw3vrIeA1TxEzwA5jcUPjEF7lnElr5H3/OIl8/l
	 KIiT7FszUupx5KhX+eh0JgQQnoDmpCwewDxWdKGY5+OLDI/Xjq11rMLpa6Jv+YIHoXKjR
	 xGoCmT2ZuqqOQ0y8t6ILvf2rVxlvpxeg1B/EJ1dkNgvX5JaZKb3J2Tnk3E5WBUo1QvyfQ
	 7AuGdfS+xBmogdF+AM49FYKsW2R0okJLi3txxQRHG2nUQ75R/4q5EegvnXQKhWjZJ/HYB
	 GWN3Q+twazPkFpvqWt7z07W8sQq+LDK0fMrXf9TbLUrfpBRCEEtlEbyauBxSmwrpv4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=37jjqz4r4uz3miNc2xoQC2QB4AssDzUvqVm7Nyf1CNc=;
	b=BYHx3JVl8G0g+dKpWylDqj1ObvkuyridxbL5yReoc2DpEZfTQJ7JtbkRgmqCREXgkym4
	 9wtBvqfO4O2WqF3ZU2Yhm/iZW2/DHvdAa5Vp2s7oAlgs/HqUwrvNztfzM0ZxR7HnSa3M3
	 MFKuVgPrcai7X2PSv+tFo2Bx2eqLOXWI8dIuUyJosn3D9cYEVuBHvevI8/yN1AKQmgVcN
	 m/R1VY9Hi1TykdhjduSvZTnU8Ik93IJDCQEiBJ4/9oJbZa4lHbDH7/DzH94JH9EQyh5t1
	 Wfz4cgr4+OGZtafwjkfLuZkhNPgP5a959ek1HdXrHwpvcv+lAtTKwDVDLnPZXvQpmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aqZNZ764;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87B5606A31D;
	Wed, 16 Dec 2026 16:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aqZNZ764
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470911F00936;
	Wed, 16 Dec 2026 16:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439542;
	bh=37jjqz4r4uz3miNc2xoQC2QB4AssDzUvqVm7Nyf1CNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aqZNZ764UNHAwbBb41J6VQkAd4Ye415C2UJczPbYCQcPZbjJ6A6r+ZSzdnZufJxNQ
	 BxBjHhrZBeWKL9pgXx2L2T7baJhO8vR7RGysmeVpnTebFNDxoRbKhoYwbL1DnzMVcq
	 S7j1jd98Q8unGKYf6c/NoLavR0yDibQ1EiVQjSCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ye Weihua <yeweihua4@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 717/986] ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
Date: Wed, 16 Dec 2026 15:49:36 +0100
Message-ID: <20261216145346.098379392@linuxfoundation.org>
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

Fixes: bafd7f07f398 ("ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
[ sashal: 6.18.y has the same leak from its own backport, bafd7f07f398; point Fixes: at that commit ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_asrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_asrc.c b/sound/soc/fsl/fsl_asrc.c
index f9aa1c4dd174b..80959587299d4 100644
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



