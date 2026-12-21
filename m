Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868716;
	b=oGeCpTStxVwEHuwrbK4SSc3FQ98ZNoqHWJPhusOtNvQLuKBM1BRSQ05RsJJaRPL6JPND
	 6a61flXYh7PCwE9tHh52eRbpzWuTz4eam6ftb414KMq5ywkVpBz0QSplKIXB51Y82Q8Pn
	 ve4wFSAzv9Gcy6Xiq4CBAr2djb3FRLycaxirjKT1kAX5dMzAOIDFH/13VF7I2fHLaTB1K
	 jUJG6prAlTf8YQs4ZM7kpo92AiQ8qowyjZ3gTcIGEaoAHUkt/KqtXpUxzZnV+XGbs+u8B
	 RVfbHuN/jSK52a11mYsdm/cncMCQtDhuMktPazHqfNpwgDeK1mwbVzQurnESybHGzPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QX+DX5OPA8EWbvhqP6NSXpVfFZ7rotS+pSqjhZKa+/0=;
	b=wvq6Jg/Fbu+4sHp0UPMDQwjxlOuntGtDXZwY3jM+dTHoiDDXz+FRppawx92LBx0i6uao
	 Ra/c8Szqrh9ZTrwnhYvY9O3aCsfVppD3oyWB1Qrptj32jhWsX5g9UI1KZA4k/2wF3WHTP
	 8tpO5ne1NfwDj+BHDBehndtSeK+tlgT5Z8EP5shDs8TO17EJe2GCzHo5g3I6P019NIy76
	 zXzXoDn3pVOt2/EfC8ps7kyqmXqPD8yo8Gv+lfe4R88VKGLh5lrAy52YuaCOtCKJRNCNe
	 LluoTwksIwAOlm9yURnV1oG2BsfvNrIllR35poTRFvOXpTQ/asg3Yq8s3e8xWMAN4fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LrtY7i+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9BB606A31A;
	Mon, 21 Dec 2026 15:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LrtY7i+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19D11F000D9;
	Mon, 21 Dec 2026 15:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868716;
	bh=QX+DX5OPA8EWbvhqP6NSXpVfFZ7rotS+pSqjhZKa+/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LrtY7i+7tZH5xBYo3JBCTIN5M03+63thR8gvuNVsJ9TPGEPZnxRhZdft8/AA6guUU
	 9ssorIHG/2PT1lpLt02AA3m40znxxkEOoQx7C2X4pSXR27db5EpFNjTyQCSAjMg6vw
	 wtyyJfXHyp9Y1GQH94NRP3Qta3228cF2CY8wtFg0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 7.3 107/359] perf/core: Fix stuck rotate_disable on fork() inheritance error
Date: Mon, 21 Dec 2026 16:50:07 +0100
Message-ID: <20261221155108.551429541@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -15298,7 +15298,7 @@ static int perf_event_init_context(struc
 		ret = inherit_task_group(event, parent, parent_ctx,
 					 child, clone_flags, &inherited_all);
 		if (ret)
-			goto out_unlock;
+			break;
 	}
 
 	raw_spin_lock_irqsave(&parent_ctx->lock, flags);


