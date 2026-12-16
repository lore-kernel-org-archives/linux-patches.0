Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445470;
	b=Hk4x85+XQfJ5obRQpE1sGfABQmq8IitAsXaFWOgnw1JhqjhsNkxax5PHdV/PhdpKVFlv
	 Q5Faw1RvrsTH+EDT/GPEvjnJQ5qIfljKf7o1fZFtFnpJCwlg0X3kMJwhvZgQEhCkT/abC
	 PBrIABrCcKiHVJGlBO2j1qdvpwuaInOjvxmGPdYo0hMqVWZKBez5NxazlswrBXKu6PXPL
	 DOAA4JafsmOVnXObZ9CaZY7SVN+v0i3HZhpZEbGj02G1mh+4qAglYxW5fq235sKXFNviH
	 pr5hsYP/gDpbMQwezXNytT4/SP6pdXsx7FDilYVDyRaQ+XbHGdOkx5bfyvLt2P7RYWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dkA4ZgIiYv8Obj8OTBt/Eo4BiCwHl6aW1BELxVJj1ok=;
	b=mm4eIqvHSmyPjBdby9PgNZ8rc2O4YYgn281joXNTY/4tcTar0C4bxFkoY+VGC5Ul/Iv2
	 OhmA8u+aKpx2TjigQLIH6DGSnuorc2T7Ko5qZ/wCQnpIIFMRpfSmsXdTxhTYYwsmlbfrp
	 cHAO7/Ux6X89JLS1UyTeYOftGGFFhTtSRnxJbRLGHWdj74jh5qwyJyP0ltz1Ypt6deGXQ
	 YtuB4TDPKgLJihmd70tBSHM5rFi/DXFx72XXrUkVT/Trj3zOwwKV+Z7eJyEOTfoznozjF
	 hIy9S8dxJO6Yi1t77JtqAhh2GCG6RW3nmGFgKby9X4/seAHr1lRif4/fppumN+BFb3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SKlFRJxu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E86606A31D;
	Wed, 16 Dec 2026 18:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SKlFRJxu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6C81F00936;
	Wed, 16 Dec 2026 18:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445470;
	bh=dkA4ZgIiYv8Obj8OTBt/Eo4BiCwHl6aW1BELxVJj1ok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SKlFRJxuXRlxnyfb9wg/YqvxV2yNvrRB7VhfYh3L68A09ZYH+zIHajo273yug6lUG
	 6bAMNhlnAjepb8ytXA7GSXcCP7P3BUTZpfpxQxUHxSO0R/TGVMQozwHv/etmVIgtjD
	 Yo9pT9qQGFA5VBl6pGKyiX7D/NXhDnmc2F3oNQUo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ye Weihua <yeweihua4@huawei.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 472/540] ASoC: fsl_easrc: fix lock leak in release_context()
Date: Wed, 16 Dec 2026 15:52:09 +0100
Message-ID: <20261216145259.299585069@linuxfoundation.org>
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

Fixes: e8b3bab439cf ("ASoC: fsl_easrc: fix context ownership on repeated hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
[ sashal: 6.1.y has the same leak from its own backport, e8b3bab439cf; point Fixes: at that commit ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_easrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index afdf0a5e65a98..9ce7e9539a312 100644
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



