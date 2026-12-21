Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869415;
	b=Y+zGoZd8wobAy93ZTOjExs+9hxVk+cNPAoTA/GUzh7ro4iMzrQIpnIzIy91GkPanCe0M
	 7v+iiwo203P5CGRAVVNZn/0N07vtESpYjTcZQO7qfJHq1dIXRpz5o+1ws54JPf9tEkRiZ
	 nyu4BuGU1CKIbT162lk0cRxw7HQh7dOCa1tBE5rhOua3yRu81vk+4Muf5qCbQoKhKnWXx
	 K8PTqBhvTlt5uFz/yOtN+CgaCRPuNmwTP8EK3T+UrNmOcvQsuDtPyxNm7kNk/+/xgg6mn
	 KNu6uIDkiJFaZ/qEpFWga8Ehh556rZ4vEc8R8bZnXacRYWieERQhiMDfcduM2B3mLjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JVKeE3fvZ2UgQUj7O3DZ7cYMbbc+G7Wf+cmX6W9GFf4=;
	b=MkqfREdqZ76JguVHyuEkMjnBUkyymeflhURXHrJWGC4xbvKbUxP58odpzqvV6VKYHtX/
	 pZDBw3S5y2VuGmIBS992F/q2gnjaIb+Z4ZBXHYEDRA+Cd9ChBKUEFuEVh7Ay/Wj08r/Tf
	 zp6tob0PT1y40y8/lFLO9djd6ViZWUMlSznh/yLHC9jMHjZAJptdV2i1o9yUWFk/LRLot
	 WIjjg/EgSVDYCRyIwmvAtKZBF3QSq1fW9wqOM+/ZpLJKorskZVU05PYyNFWn8GY7jwWZ4
	 +dTmmJc2fYiHacBi9ZrlNGzEMjfseWU3i93odBbuw0mVv9gedEWXO5Nev+SKZetNJ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y68Jkgzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B28606A333;
	Mon, 21 Dec 2026 16:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y68Jkgzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79D91F000D9;
	Mon, 21 Dec 2026 16:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869415;
	bh=JVKeE3fvZ2UgQUj7O3DZ7cYMbbc+G7Wf+cmX6W9GFf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y68JkgzdvnprhCkORS4tdccEwGsvB5/pJtMPzZ0yZaujmFmGpawfLn42P60airKQk
	 JchfMzlhCKEuh2AaPuNkk90lTFvNDqQ9zJlpJx9oz5JO/KKSREGivVUXVs4J+6R5J1
	 hiSAwhsJeKB/U/Rn8GK4IrQQLgnGReIjwF9e/gDw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuba Piecuch <jpiecuch@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 003/336] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning under core scheduling
Date: Mon, 21 Dec 2026 16:49:04 +0100
Message-ID: <20261221155103.392370320@linuxfoundation.org>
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

From: Kuba Piecuch <jpiecuch@google.com>

Stable commit 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced
idle in put_prev_task_scx()") (upstream b7d9c359e5cf) gated the missing
SCX_OPS_ENQ_LAST warning in put_prev_task_scx() on
sched_cpu_cookie_match(rq, p), assuming a forced-idle CPU always has a
cookie mismatch with @p.

Core scheduling can also force a CPU idle when both @p and the core have
cookie 0. If @p is an untagged sched_ext task with an expired slice, a
cookied task is picked for this CPU (from a higher class or the local DSQ),
and an untagged task on an SMT sibling wins the core, pick_next_task() sets
rq->core->core_cookie to 0 and skips sched_core_find() (core_tree only
holds cookied tasks), forcing this CPU idle. put_prev_task_scx() then sees
sched_cpu_cookie_match(rq, p) == true (0 == 0) and trips WARN_ON_ONCE when
SCX_OPS_ENQ_LAST is unset.

Replace sched_cpu_cookie_match(rq, p) with !sched_core_enabled(rq),
matching the relaxation in mainline commit d954004205c1 ("sched_ext: Fix
rq->core_pick corruption under core scheduling").

This is a stable-only fix: mainline made this change in v7.3-rc1 as part
of d954004205c1, whose remaining hunks depend on commit 4c95380701f5
("sched/ext: Fold balance_scx() into pick_task_scx()") from v6.19 and
cannot be backported to 6.18.y.

Fixes: 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index a18f1b7bf674e..022dff195024d 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2455,11 +2455,12 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 		 * ops.enqueue() that @p is the only one available for this cpu.
 		 *
 		 * Core scheduling can force this CPU idle while @p stays
-		 * runnable. @p's cookie then won't match the core's, so skip
-		 * the warning in that case.
+		 * runnable. @p's cookie then either doesn't match the core's
+		 * or both are 0, so skip the warning when core scheduling is
+		 * enabled.
 		 */
 		if (next && sched_class_above(&ext_sched_class, next->sched_class)) {
-			WARN_ON_ONCE(sched_cpu_cookie_match(rq, p) &&
+			WARN_ON_ONCE(!sched_core_enabled(rq) &&
 				     !(sch->ops.flags & SCX_OPS_ENQ_LAST));
 			do_enqueue_task(rq, p, SCX_ENQ_LAST, -1);
 
-- 
2.53.0



