Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869508;
	b=VS5PlYcaa+KzjXVKWVDg8EgJK13vGd92U4vVf2uKCDxAj63IYjFBJ90knDC+THd1ZGiO
	 EMbJyKVcAODvJzq/X7eY+t2AugamCoo3SvmAZAnikIGa4PU9E1kYqzG4wnPZWcMy32lpW
	 CtT2mUo5LyZHCVMwLqYcokouOlLAOGz8opZITjScK+pjS1GNNDD1yfyG9xgPPRCzEUvoG
	 nLUm2GMJnemC/g4whrLUWEzR6NDOPXw9ADl5jUj3BDxRbh9ykgrgI3yZPHzEuBxhl9TUT
	 ftnH5F07mKx3t9ifCyCT8aVv8j9B3QVUKrRI9UN1T1H7HIufD5k2w0aF93nulG3QrHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iULoy03Wo8fRb/m//QXhgPG/kTaJuhxyzzoAdw5hclc=;
	b=U93VX4QlPdAseiT3BXgepHFq8T2S+dwPE0PAty95cCD9kmj5+BNtsscTp6RSWL6XR6Zn
	 TPu+PmmXwOCSH5cx6Yd/fXjuCdCmAEvnrVGkB8xbPdirU2bt41/gy2s2YXVEdG+p93TPj
	 pOJgo9KbwM+58o2PI69oWHq9Y+bjTgJjOfOmo5YoZw2BvFAqwmIinB8qFQVj1AugqYFF4
	 u+P5KXXcZf0JjFNrfKsapMD6zT/OLMmxjZzw3UmET8g2BtZ2SJ6n/tHLHYdq6ciectYfB
	 np114n6HqBN6nwoCNltRMIr0OoEWO0+E0SOzuguMMHXzSu7QRbORRtaynDJgUl/7uFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bnfFShh1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582DB606A31A;
	Mon, 21 Dec 2026 16:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bnfFShh1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0391F008B3;
	Mon, 21 Dec 2026 16:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869508;
	bh=iULoy03Wo8fRb/m//QXhgPG/kTaJuhxyzzoAdw5hclc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bnfFShh1D6pi1TaV0kJqVX00ILh6AKcE90qPRNzJFKTY/d6zSunWJNqZZ0fAXJXUo
	 P7UVoJv3tkzk5pDUrhjacr+pRNJZa+UnYwL7+MHJwnt3TzWg0NW5gMOW0/agPAciKv
	 cWhgG8oXCc6WqZ3PDrEo7fgi2H4byg93DdQf2MAg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 6.18 063/336] perf/core: Fix stuck rotate_disable on fork() inheritance error
Date: Mon, 21 Dec 2026 16:50:04 +0100
Message-ID: <20261221155104.792899187@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

commit 89c272030b677ec2ce0c61030f825ef92312ab4a upstream.

Before iterating parent_ctx->flexible_groups in
perf_event_init_context(), parent_ctx->rotate_disable is set to 1 so
rotate_ctx() will not modify the flexible_groups tree from interrupt
context while sleeping allocations run in inherit_task_group().

If inherit_task_group() returns an error while iterating
flexible_groups, jumping directly to out_unlock skips resetting
parent_ctx->rotate_disable to 0. Because the parent task survives the
failed fork(), rotate_ctx() permanently returns early for parent_ctx
until a subsequent fork() succeeds, starving overcommitted flexible
events on the parent while perf_rotate_context() continues to trigger
on every multiplexing tick.

Break out of the flexible_groups loop on error instead of jumping to
out_unlock so parent_ctx->rotate_disable is always cleared under
parent_ctx->lock. On error, inherit_task_group() either leaves
child->perf_event_ctxp NULL or clears inherited_all, so the child_ctx
cloning block is still skipped.

Fixes: e7cc4865f0f3 ("perf/core: Fix event inheritance on fork()")
Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261214143451.3517877-1-irogers@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -15095,7 +15095,7 @@ static int perf_event_init_context(struc
 		ret = inherit_task_group(event, parent, parent_ctx,
 					 child, clone_flags, &inherited_all);
 		if (ret)
-			goto out_unlock;
+			break;
 	}
 
 	raw_spin_lock_irqsave(&parent_ctx->lock, flags);


