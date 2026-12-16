Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442351;
	b=oc1b3uHJGUutxtP8X97yxk/vHyVbihXgVWf1WcjPZHT39RMHLepUTXA6tlCO8222WEeA
	 6s3HyheUwuZmtyUCPZHiKeME168sOVi5Ri1cJknapBt9ot+6unVzaTVDiktzftBtXGIUN
	 o60HNCY1kEGfp6EgHP7Y6FLdTTif4M8qA3Mg98NDVirvd7ojDG0xLDTa0AHHeug7x6RaI
	 RD3FIStH/jzElbbTMVOV2vvQoNZkEVyFVNYRYr+cGdnpMjBE/4IvqMTYotMRab3kTYUWe
	 a36XVVwk1nAvV0EwAwmIZBkLL7Jflk7yHVj2oAMy6nqj/q7qr3PrWI0JR0Z9tSR+T5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LJoY2SyJyFQJLmyNt+X0NeF+Wkz1gdB1rneo31jPkTw=;
	b=heHuHN5jTUt+UWZ2gv9URrPC9hjnXqff08LO9jAHdIRRPCD8v3V5iAkvj88Bt3/tmJYK
	 6Uf8gw/89leeCE5V93V3qAps92IXNK8gg54LcYUhhYufFgMPbGLvzWTKNV32x6FdYFiy4
	 1MyhYH1zKWqQWW1Ssc59hYFYJPSQ18ICcQ1UubLCBCbt+J4srIV6P04UVTl73ZTgfaur7
	 SAmm+J7c9yr56jxxUZ6Rg6lXsokYs3zm7/XSYaME6OhCkW9NFx7alupSgMtH+FCPii66e
	 T+zZEzP5pgu79RpVQ4JkKSClnc6Y7EGAgTpmTnBk42H50lYZha3INz2oFEa+xxXzRgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mXuFELdC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC49606A31D;
	Wed, 16 Dec 2026 17:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mXuFELdC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BA61F00936;
	Wed, 16 Dec 2026 17:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442351;
	bh=LJoY2SyJyFQJLmyNt+X0NeF+Wkz1gdB1rneo31jPkTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mXuFELdCisCvIttiHQU/7DXwlrrTk2tWD7FgWP+m8PeTtyzx+NqUeRtXzLXncTmzf
	 MMioDvdQbpOMw7Hq8VbZ/lFNxH2kZlXnE9G7H7hKfAkIvt8b3qtJz4f5EhgVfPxOfo
	 NncaU+pTepDyrohYPexERDg4fSgBbHWaNORVF7hQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	Dominik Maier <dmnk@google.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.12 716/747] perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
Date: Wed, 16 Dec 2026 15:53:06 +0100
Message-ID: <20261216145324.525119532@linuxfoundation.org>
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
@@ -11378,22 +11378,28 @@ static int perf_event_set_filter(struct
 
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


