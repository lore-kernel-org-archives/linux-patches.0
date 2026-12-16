Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433435;
	b=pNs0q7ZDZQrDnMUn7ppoEITinr7d+WY3cF+Pwqy3Yey+sfKVSTQMFy304lKq+kL5Ll0Z
	 X4LQOCvX0uBhce/L0TxlPcqwdPvzf04Gn+NYlXTd6lQ5RpQoPNCw/UEptzJDq8zR6sVz+
	 PWl2xd7hsQNriyfLWVk20QjgnSWlh4hGp87U8fWIE7cyzbYY+htOGVydyrWP/p/60XXjn
	 40xNQtUQm+dgQK/lg4GMBP9rE+J3VmXn0kGaAGnBPzE/b9qKvUlF/IzpAAdC4R6S6oMRn
	 8BvCpm/8/n8cHo9TkloqNCgTF8q4NpH+Qps3Gp/MyK2SpHD30245MYIklV6c3R43fSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RgPhEZNQLkuKHjXaGyfvVNSAOwvMt4RuYu6/1jg2URM=;
	b=bgW+3j9BSaa4nvqKy0zyT9KvIeC8aKstPduJY/9h3ywXB2EkblaCYG3IMwqfob9je3gG
	 3VCkqCDfhwkMmIgcUEqyPGnRZRKjoRnno/3VG6BJzuwX8uYH8dD3eX1wsKp/skzlwTGYc
	 enJWK382Uop/XfOsU1SZxbB5JryK3y4Wglaxz4Cbx0swXOHCa83z374F6cdmBBcdDD0Lq
	 6jJLo6vK+T5Q6rnR+Ea2oclvAiruT+laCZvH5mgILTNMpDoYbJyRNxVBc+HyyKd1OZwqw
	 mu1guwwc1W8ECQCHaP/D409rsaTz66fEhtF5FAhNJ9Ee0yGyWA74IQstOZvLkFWfCYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="z/HorcCt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF8E606A320;
	Wed, 16 Dec 2026 15:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z/HorcCt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469281F00936;
	Wed, 16 Dec 2026 15:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433434;
	bh=RgPhEZNQLkuKHjXaGyfvVNSAOwvMt4RuYu6/1jg2URM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z/HorcCtSnbnm4sPmIpCv/YbtI7/6+zzTfJxk8GKrhZuNPx8vbeOYMVTQJkYYgr6w
	 AQyqPQNegtQEOPmMNjZCgDc0dbF6dRsfMQbu0vnm03nm1DOFEKU3h4PIQwW+i/Cg6y
	 ense6Bt5H5ycLgzy2oKajrsm4iL5+euGjzFqjJPs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+6bf73c6ff8ad908c@bugs.sh,
	Weiming Shi <bestswngs@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0165/1124] perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS
Date: Wed, 16 Dec 2026 15:38:26 +0100
Message-ID: <20261216145346.698794266@linuxfoundation.org>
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

From: Weiming Shi <bestswngs@gmail.com>

[ Upstream commit d4cfe088dab780abde3a00e0ae9c34a143aedfda ]

It is possible for the perf_skip_pmu_ctx() filter conditions to change between
perf_ctx_{dis,en}able()), causing an imbalance in perf_pmu_{dis,en}able()
calls.

Therefore mark the state on disable and keep iterating the same set until enable.

[peterz: rewrote everything]
Fixes: f06cc667f799 ("perf: Optimize perf_cgroup_switch()")
Reported-by: <co+6bf73c6ff8ad908c@bugs.sh>
Tested-by: Weiming Shi <bestswngs@gmail.com>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261208112650.GU2668564@noisy.programming.kicks-ass.net
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/perf_event.h |  2 ++
 kernel/events/core.c       | 29 ++++++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index 07b9d5a319996..051679f516672 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -973,6 +973,7 @@ struct perf_event_pmu_context {
 
 	/* Used to identify the per-cpu perf_event_pmu_context */
 	unsigned int			embedded : 1;
+	unsigned int			disabled : 1;
 
 	unsigned int			nr_events;
 	unsigned int			nr_cgroups;
@@ -1017,6 +1018,7 @@ struct perf_event_context {
 	 * nr_active, and the list:
 	 */
 	raw_spinlock_t			lock;
+	int				disabled;
 	/*
 	 * Protect the list of events.  Locking either mutex or lock
 	 * is sufficient to ensure the list doesn't change; to change
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4628b27895c51..91566db65000b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -807,20 +807,28 @@ do {									\
 	___p;								\
 })
 
-static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
-			      enum event_type_t event_type)
+static inline bool perf_skip_pmu_ctx(struct perf_event_context *ctx,
+				     struct perf_event_pmu_context *pmu_ctx,
+				     enum event_type_t event_type)
 {
+	if (ctx->disabled) {
+		WARN_ON_ONCE((ctx->disabled & EVENT_FLAGS) != (event_type & EVENT_FLAGS));
+		return !pmu_ctx->disabled;
+	}
+
 	if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
 		return true;
+
 	if ((event_type & EVENT_GUEST) &&
 	    !(pmu_ctx->pmu->capabilities & PERF_PMU_CAP_MEDIATED_VPMU))
 		return true;
+
 	return false;
 }
 
 #define for_each_epc(_epc, _ctx, _pmu, _event_type)			\
 	list_for_each_entry(_epc, &((_ctx)->pmu_ctx_list), pmu_ctx_entry) \
-		if (perf_skip_pmu_ctx(_epc, _event_type))		\
+		if (perf_skip_pmu_ctx(_ctx, _epc, _event_type))		\
 			continue;					\
 		else if (_pmu && _epc->pmu != _pmu)			\
 			continue;					\
@@ -831,8 +839,15 @@ static void perf_ctx_disable(struct perf_event_context *ctx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	WARN_ON_ONCE(ctx->disabled);
+
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		WARN_ON_ONCE(pmu_ctx->disabled);
+		pmu_ctx->disabled = 1;
 		perf_pmu_disable(pmu_ctx->pmu);
+	}
+
+	ctx->disabled = EVENT_ALL | (event_type & EVENT_FLAGS);
 }
 
 static void perf_ctx_enable(struct perf_event_context *ctx,
@@ -840,8 +855,12 @@ static void perf_ctx_enable(struct perf_event_context *ctx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		pmu_ctx->disabled = 0;
 		perf_pmu_enable(pmu_ctx->pmu);
+	}
+
+	ctx->disabled = 0;
 }
 
 static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t event_type);
-- 
2.53.0



