Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439808;
	b=CSpWngeYOUmpG9Iq0qKJdL4Kv9bJl2GFO4Nb4lQ7o6daHtD/nO2gH/7BLofHPCgZEMsc
	 hYAevLwyxtwN9sv5MBEo7xhGyweyc3j20ggWidR4E8eG7S1+yoEmEqqfsyPcVSYCIMclr
	 fSIDTtXS/gRo68wd7fKjBMGWE8sqhI1RvCiIv3cZVqpyVbwXVs2PJErVV5VnNKeexrxUG
	 zufeHfipoO4WKaBBsyHzlQc9FaStE3Yq4QLtfJsi0fJ4V0+sNREqIAYVrSIpRffXrb51R
	 OLwg6x0AhPjJRv+DKTvS8ISsU+be3+nmk4EuRs6b7cEtlB5ETWW61r0gosYStHmKZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aPo80fIzIOWuWu6BDQiqOlFvhWHwv9ndVhAfbOIRC1Q=;
	b=YD6IOFsGQLPNhyWVKk6VZV4VEDFeI7vVZVKJ/NA2hwMdun+Sa5w5Ze5wK/M7v7cagBEs
	 iz7BgV2VDquOiYqM2q9QuqfBl1FiwEUGQKC7YxVuc75mEzW6OOcSWnhbQH4N9Pt3SIP/2
	 2RonDVRfc2osXB7YVLY1G8xusORxBUc5vXBaYtE7Q7kCrISlFlfuOi4jSc0vYgQAZicq1
	 9mzp6rzRo+FZoMIbIlvWpCEeZv9fz0rfEkU7hNrJKoPKqgGDl3svC19HjSxiIvRWcUpzB
	 61QMh/eSoS9bA2gfCNpt/G8g8QP+myAL3/mjNsifG/FfDjfrPlS+SCTml8k0clMeoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jdaUilq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2C6606A31D;
	Wed, 16 Dec 2026 16:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jdaUilq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EC261F00936;
	Wed, 16 Dec 2026 16:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439807;
	bh=aPo80fIzIOWuWu6BDQiqOlFvhWHwv9ndVhAfbOIRC1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jdaUilq3YZfj8XqA9FdQV8kdN82I93IdEHyPVcYen4peC/mKnqy1efNGXwNgnhdue
	 ZieMUaZNl6MdQZjGBhE+K4TDXWepUETHyROa7bXw4MOpk9z+awOQf46uTU9RoY6Vdi
	 Wci5F1frR8wdOYPQS+hCcMA1/vPeTcJvR8VAAgCM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	Dominik Maier <dmnk@google.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.18 827/986] perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
Date: Wed, 16 Dec 2026 15:51:26 +0100
Message-ID: <20261216145348.745119863@linuxfoundation.org>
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

From: Dominik Maier <dmnk@google.com>

commit 037a68742191108e996c6138051032c0182a10b4 upstream.

Under perf_event_paranoid = 2, an unprivileged caller can open a
task-scoped counting trace event (including tracepoints and tracefs
uprobes) with attr.exclude_kernel = 1 and attach trace event filters via
PERF_EVENT_IOC_SET_FILTER without passing perf_allow_kernel(). Trace
event filter predicates are parsed by create_filter() and support kernel
symbol and address matching (such as the .function modifier), exposing
kernel address information to callers that are not allowed kernel
profiling.

Require perf_allow_kernel() before applying trace event filters in
perf_event_set_filter().

Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Dominik Maier <dmnk@google.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261124180611.75836-1-dmnk@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |   36 +++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 15 deletions(-)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12231,22 +12231,28 @@ static int perf_event_set_filter(struct
 
 #ifdef CONFIG_EVENT_TRACING
 	if (perf_event_is_tracing(event)) {
-		struct perf_event_context *ctx = event->ctx;
+		ret = perf_allow_kernel();
+		if (!ret) {
+			struct perf_event_context *ctx = event->ctx;
 
-		/*
-		 * Beware, here be dragons!!
-		 *
-		 * the tracepoint muck will deadlock against ctx->mutex, but
-		 * the tracepoint stuff does not actually need it. So
-		 * temporarily drop ctx->mutex. As per perf_event_ctx_lock() we
-		 * already have a reference on ctx.
-		 *
-		 * This can result in event getting moved to a different ctx,
-		 * but that does not affect the tracepoint state.
-		 */
-		mutex_unlock(&ctx->mutex);
-		ret = ftrace_profile_set_filter(event, event->attr.config, filter_str);
-		mutex_lock(&ctx->mutex);
+			/*
+			 * Beware, here be dragons!!
+			 *
+			 * the tracepoint muck will deadlock against ctx->mutex,
+			 * but the tracepoint stuff does not actually need it.
+			 * So temporarily drop ctx->mutex. As per
+			 * perf_event_ctx_lock() we already have a reference on
+			 * ctx.
+			 *
+			 * This can result in event getting moved to a different
+			 * ctx, but that does not affect the tracepoint state.
+			 */
+			mutex_unlock(&ctx->mutex);
+			ret = ftrace_profile_set_filter(event,
+							event->attr.config,
+							filter_str);
+			mutex_lock(&ctx->mutex);
+		}
 	} else
 #endif
 	if (has_addr_filter(event))


