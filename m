Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437962;
	b=jXZZQuDSLgFxv54TODgKfl52YaaikpLJZLl9qCD+gaHCgfPFqXVNKKav1VH4SAEFMAmi
	 2jxoRivW72d17onF2jbc6PlN9YPTm5s6tnQz/PmX0O8nPcpYdtVCaPhdCg2iwJWBCV7pb
	 SwNufYHisgqNbJ2F7EmEOqETxhcwZCYMj0ynyF8I01goZHARdDyJ1pDMYZKk4HmF8QGrI
	 jDwwvkoSZ85nbhXpz/cYCulRrlW0Yqqp3rLroqv7lv0RgY864++oHGkBsNYVXZ+G4z9Ng
	 /zknelHv+e5X9vD8qFL3SnBIguKHpJJEnYmB0+/EJzPddHcoTise4kDXgTXVcHsSAAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437962;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BSrckW1Bwp7UlosrEuShiaC6DyUHchKZ6GqtoOkCYDA=;
	b=h8mYRHatwZC6+T2VPJlrM9Hl1lhD+K6+S09ShG6Y5l/WOElMfPZAOYnRWon0O+Kmn7Ee
	 FXIui3wQQ8JRHCx3R9BjprmS4uxyx8mqwdQ/8VqM8Cz33cxaPvL8pjb+t57VWsVJjpzC6
	 HSfUsIvKN+2CYuEVYPOLryN5YLCU3hVGBNUUNRTxmeVkh8Xqcjok2MBNS1tLB4eQUDojS
	 h+XiNm+JXyR7DAFDiYKi73Bspvc0+d1nayXIFUfbqgyXbxT0/Emxwnv9Xvpor0YeyUWB1
	 QP8So0tHEe2VmWC4cbjsnKW1BjPaJ7C6JYfax2eFqyJXo4t8knENDLxsose7FxTgnfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K3dOZ3fC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FAF606A320;
	Wed, 16 Dec 2026 16:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K3dOZ3fC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32FA81F01567;
	Wed, 16 Dec 2026 16:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437961;
	bh=BSrckW1Bwp7UlosrEuShiaC6DyUHchKZ6GqtoOkCYDA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K3dOZ3fCfclX2Qz11zZzqaYdYRGszDoKoDXw4C8DzNr1qzc8tfgqVaJC5qk2gRRAX
	 pGW4fi4dxegTi8PsEZ2OX5q4ZG2TC02kawEl+T62xmTLeq9LVwFHoWnboV+6omVrbW
	 1IMWV/nH5qQnf1gsvey56ZXJrYxNDN7Nir2gyLYw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+6bf73c6ff8ad908c@bugs.sh,
	Weiming Shi <bestswngs@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 171/986] perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS
Date: Wed, 16 Dec 2026 15:40:30 +0100
Message-ID: <20261216145333.631589974@linuxfoundation.org>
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
index 5fcefc430d61e..6e3db2f37908f 100644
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
index 77a72239d9913..3a3d399810147 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -795,20 +795,28 @@ do {									\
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
@@ -819,8 +827,15 @@ static void perf_ctx_disable(struct perf_event_context *ctx,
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
@@ -828,8 +843,12 @@ static void perf_ctx_enable(struct perf_event_context *ctx,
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



