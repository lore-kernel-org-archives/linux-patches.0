Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441157;
	b=hlkJVJds3v13aGX670mwXnGp4fJrEzjnUxtDuunyxgUkeG104bzFttBi2w9Rl/5SroK9
	 8O+c4Bxhg5gXoeVm+85ELT6KdCLh0K8S8BoprijRFXdOQWDbKLyVJg1fXiBoLPm+7TkWg
	 LyR+DfG+j6wdx7bXRDr/iXvRtq1n0iHahFBR3F8bms2wpTWOuF0RfP6qLxWEB+D2HHdkw
	 0w+cMemImB543z+4Ez2keLwnKwOkk0nIP7CjLiCeAgz2+tbGPrfkpDWINB8Bq3GhoqGdL
	 OiOD/Q2pBKnUIfUD6+Mu4Cu9MvLbewwmJ4s314DTWuZyAej2caDCexQIIg2ydlPMmyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5nIBN/tgAoKRS/D579+DO+7DECjunpTL2243AH27HvM=;
	b=IOnr3q6Cac890RDM25DtbyuMKaaQZJbP/W1QUcYh11zZUVYfKv4LguN2hv5FVF376XU8
	 VhxKEojzGfnGwJHd/AI26nEe8mEqVwNIkpFXRupdb125oLS8v8mMXENpTo9sxmHPEqceH
	 PX5k+F5ZwsaT/iLZJLa5xSKs9VhudFbXr7M0tnkmA4cxqRfU+1mcftmx2/JVjN0nSafQL
	 Bn87sLlmGYVBKMwxpwtiqRQ4P0EYn3g9H/KZ5xPXzGSqs95ywD0JLUK9bsp+VrVoHK5+/
	 iqE32EhD1AHFPtneAGvgPaNZUaKJMnh2nR1iV3eD6YzILHZcwwDct13qeeS4j9XWR2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wzuxXn/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA489606A684;
	Wed, 16 Dec 2026 17:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wzuxXn/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DD301F01566;
	Wed, 16 Dec 2026 17:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441157;
	bh=5nIBN/tgAoKRS/D579+DO+7DECjunpTL2243AH27HvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wzuxXn/xHek6Y59VNnZpgl9vj83gWoX4LwDaE4UCPxRI+Ry/A3xiDxs5eC3SGOJFY
	 34zdarIsv6Fmg1f6hUmw2JEC2Kz7+CmV5UHJh+kZGFwZ6DwPZpq5Uc2kX6IMgci/Vm
	 kLOMmX3RBpWiBUEkd3wsgzKBi29mfS0i+xvNyUy4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Q8 <cipher.gnep@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 6.12 324/747] perf: Fix perf_remove_from_context() event scheduling
Date: Wed, 16 Dec 2026 15:46:34 +0100
Message-ID: <20261216145314.707810291@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Peter Zijlstra <peterz@infradead.org>

commit d095321349222961813333277881b3c74f10b17b upstream.

Q8 noted that it is possible to get into an inconsistent state when
using perf_remove_from_context() on a group leader event.

Specifically, when the leader gets scheduled out, we should (when not
destroying the grouping) schedule out the complete group, similar to
__perf_event_disable().

Reported-by: Q8 <cipher.gnep@gmail.com>
Tested-by: Q8 <cipher.gnep@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2469,6 +2469,7 @@ __perf_remove_from_context(struct perf_e
 	enum perf_event_state state = PERF_EVENT_STATE_OFF;
 	unsigned long flags = (unsigned long)info;
 
+	perf_pmu_disable(pmu_ctx->pmu);
 	ctx_time_update(cpuctx, ctx);
 
 	/*
@@ -2480,6 +2481,13 @@ __perf_remove_from_context(struct perf_e
 	if (flags & DETACH_DEAD)
 		state = PERF_EVENT_STATE_DEAD;
 
+	/*
+	 * When disabling a group leader, the whole group becomes ineligible
+	 * to run, so schedule out the full group.
+	 */
+	if (!(flags & DETACH_GROUP) && event == event->group_leader)
+		group_sched_out(event, ctx);
+
 	__event_disable(event, ctx, state);
 
 	if (flags & DETACH_GROUP)
@@ -2509,6 +2517,7 @@ __perf_remove_from_context(struct perf_e
 			cpuctx->task_ctx = NULL;
 		}
 	}
+	perf_pmu_enable(pmu_ctx->pmu);
 }
 
 /*


