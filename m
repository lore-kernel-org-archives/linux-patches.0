Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436599;
	b=0Fs5HYx4QGPNfVCGOUEP5QLPCa82NSl77vaRokFGr9k2KmIIYZmEbfULM0qIyJ5MwVhO
	 zlD0j4stnlaI6D3WoOAlG90bDV31+A/lndIPuc1MESKx3wCWWKy3YInf3ll+WIfwYvnBP
	 tKLxszARhBtlPb2HBbYxoThHPtLT1fJ5rmMXtADQh2LC5rx1M1GjXhXJyvZVTwUogmUFK
	 Vsy50PSE2bmxZynZi0XWEYSg5sm1QpqDn/pbOBAPQW+O9l198+j/iUxsQMmAe/cAi3bvK
	 EdJtRLUWlzAktKLDV7P5h+LuzPkZ5O4C5v5iMxL55yNX2o8AyCi2IdQQpC3iHUQUbWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O64oVvedU4ihPUbrnWAZDt0JG9Ay91ddQDh7ull0bQ0=;
	b=sOe5W7rMpOOIETuFvsdFjnA2v4/hJEHm6h5k15Wh+lTEIEVYZeDuzeC8ZMVswyzDtSf8
	 IRSh4Micmx/AQZDyCTcALAytm5y4/wOVM8PlKNP5ww5H5b5LAAdQ6v3eDMKwbbsqO3+rr
	 xuzYED9gm/5KOcfdqCP1G/PEU4dXRPNj6ewNZQI1QjhCMvUHCtX0V296bSZROOOW7KVZr
	 QFs/2sezMUbF2CReDj750nycD/I+jPrG/pNCZpTkvaKfQD3EqfWWocNswkJXRslkq3QbU
	 TR8XYz5yr+kaLma3NRfEHJ7xclEAMNGOR61swrAe+JwHIcrqePmvLu+c61WhpSpS+hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wWHklnhd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5BB606A31D;
	Wed, 16 Dec 2026 15:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wWHklnhd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4198D1F00936;
	Wed, 16 Dec 2026 15:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436598;
	bh=O64oVvedU4ihPUbrnWAZDt0JG9Ay91ddQDh7ull0bQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wWHklnhdyMAX2SR6Z4txYNOB7qWa0m2KF8PTVSQGP9O0KhuQty5INmf4baY9QJE95
	 cLYGlCUCmHSD5MClk+iw7fkzsrSxgEw1TjTrphcEufCfOgeBb/EXPuH+F0gAcP23He
	 QhKc/Ep044jLPBq5NUUuBsTzmTjUdcF9M01X/zfA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1114/1124] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Wed, 16 Dec 2026 15:54:15 +0100
Message-ID: <20261216145410.778578900@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

[ Upstream commit 49bb2f84fec026377a55b3df19b992082ab541a8 ]

On x86, setup_detour_execution() redirects INT3 hits to op->optinsn.insn
as soon as KPROBE_FLAG_OPTIMIZED is set in optimize_kprobe(), before
arch_optimize_kprobes() patches the jump. A task can therefore be
preempted inside op->optinsn.insn while the probe is still on
optimizing_list.

However, unoptimize_kprobe() dequeues an optprobe from optimizing_list
directly with list_del_init(&op->list). If the last child kprobe is then
unregistered, kprobe_disarmed() becomes true and
__unregister_kprobe_bottom() can free op->optinsn.insn after only
synchronize_rcu(), causing a use-after-free when the preempted task
resumes.

Move the probe to cur->cooling_list instead so it waits for a Tasks RCU
grace period, and promote already-unused cooling_list entries to
freeing_list in optprobe_dispatch_generation() to reclaim them in a
single grace period.

Link: https://lore.kernel.org/all/20261212110432.59937-2-mhiramat@kernel.org/

Fixes: a30b85df7d59 ("kprobes: Use synchronize_rcu_tasks() for optprobe with CONFIG_PREEMPT=y")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/kprobes.c |   28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -739,6 +739,7 @@ static void optprobe_finalize_generation
 static bool optprobe_dispatch_generation(void)
 {
 	struct optprobe_generation *gen;
+	struct optimized_kprobe *op, *tmp;
 
 	lockdep_assert_held(&kprobe_mutex);
 
@@ -758,6 +759,19 @@ static bool optprobe_dispatch_generation
 				      &gen->cooling_list);
 	}
 
+	/*
+	 * Any probe on cooling_list that is already unused (e.g. unregistered
+	 * right after moving off optimizing_list) is already disarmed. Unhash
+	 * and move it to freeing_list now so it is reclaimed in one Tasks RCU
+	 * grace period instead of two.
+	 */
+	list_for_each_entry_safe(op, tmp, &gen->cooling_list, list) {
+		if (kprobe_unused(&op->kp)) {
+			hlist_del_init_rcu(&op->kp.hlist);
+			list_move(&op->list, &gen->freeing_list);
+		}
+	}
+
 	/* Advance cur_gen to the next generation slot */
 	optprobe_cur_gen = (optprobe_cur_gen + 1) % OPTPROBE_GEN_MAX;
 
@@ -1024,10 +1038,18 @@ static void unoptimize_kprobe(struct kpr
 				list_move(&op->list, &cur->freeing_list);
 				kick_kprobe_optimizer();
 			}
-		} else {
-			/* Dequeue from the optimizing queue */
-			list_del_init(&op->list);
+		} else if (!optprobe_queued_freeing(op)) {
+			/*
+			 * Dequeue from the optimizing queue. Because
+			 * KPROBE_FLAG_OPTIMIZED was already set, tasks may
+			 * have been redirected to the detour buffer via
+			 * setup_detour_execution(). Move to cooling_list so
+			 * the detour buffer is not freed before a Tasks RCU
+			 * grace period completes.
+			 */
 			op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
+			list_move(&op->list, &cur->cooling_list);
+			kick_kprobe_optimizer();
 		}
 		return;
 	}


