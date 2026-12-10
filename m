Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917475;
	b=B2/S/65zXGOfHcKNyzo+8uvveNu0P/nXwifROZCZfwBxa7NViOaQIV1k2oTok85gUaDp
	 h2pA00AI4lebp0owHHIRhx9P4YM8p2GgtEYEC14mmFPR/McKBvwwQPlx6qKObCh8e4FF1
	 DV80k7zEvqZ/JzKAe41VfJVVHsua3dhE+8wtXyE4C673imrMr0bHsmnemuJ9Q4sHv9emz
	 mtETn7vdps96l4UKqHQsC//QVGVkvlmutoWLNl8KVBfkq9XQhbPk6IiqDc6G1v3XdtTiQ
	 /0klefDspSGwJbfzfWT9jF8l7zOdydiWVgBfxryf69G7+BbWodep35415mpvUX56yNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hBjP5iL9kDGHDWMizlCDCkg3YJIurdNe8+TbsR0tY8c=;
	b=SUO6FaMMbNbxCjd/3zS/SkNSRV+Ll1DRYwGgkp94OhE7KyLf5A3RjnL9YaFfXnx6ezXX
	 d1wydXr4mGZDH9L641qSfVB0AviEK1A9tsY/iR+sGgVaGLC0f86qXHfyB7BW+SCQPvt2W
	 Esh0vZR/Aq1wXb0dRsIGZY8lQ/e42NX46FGhPCB5M+ymvrbbRd6QupsBZpsj49HcewVq/
	 4R0q1YKT/HH+AtlqC5oSI6vabcWsPfwEv/4oFYXSfInzROS4GUtnlfqPcdwkylr2EGmLF
	 qoUbDo6nwXQMfNdxPqAL9ov+3YBNouwg7q36NRQdYX171Zu/6jlCdbM8aTJCTXsXXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fI16e3VO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A427606A31A;
	Thu, 10 Dec 2026 15:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fI16e3VO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7A71F0092B;
	Thu, 10 Dec 2026 15:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917475;
	bh=hBjP5iL9kDGHDWMizlCDCkg3YJIurdNe8+TbsR0tY8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fI16e3VO8gj8B2ErmxDSWQfzm3n80rXp1wZ6GLLENlzGE/E5JpK+an0vTC4QJ+JTb
	 Ir60gWsocfM5TvucuMlSSMLyI4rxL1G0K9A55rWjB1ixrHOGV29x0gnD1rlB0yrwwB
	 qY6wITPKsHo0XxmckysQQwp3U6aCVhNLuJum8IY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Ben Segall <bsegall@google.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 244/443] perf: Fix racy update of cpc->hrtimer_interval
Date: Thu, 10 Dec 2026 14:37:27 +0100
Message-ID: <20261210134026.615145966@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Benjamin Segall <bsegall@google.com>

[ Upstream commit 3bbd85b2f67aff58f2cbec9a7fb705677b94473b ]

Updates to cpc->hrtimer_interval can race with reads either in the
hrtimer itself, or other calls to perf_mux_hrtimer_restart. This is not
exactly expected to be a common config change, but it's easy enough to
fix.

Since there's already an IPI to each cpu to restart the timer, and all
reads are with irqs disabled, just move the update onto the target cpu.

Fixes: 62b856397927 ("perf: Add sysfs entry to adjust multiplexing interval per PMU")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Ben Segall <bsegall@google.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://sashiko.dev/#/patchset/xm265wykhyrv.fsf%40google.com
Link: https://patch.msgid.link/xm26se1ihlqb.fsf@google.com
[ sashal: Replaced this_cpc() and cpc with this_cpu_ptr(pmu->pmu_cpu_context) and struct perf_cpu_context, and renamed the existing restart IPI function to the new interval IPI function. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 135cddab253ec..412a8b68f8bdd 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1138,9 +1138,14 @@ static int perf_mux_hrtimer_restart(struct perf_cpu_context *cpuctx)
 	return 0;
 }
 
-static int perf_mux_hrtimer_restart_ipi(void *arg)
+static int perf_mux_hrtimer_interval_ipi(void *arg)
 {
-	return perf_mux_hrtimer_restart(arg);
+	struct pmu *pmu = arg;
+	struct perf_cpu_context *cpuctx = this_cpu_ptr(pmu->pmu_cpu_context);
+	int ms = pmu->hrtimer_interval_ms;
+
+	cpuctx->hrtimer_interval = ns_to_ktime(NSEC_PER_MSEC * ms);
+	return perf_mux_hrtimer_restart(cpuctx);
 }
 
 void perf_pmu_disable(struct pmu *pmu)
@@ -11301,13 +11306,8 @@ perf_event_mux_interval_ms_store(struct device *dev,
 
 	/* update all cpuctx for this PMU */
 	cpus_read_lock();
-	for_each_online_cpu(cpu) {
-		struct perf_cpu_context *cpuctx;
-		cpuctx = per_cpu_ptr(pmu->pmu_cpu_context, cpu);
-		cpuctx->hrtimer_interval = ns_to_ktime(NSEC_PER_MSEC * timer);
-
-		cpu_function_call(cpu, perf_mux_hrtimer_restart_ipi, cpuctx);
-	}
+	for_each_online_cpu(cpu)
+		cpu_function_call(cpu, perf_mux_hrtimer_interval_ipi, pmu);
 	cpus_read_unlock();
 	mutex_unlock(&mux_interval_mutex);
 
-- 
2.53.0



