Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436351;
	b=NvU+cZGqJyBEP+5avo6tRllodd4UZGPx9qi0CpOlVM1augGQQ+Kl6l6bIFKqmfuBjuVm
	 D+sIW2SNtxQRUIFgwVb9FY3mCYv2f6nMBiSdWT6lpDt8AmyZgrtqibhPiqQtyXZbuuwen
	 qyLi0dXr7Lymu7qamIMijVxVbPExUcA0wORB1sttvTL64UnOOVm+AEfG3kcme5bucui0/
	 1tx/vcwoJ/lHyzSjjSDaN5+gUS8ppLRHxIA017aabqPbsVhmyNDHdYMEoj3G1jvVny9d6
	 F5c1+pil3fgOfSxkHippUJX85NXGp/aj5FwBILdzDFNEG/MBHunseGENeDh8euHCZdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fSHEqOo9d9kgoUo0ESedY2n7oAvS8HntfGIl5F5QmPo=;
	b=as4c0zszdpZex5fpo+TRiYjQqOCTiyvT0Z1PqJL/lKpnKZZBYZjHSgi2G7ZZtFN+hHJE
	 X+UcaIQeWbIcFK0v/32+XyWrckN5q8vw1Ko3m/RPZ57v0JTBNUlyRnN0Pa6xofY8EZp6N
	 FS7kqAqMW7VBWP3zKmrC9vtpBnitITAnCaoNgVemIC8uf+plDmIynh/Y6+yfBiIHjGNpD
	 JHrwyencL+CUvwNJSPZ6mAuddp/oPG8qeVfQ7/O9UluuLETNenXX/2WR/CXXvspUETrqk
	 YADgtVDxRrAlSARUhtw0G6yDL4GO2vnpR6xRdJuR9d7b6HTvsbKgSVftmpjUD3iC9AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQ5pPpBC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D81E606A31D;
	Wed, 16 Dec 2026 15:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQ5pPpBC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 974BC1F01562;
	Wed, 16 Dec 2026 15:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436351;
	bh=fSHEqOo9d9kgoUo0ESedY2n7oAvS8HntfGIl5F5QmPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OQ5pPpBCP5mpcT+6c8+G4Pj1vhE0FCP58WuAbHPR+LfvQFs0BA2YCHdgV+qqT3cqo
	 Ppik0ZAwjKZ4CmowC0MJ+V3ZUxGIBciFXBYJj+QeaR7IJTaeSN8teqLZ8725hB8e00
	 h9cjmT0Q6dt1LMOf7YoBWWvbBX7iJf5QPUgfyPKc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	Dominik Maier <dmnk@google.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 7.3 0987/1124] perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
Date: Wed, 16 Dec 2026 15:52:08 +0100
Message-ID: <20261216145407.519253910@linuxfoundation.org>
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
@@ -12417,22 +12417,28 @@ static int perf_event_set_filter(struct
 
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


