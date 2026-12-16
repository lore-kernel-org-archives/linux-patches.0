Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442007;
	b=UOTL1eEH8Xom5HKc4sT6Ex3uu+UzlBnUIGV0qrdHBsC7I3sYCUJTfulqF0s/zIaunJa/
	 BaXgeU5mlCY3KNLXFOSkLpnoLnNnhnI8LzO0yJ+El0ykSKhYR3jaSwO+1FFo84F0TgECM
	 dSeUcFVYvJPs8rcBaSgf9DwNS9JLXc1EyZm7TScTRlGoScce3ijMYKZjfDTxQkH36fL+g
	 9v1ioISy43NvHsMLOo6vgdAH/lMg0yaxLlSyTOAwoaTdVQdifnM8SCYxBddLAQujzpEpB
	 CYr47pG+ptTmIbXT3gAyCf9UR9S+iHpIppVTUEHuYvbdHR8OZvpfK2UGPfw9aYn3OUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P0vtBfYJaOrGpn1iBrBG52ondpRXgmQgnpOAHnt3T6I=;
	b=C9VGNNNt46129eCmBhXZKxn7mEc/F9I940OQ6hQW/du41wbbIATg8a4xkT/EwZF4Pghp
	 ebcJs01RD+VpjQODr3q5rswe5/VhPop30TU9L7d7ztR7KFdLdbaEloE5dijejbVXftcJQ
	 gVNPaOC4LMZ39MHduNbLvyvOT62+D8/D0foISG95G5/Dmql/HbZ+loaq8mS3o6enV2hzy
	 0VF6G0Bw3mhvW8Dn3SVlG8QCskXqqY8KD30HwdQpGFr1e//jR/Nzq89Oef+7uX+5r8xna
	 211UpVXXv+/eNhDqrX5I62fyyjDMIH8EtfUE1Ai2Qz8WAdP7VPmMUWaSBGytqE46kgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j2imclU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D833606A321;
	Wed, 16 Dec 2026 17:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j2imclU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8106E1F01568;
	Wed, 16 Dec 2026 17:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442007;
	bh=P0vtBfYJaOrGpn1iBrBG52ondpRXgmQgnpOAHnt3T6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j2imclU92MGM9u47zvgDzitpK47AaEFegVfFXbUDRR5DqrsP8VtvYkH3/DVdsQsAV
	 4b2qMuk4kHZgGUp3LICWR67StizCG5utdniTcwzzbmqWboYt2zwfqzjTbOp2TCRaEJ
	 K85GYh9drmI1Rb/CZUqbEvjcYCTd6oF/T6CTyf2Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ye Weihua <yeweihua4@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 626/747] ASoC: fsl_easrc: fix lock leak in release_context()
Date: Wed, 16 Dec 2026 15:51:36 +0100
Message-ID: <20261216145322.418241841@linuxfoundation.org>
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

Fixes: f1d951e88699 ("ASoC: fsl_easrc: fix context ownership on repeated hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
[ sashal: 6.12.y has the same leak from its own backport, f1d951e88699; point Fixes: at that commit ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_easrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index 351a165e240d6..a00f905229c4a 100644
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



