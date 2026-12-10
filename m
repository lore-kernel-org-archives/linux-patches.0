Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916187;
	b=cSOT3eavCQDZzMBqTzH5KW2WTOuIxUwKG+dDXxi79DbVGSObpgHIW/fFFp9zeysF6XhH
	 7RuHiS/QIw8MbFr65XJAJiL2kH71KPU69LEoM290Mth1L0URdGdX2H4/0JI0LI+D8IA7r
	 rLm9u7NiZPdwLXDnrMIZH2tOkh+Dkr/iFH5lQqtW2yVfg+y1lAz6fuPpdwd2/gceB/TlI
	 E6Qw+pH0ke8Ma78jFaVv/+Mj6HkIvqGakHk4Zu2Ftbz7aLH3Pm0AupVSjd1EsNzUKpM/a
	 ED/JSmgSbRsxbkeVb+mhEG6iqH8DJNACvS1m+a8ovmVu0fHu2VCloZazG+L2YvTKZ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bUXK1mKMBAkJSVIPps2CQ22NSHTSCxcwH27ZZJ0GRFQ=;
	b=Aw+CUylQZtbko3uDWuuDzBSucsNLN2Fgi5gkSeM6VsZRWq+g1kdT7IEoF8HbUhtZ2FHu
	 wxqlz03x1sgCisOi/ZtU/VylE/2VYqY9hetC7DD1alrY7hWLmYs4U2Y2qwDat6F00EdHQ
	 2hKekhusDyW44YtS4PsIbTMMCeZYh8xSm+6zBnoYXOCFDKkhmrduxDBZESHsntPOOZrnq
	 tvZfA568ql0Vkf4Bilscuw3gLYLMqTYSb09p5h+E7kzEfcw0g2i3cJ5S/Gho6ney/fNhS
	 tggfahdsQHlLOWUBokWB1ksVaknIr+ohtJ3niCtYsKSvRVROArIzBdB+Y72/9ZOB3cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xi3K4IhD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3243B606A31A;
	Thu, 10 Dec 2026 15:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xi3K4IhD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 712BF1F00936;
	Thu, 10 Dec 2026 15:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916187;
	bh=bUXK1mKMBAkJSVIPps2CQ22NSHTSCxcwH27ZZJ0GRFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xi3K4IhD27cpmuBsPZX2Yd6RV8+jU0E5BxZu8AJEocY2yagci0GlcZcQGbREK7NZk
	 d2Y0UbblYdp3C4WF06Tokp/W+r66VovsF25n+w9kMEo1lqvzS2jEvC0lZGniXOX0jH
	 dhOrskoyVNpwSnQ0WX+bLW99sc+M90sBystLFl30=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Ben Segall <bsegall@google.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 290/502] perf: Fix racy update of cpc->hrtimer_interval
Date: Thu, 10 Dec 2026 14:37:18 +0100
Message-ID: <20261210134030.860848274@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced this_cpc() with this_cpu_ptr(pmu->cpu_pmu_context) because the per-CPU context is stored directly. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index f7eb5463f3dc9..b13ec533a4388 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1162,9 +1162,14 @@ static int perf_mux_hrtimer_restart(struct perf_cpu_pmu_context *cpc)
 	return 0;
 }
 
-static int perf_mux_hrtimer_restart_ipi(void *arg)
+static int perf_mux_hrtimer_interval_ipi(void *arg)
 {
-	return perf_mux_hrtimer_restart(arg);
+	struct pmu *pmu = arg;
+	struct perf_cpu_pmu_context *cpc = this_cpu_ptr(pmu->cpu_pmu_context);
+	int ms = pmu->hrtimer_interval_ms;
+
+	cpc->hrtimer_interval = ns_to_ktime(NSEC_PER_MSEC * ms);
+	return perf_mux_hrtimer_restart(cpc);
 }
 
 void perf_pmu_disable(struct pmu *pmu)
@@ -11543,13 +11548,8 @@ perf_event_mux_interval_ms_store(struct device *dev,
 
 	/* update all cpuctx for this PMU */
 	cpus_read_lock();
-	for_each_online_cpu(cpu) {
-		struct perf_cpu_pmu_context *cpc;
-		cpc = per_cpu_ptr(pmu->cpu_pmu_context, cpu);
-		cpc->hrtimer_interval = ns_to_ktime(NSEC_PER_MSEC * timer);
-
-		cpu_function_call(cpu, perf_mux_hrtimer_restart_ipi, cpc);
-	}
+	for_each_online_cpu(cpu)
+		cpu_function_call(cpu, perf_mux_hrtimer_interval_ipi, pmu);
 	cpus_read_unlock();
 	mutex_unlock(&mux_interval_mutex);
 
-- 
2.53.0



