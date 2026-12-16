Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442004;
	b=S+Rgu1+vt0EejsLiHWb+uXKVB7QS5l7iFZRZ697d88O03X3BLJ7h1keY8gzLEAEdMrnh
	 KIYaNADWJW55uNu502GwiIykSTPNlxkcWyrW9nipmvckyt4La/tQWFVhmVRGt2U+p7U1o
	 a7h2wRj/9IsEEdxS+udpaVeiBV0tr8JUpTwlLYO9FELGWkgNtpZS+/fNNs0YCh/a3R0su
	 JQtI6SLKrFHfzU7MjcHA8HIM4c9xe9SLADlpXECQhtnfKj3M10TS5FeEOUc08SM1maM+b
	 sN4WtvGTcMNK7KeAKJcyRrM1HFcE6MEZEHUp2/QtB/BR+lm+UhuhRhhVcw8Cd/NEgOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJ+Cx3lZ33145Kz46S7ltbBFoFNstFdVRVdkT4iyZZM=;
	b=SRZFwIP1EMnDiQnrslMnhkEa2h6SILgz3pyjCCwhktatKRduNsxjxCxuhj57izEUl9M8
	 y4VlzefmnUFwKrrUEeke+p0lRoHY8zMRVASD1lwoyV0fYoKnsk/IPpe5PqOera7R48BjL
	 eolNM7PKahc7JamSgEuibfX0Mq9+Z6DvEcMxiNXLZqxmgDuS8/GKTxjkIOdTyXpMEYYwd
	 knBN1G4qST0IEMqsVB7CxWioGuqUg8P7tpyn2rGXBaPhFLILZrfH/UNzzuDJQyg8twAGj
	 wt+WBExVbUH3KPLwNuj42S3gyU96WSgtkXqCAs0QSYbffHjZMdG10QsOMyf2ZIabTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MjDbY2hV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747E2606A329;
	Wed, 16 Dec 2026 17:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MjDbY2hV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB39F1F01567;
	Wed, 16 Dec 2026 17:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442004;
	bh=BJ+Cx3lZ33145Kz46S7ltbBFoFNstFdVRVdkT4iyZZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MjDbY2hVMZa+ha2SJI2leO/MIVZrt7Z3w3Lm42ROAkgUl7Uo6vjh52rm5mPbw5njo
	 IAQRJUJYZldY2leUMhWdf58X2WuF6kExqAaCOh1VsaVRS8tqPHKcSfAJj8p2MoiGPn
	 ZI9U9YKt1bxAvb+yfLfnVBPAW3Q7rQMUjtsZkC/k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ye Weihua <yeweihua4@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 625/747] ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
Date: Wed, 16 Dec 2026 15:51:35 +0100
Message-ID: <20261216145322.394909494@linuxfoundation.org>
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

Fixes: 7aa52274138e ("ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
[ sashal: 6.12.y has the same leak from its own backport, 7aa52274138e; point Fixes: at that commit ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_asrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_asrc.c b/sound/soc/fsl/fsl_asrc.c
index 73eee0f43ba99..2cda75e6651be 100644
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



