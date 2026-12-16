Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440218;
	b=pw9qlBvLPik44CUOZpGmyJYNwUXG2IcAmnqBdmbqiPg15aKl5Q90n+Yzl28dtla5Vuk3
	 /889giPW5SzdEN95JZcw4J8A/D3UTWny0AYcylX1MqNd6Yu1c6qNU49jJ2dMtIt8RgaCQ
	 OJmTnMFKYDZ2HHPiMxzZ5owG9eyZnGDcsCYGqUep4HUs5DYypBVmKP7yOvBgvTvf4a00v
	 lTVfzFVBThevulDBmNoAKeSgxPVfhvMO8X+sDuymjKqRwz5bthXeTmjb7L+/uvnKa3Pzp
	 9kzfLUp53XWs6UUEtu1LkfDtp/3N8KON2IXu3esrR/8LNBcRWJULyXf36qMkSdpPxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CaBK511OTLLjL9D7ymw0GyTk01Z27V0P9Hn12NDlwK4=;
	b=nu2emHYl3S/itlncjLglX1VL0fBQgaSrezerMJTxwka9e5UAYJ5Zlqz1xmJy2686uo7o
	 l66r/Ay+f1v+sooflT5nowR6O5a6m7qV/z72gPdfI5D4AjWbomWg/eEDQwJtJbL8HWwIq
	 0ZThR3qlwYICxco7/LgFMV900pdyt5OjPOvIlcZFK1Ng2XNrhxk/aYSmPtIHWosjqKYLX
	 4o/gPZxAYG0od33d5uiufTgDSzGlNLNaDFl999P/erqxyh8kRGtjCNFHECAA0t3aH0jYM
	 0RqEJdOYjLw3Acuw7qYR13QG8zjINY2MsEbXoTgonYwNR+79HwiPYEvr4APEhHhy66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a8YpuKcb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CBC60A383F;
	Wed, 16 Dec 2026 16:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a8YpuKcb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC24E1F0156A;
	Wed, 16 Dec 2026 16:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440218;
	bh=CaBK511OTLLjL9D7ymw0GyTk01Z27V0P9Hn12NDlwK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a8YpuKcbjNUfysCCHkHRvfu7NZNSYQvyLIqv5Q+0xA2mSZXO91jCHZ2vZ4VTEvOQa
	 kITk0Xb4K4fgXZOkwqAUb8ZFa40PW3kK3RZocvuGxyMk8c0kkiZmZ9U4v/Kta0qbJj
	 YShFgrK0BanIxcxATWNpIGLRGw5zkKQd80nvkUl0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 975/986] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Wed, 16 Dec 2026 15:53:54 +0100
Message-ID: <20261216145352.367936502@linuxfoundation.org>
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


