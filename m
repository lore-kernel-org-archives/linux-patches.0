Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385843;
	b=RiIkc6ibTok8Bxw8PCPa3rzL+cocdRrTRzJIGzkyxv5bCQ8zCHlAHaCTEViJezKN4cdd
	 zlbmCYFwyntrn2BFxEm3fhj4oVqcYvlpIJJPuXLoHg/gUzdrRDpfXZH5D0Nqf0TN0+zig
	 55Q15JQKcyur4tQ/RqhqUwjEIlufZZ9Bz2pns/ZP4qK6RzGLwgf9I5jE4Y4xJaIfgs2XP
	 0Xt1eNTEylQ7anJR7JORo+HTnk3Gmo50WZ2f5YjZBDEZdEIQpjq2OD7L0Zf8ClgYiXw43
	 16jksXmL01k+6wuvvEcKtf2O0llT5SwnHG1u6Y47smlT9F4J6M67lZyuWuKFBKbW0hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OFtnA/s/higQdhxU4UfGcweBW7BZOMiwF+JlF9PEcsI=;
	b=lNQXL2mDs8dW69t2AKxBc1GZ6v4R8GzYfFCcdCYoyeGmqixHfC9GISqub+Bw/QIVNN4W
	 pC3kKat6kIhJP13h8bn33eWXP+JcP65xCvjaD4qWQTzSZr5TfoN6v+aM/TuEqISt46hY+
	 5gmmc/+0PnhuzbKwpgOimjoqFE3Tl/nQaeboCcvJFiR7QEyQ21CKHAf5SsPlagCsAD+JU
	 QINkzxaeN0WfSEOd+XlcAzi4wRWVWyIKawfkrtvCl1+PzInXVsnZJEsdumbnKywDVAbap
	 t9O6dLpWi3yr3cllV+UNAOixqHVyyBaAMe+x2K+RW+tlHUpy0JJFSyMBZvKdcsZU2XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=geKwGBMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB45606A322;
	Fri,  4 Dec 2026 12:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=geKwGBMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901C51F000C2;
	Fri,  4 Dec 2026 12:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385843;
	bh=OFtnA/s/higQdhxU4UfGcweBW7BZOMiwF+JlF9PEcsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=geKwGBMB+EvN9pkkcZq3UBRH2YfHS+foEhWvK0KfFWf5iurvLkX1eqT3iZQczI0jB
	 4DDM4thQb1g2JBVUnuMtdBN5fxshgaWf33zdan9a9YsSUkd1RgOrqdIq9bR+XaqpGt
	 uq38FYoI2Q+CPMKtMBUptM7P4WxGBAZEHjv7vWfA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Huey <khuey@kylehuey.com>,
	Ingo Molnar <mingo@kernel.org>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Luo Gengkun <luogengkun@huaweicloud.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0713/1167] perf/bpf: Allow a BPF program to suppress all sample side effects
Date: Fri,  4 Dec 2026 19:02:20 +0900
Message-ID: <20261204100720.641463398@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Kyle Huey <me@kylehuey.com>

[ Upstream commit c4fcc7d1f41532e878087c7c43f4cf247604d68b ]

Returning zero from a BPF program attached to a perf event already
suppresses any data output. Return early from __perf_event_overflow() in
this case so it will also suppress event_limit accounting, SIGTRAP
generation, and F_ASYNC signalling.

Signed-off-by: Kyle Huey <khuey@kylehuey.com>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Acked-by: Song Liu <song@kernel.org>
Acked-by: Jiri Olsa <jolsa@kernel.org>
Acked-by: Namhyung Kim <namhyung@kernel.org>
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/r/20240412015019.7060-7-khuey@kylehuey.com
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index dcc4d4f07912f..d8b4e6e33a36b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -9718,6 +9718,9 @@ static int __perf_event_overflow(struct perf_event *event,
 
 	ret = __perf_event_account_interrupt(event, throttle);
 
+	if (event->prog && !bpf_overflow_handler(event, data, regs))
+		return ret;
+
 	/*
 	 * XXX event_limit might not quite work as expected on inherited
 	 * events
@@ -9767,8 +9770,7 @@ static int __perf_event_overflow(struct perf_event *event,
 		irq_work_queue(&event->pending_irq);
 	}
 
-	if (!(event->prog && !bpf_overflow_handler(event, data, regs)))
-		READ_ONCE(event->overflow_handler)(event, data, regs);
+	READ_ONCE(event->overflow_handler)(event, data, regs);
 
 	if (*perf_event_fasync(event) && event->pending_kill) {
 		event->pending_wakeup = 1;
-- 
2.53.0



