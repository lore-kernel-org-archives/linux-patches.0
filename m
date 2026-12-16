Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436260;
	b=NedS4fdotr1mlchgrNbtxcdOXtsBchDclIU41zYV0OzEG273idBepWJxrvH0omDkXwgh
	 BCOTx5SPI+c/t2P8Rj5YmMgItjOp7t+IVOwIOxieRdxRdWWISZjQ1zDu/P+/F79Lp7tWJ
	 KyBvMTjYoWuXw4wOe50n4aDygGaPQUGiV9kxI/0cXe9FKX/0VRT3hI9yV7SbBGj0XMvqU
	 X53LTAw8p9udSv9b/LTuO9tAJMKWbvZSE4WRQNv5NqGeTZZ0+Crte6ZDOprFz8vbzVi4e
	 Rav5ZlyQImwvcDJVOSjiAOpJ8iNo8AcpWeBjA3gMtaPokjpnXr7QzaxJSpUXkPaWIgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7fKC1ctOs0XHscPzhCT6kve147IQ9GoB78a5ZpWahbI=;
	b=wB5P6TO1lzOkmEngAZ+7XcPlui0bL1KQl4IIWxOb331jR6LrbWha1urojrmtXEhh/7wk
	 YVmyzf+MlaZKF6VzSipqHckeZUkVSnLsqf6RGAzeGXrXHxpfQOBuDfVL/DyTzG5dsB2/A
	 TtwvXBhsmQtclqFZkpzXIWib5ZopfT6Mj22ekJKfwL0A1ync95ZKis6Z7MKGTaohFF5/D
	 2IFffaJ9U0HXw3kAibbIwryi6mUucm+HdJrRUKpk1ZWL9FJ4tm7Hl1tB10BXqZX8qlN4i
	 GpgebLMdW15/ngrk75eXbFg1GRrXO5YNIK8TIPqZmvjxDZSahmTHa3SF0q6qIpe4meQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wlacshnq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BBD60A261A;
	Wed, 16 Dec 2026 15:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wlacshnq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2ABE1F01568;
	Wed, 16 Dec 2026 15:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436260;
	bh=7fKC1ctOs0XHscPzhCT6kve147IQ9GoB78a5ZpWahbI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wlacshnqtMV/7y7zAfJVpF0F569DTZlVS1mqEK+5SaNTqchuRZoamHqqt4bFXs2n5
	 Fwrc4LlNQqe65hflY+mBpAQS4UIm2OvgTR9z5PaGxqE/A/iKP9IAj4cLx/ckaboHE0
	 A1m7lQUi+p8bRr+jgsYdxsGMDIWozDNmyWEWSsgI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jay Hilton <jahilton@janestreet.com>,
	Gregg Leventhal <gleventhal@janestreet.com>,
	Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	James Clark <james.clark@linaro.org>,
	Leo Yan <leo.yan@arm.com>
Subject: [PATCH 7.3 0993/1124] perf/core: Use the elapsed period for frequency-mode period adjustment
Date: Wed, 16 Dec 2026 15:52:14 +0100
Message-ID: <20261216145407.661366139@linuxfoundation.org>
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

From: Jay Hilton <jahilton@janestreet.com>

commit 67b34211a9eb103aba474bc179fab3dd2912f07e upstream.

In frequency mode, __perf_event_account_interrupt() estimates the event
rate from hwc->last_period and the time since the previous overflow,
and passes it to perf_adjust_period().

The PMU drivers re-arm the counter before they call
perf_event_overflow(), and re-arming sets hwc->last_period to the
period of the next interval. The estimator therefore divides the next
period by the time the previous one took. While the period ramps up
from its initial value, each period is much larger than the previous
one, so the rate is overestimated by that ratio and the period
overshoots its target.

On an AMD EPYC 9655P running v7.3, sampling user-mode cycles at 11 Hz,
the period jumped from 21.9M to 2.3G cycles, 5.6x the target, and the
next sample arrived after 544 ms instead of 91 ms. When the overshoot
exceeds 8x, the next tick's perf_adjust_period() resets period_left,
and the cycles counted before the reset are not attributed to any
sample (145M in that run). Intel and AMD IBS show the same overshoot.
On Intel, intel_pmu_freq_start_period() hides it for the default
hardware events, but not for raw events.

Since commit 1734d98fbcce ("perf/arch: Record sample last_period before
updating on the x86 and PowerPC platforms"), the PMU drivers record the
elapsed period in data->period before re-arming. Pass that to the
estimator instead of hwc->last_period. perf_event_account_interrupt(),
which has no sample data, keeps using hwc->last_period.

This fixes the overshoot reported in the Closes: thread.

Tested on v7.3 with and without this patch, using the reproducer from
the report and repeated runs (user mode, 11 Hz unless noted). Runs
with the bug, i.e. a period over 2x the target or a sample whose period
doesn't match the cycles counted:

  AMD EPYC 9655P (Zen5), bare metal   v7.3         v7.3 + patch
    cycles                            50/50        0/50
    instructions                      50/50        0/50
    raw cycles                        50/50        0/50
    cycles, 4000 Hz                   10/10        0/10
    IBS (ibs_op, incl. kernel)        20/20        0/20
    max period / target               up to 7.0x   1.00x

  Intel Xeon Platinum 8468, bare metal v7.3         v7.3 + patch
    raw cycles (0x3c)                 49/50        0/50
    cycles                            0/50         0/50
    instructions                      0/50         0/50
    max period / target               up to 6.8x   1.02x

(On Intel, intel_pmu_freq_start_period() already keeps the default
events close to the target, so only the raw event shows the bug.)

With the patch, the period approaches the target from below, as the
low-pass filter intends (9655P, target ~411M cycles):

        period      counted    dt(ms)
          2371         1791     0.001
         11854        11880     0.004
      28341794     28341765     6.284
     251213029    251213027    55.579
     411087485    411087548    90.895

All perf_event_overflow() callers under arch/ and drivers/ in v7.3
initialize the sample data with the period recorded before re-arming,
so data->period is the elapsed period on every path we checked.

perf_event_account_interrupt() still passes hwc->last_period, and this
patch doesn't change its callers. Two of them run after the counter
has been re-armed, so they still feed the estimator the next period:
perf_ibs_handle_irq() when it discards a sample (user/kernel mode
filtering, the load-latency and fetch-latency filters, and the
zero-RIP erratum workaround), and powerpc's record_and_restart() for
an invalid SIAR. The Intel PEBS error path runs before re-arming and
is fine. We haven't measured the IBS discard case; if it's worth
fixing, those callers could pass the elapsed period too, in a
follow-up.

On kernels without 1734d98fbcce, x86_pmu_handle_irq() and
handle_pmi_common() still put the next period in data->period, so a
backport there also needs 1734d98fbcce.

The original change was written by an AI coding assistant in Jay's
session. This version, the changelog and these notes were prepared
with an AI coding assistant; Jay and I reviewed them, and I ran the
tests above.

Fixes: abd50713944c ("perf: Reimplement frequency driven sampling")
Signed-off-by: Jay Hilton <jahilton@janestreet.com>
Signed-off-by: Gregg Leventhal <gleventhal@janestreet.com>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Acked-by: Peter Zijlstra <peterz@infradead.org>
Cc: <stable@vger.kernel.org>
Cc: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>
Link: https://patch.msgid.link/20261117152351.1294050-1-gleventhal@janestreet.com
Closes: https://lore.kernel.org/all/CAFN_u7G94CC_RGL1La66jX+jRKHSJdAB5PKkTRSWrUvqhM48oQ@mail.gmail.com/
Assisted-by: LLM
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |   15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10783,8 +10783,15 @@ void perf_report_aux_output_id(struct pe
 }
 EXPORT_SYMBOL_GPL(perf_report_aux_output_id);
 
+/*
+ * @period is the period of the interval that just ended. PMU drivers
+ * re-arm the counter before calling perf_event_overflow(), which sets
+ * hwc->last_period to the period of the next interval, so the overflow
+ * path passes the sample's period instead.
+ */
 static int
-__perf_event_account_interrupt(struct perf_event *event, int throttle)
+__perf_event_account_interrupt(struct perf_event *event, int throttle,
+			       u64 period)
 {
 	struct hw_perf_event *hwc = &event->hw;
 	int ret = 0;
@@ -10812,7 +10819,7 @@ __perf_event_account_interrupt(struct pe
 		hwc->freq_time_stamp = now;
 
 		if (delta > 0 && delta < 2*TICK_NSEC)
-			perf_adjust_period(event, delta, hwc->last_period, true);
+			perf_adjust_period(event, delta, period, true);
 	}
 
 	return ret;
@@ -10820,7 +10827,7 @@ __perf_event_account_interrupt(struct pe
 
 int perf_event_account_interrupt(struct perf_event *event)
 {
-	return __perf_event_account_interrupt(event, 1);
+	return __perf_event_account_interrupt(event, 1, event->hw.last_period);
 }
 
 static inline bool sample_is_allowed(struct perf_event *event, struct pt_regs *regs)
@@ -10951,7 +10958,7 @@ static int __perf_event_overflow(struct
 	if (unlikely(!is_sampling_event(event)))
 		return 0;
 
-	ret = __perf_event_account_interrupt(event, throttle);
+	ret = __perf_event_account_interrupt(event, throttle, data->period);
 
 	if (event->attr.aux_pause)
 		perf_event_aux_pause(event->aux_event, true);


