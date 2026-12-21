Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868526;
	b=1NYk0NFnrz5bhCukdnjWQMttO5u+bxudbDuEjhIt+QElE6w4EZgwbvW46E4/7218oSH4
	 BEeoS5zjL1Ralj4WgzJHGZXM1kiraL+gkl7hniocF+Gf6o369SqOJdbiWnIj8WSZFooam
	 Swn7qAWK0xPmk/e8em2LtIsTG7iRpcp1jT7Em6xyA8GwFK0AspRiRtqDxMJQetrJQsK+R
	 9HzyGn+TliZOlgzM3paXTLBqQcqnQnMp+IzyuX5Lej9GunqEGSS6hqCV9wizf0n25uuJu
	 ZV6B/eEdYX1NMrCMGFvJ3cQ6za7ZD+2tuqYG6L3LvqIF1yAOccHxql0LG/S/p9FK2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z6miULRawDzlK4M9iwVD8QCHSSoWJLVNkIO0G0KX/gk=;
	b=40NG7ulrb5eyqKo/yLCQFBwdLRDtsaGMTHKfKoPNQIsbx17EEypNMnSoO2FGEdTm3gIC
	 7di/FGY4fsPtnaKCq5NKW50862R0bno4R0BJbglmgNxZJlKPJVe6vjEisbqAaw+8DbJEn
	 z3ja7oT5vL81uB8rpzBtqXtUJRrL41aujF2pz2aB53bTxIiTrh1Hu8EV8Qdk9NwDFNzD4
	 KZPM+xzG+Z2MLXLFQv8mNKQNPeMLFBf6swWjr+g6nK7QW4Ehc4p0LkzLuCbyg3TbaK++N
	 7IOJapwRrqrr23kkH1uGhZ3TrZJZY+S6am2pwNiEKaMfX6O+O7NBapFqYLzN47nCxPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JkoxgCeu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3016E606A31A;
	Mon, 21 Dec 2026 15:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JkoxgCeu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8778C1F000D9;
	Mon, 21 Dec 2026 15:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868526;
	bh=z6miULRawDzlK4M9iwVD8QCHSSoWJLVNkIO0G0KX/gk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JkoxgCeuAmS18mYWatUa0RWWtWkYdcF2O7u5wxYS8fLYwal0y6Vd51clQI0hPt3Pj
	 asZry5X/p/NWeaL9D2ETLFlJHpnoQSmnEmxgJXAQCBLjDbus5eZecCsZRm0L+ZnDKB
	 9FW/EmCb8L+kV3qu6WRBqYhETCbGXqX2XwqV7Pjw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 009/359] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Mon, 21 Dec 2026 16:48:29 +0100
Message-ID: <20261221155106.221419105@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit 4fa83c0b9e5f92462c01baa12a382bb9da289bbd ]

When kprobes_all_disarmed is true, enable_kprobe() skips clearing
KPROBE_FLAG_DISABLED on the target probe (or its aggregator) while
returning 0. As a result, arm_all_kprobes() later skips it and leaves
the enabled kprobe permanently unarmed.

Always clear KPROBE_FLAG_DISABLED on the target probe in enable_kprobe()
and gate only arm_kprobe() on !kprobes_all_disarmed, matching
register_aggr_kprobe() and __disable_kprobe().

To ensure no callback can fire after KPROBE_FLAG_DISABLED is cleared
while kprobes_all_disarmed is true without holding kprobe_mutex across a
Tasks RCU grace period:
- Synchronously flush cur->unoptimizing_list and call synchronize_rcu()
  in disarm_all_kprobes() before wait_for_kprobe_optimizer_locked()
  asynchronously drains pending optprobe Tasks RCU grace periods.
- Wait for pending optimizer work in enable_kprobe() and
  __register_kprobe() when kprobes_all_disarmed is set, before looking
  up probes or clearing KPROBE_FLAG_DISABLED.
- Serialize arm_all_kprobes() and disarm_all_kprobes() via
  kprobes_enabled_mutex so concurrent debugfs writes cannot interleave
  while wait_for_kprobe_optimizer_locked() drops kprobe_mutex.

Link: https://lore.kernel.org/all/20261212110432.59937-4-mhiramat@kernel.org/

Fixes: afd66255b9a4 ("kprobes: Introduce kprobes jump optimization")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 66 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 60 insertions(+), 6 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 6a413a8a322c2..e5867faeac6f3 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -873,6 +873,24 @@ static void kick_kprobe_optimizer(void)
 		wake_up(&kprobe_optimizer_wait);
 }
 
+static inline void flush_unoptimizing_kprobes(void)
+{
+	struct optprobe_generation *cur = &optprobe_gens[optprobe_cur_gen];
+
+	lockdep_assert_held(&kprobe_mutex);
+
+	if (list_empty(&cur->unoptimizing_list))
+		return;
+
+	scoped_guard(cpus_read_lock) {
+		guard(mutex)(&text_mutex);
+		do_unoptimize_kprobes(&cur->unoptimizing_list,
+				      &cur->freeing_list,
+				      &cur->cooling_list);
+	}
+	kick_kprobe_optimizer();
+}
+
 static void wait_for_kprobe_optimizer_locked(void)
 {
 	lockdep_assert_held(&kprobe_mutex);
@@ -1439,6 +1457,11 @@ static void __init init_optprobe(void)
 #define wait_for_kprobe_optimizer_locked()			\
 	lockdep_assert_held(&kprobe_mutex)
 
+static inline void flush_unoptimizing_kprobes(void)
+{
+	lockdep_assert_held(&kprobe_mutex);
+}
+
 static inline bool unoptimize_kprobe(struct kprobe *p, bool force)
 {
 	return false;
@@ -2073,6 +2096,13 @@ static int __register_kprobe(struct kprobe *p)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before looking up or enabling any probe.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	old_p = get_kprobe(p->addr);
 	if (old_p)
 		/* Since this may unoptimize 'old_p', locking 'text_mutex'. */
@@ -2864,6 +2894,13 @@ int enable_kprobe(struct kprobe *kp)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before clearing KPROBE_FLAG_DISABLED.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	/* Check whether specified probe is valid. */
 	p = __get_valid_kprobe(kp);
 	if (unlikely(p == NULL))
@@ -2876,13 +2913,15 @@ int enable_kprobe(struct kprobe *kp)
 	if (p != kp)
 		kp->flags &= ~KPROBE_FLAG_DISABLED;
 
-	if (!kprobes_all_disarmed && kprobe_disabled(p)) {
+	if (kprobe_disabled(p)) {
 		p->flags &= ~KPROBE_FLAG_DISABLED;
-		ret = arm_kprobe(p);
-		if (ret) {
-			p->flags |= KPROBE_FLAG_DISABLED;
-			if (p != kp)
-				kp->flags |= KPROBE_FLAG_DISABLED;
+		if (!kprobes_all_disarmed) {
+			ret = arm_kprobe(p);
+			if (ret) {
+				p->flags |= KPROBE_FLAG_DISABLED;
+				if (p != kp)
+					kp->flags |= KPROBE_FLAG_DISABLED;
+			}
 		}
 	}
 	return ret;
@@ -3405,6 +3444,17 @@ static int disarm_all_kprobes(void)
 		}
 	}
 
+	/*
+	 * Synchronously unoptimize and disarm any disabled or unused probes
+	 * still queued on unoptimizing_list, then drain in-flight non-optprobe
+	 * handlers with synchronize_rcu(). Optprobe Tasks RCU grace periods
+	 * are drained asynchronously via wait_for_kprobe_optimizer_locked()
+	 * without holding kprobe_mutex, while enable_kprobe() and
+	 * __register_kprobe() wait for it before clearing KPROBE_FLAG_DISABLED.
+	 */
+	flush_unoptimizing_kprobes();
+	synchronize_rcu();
+
 	if (errors)
 		pr_warn("Kprobes globally disabled, but failed to disable %d out of %d probes. Please check which kprobes are kept enabled via debugfs.\n",
 			errors, total);
@@ -3416,8 +3466,12 @@ static int disarm_all_kprobes(void)
 	return ret;
 }
 
+static DEFINE_MUTEX(kprobes_enabled_mutex);
+
 static int kprobes_enabled_set(void *data, u64 val)
 {
+	guard(mutex)(&kprobes_enabled_mutex);
+
 	if (val)
 		return arm_all_kprobes();
 
-- 
2.53.0



