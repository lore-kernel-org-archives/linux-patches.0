Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438410;
	b=HbIkziUoLfYhhsW9l0OMsy8HhSpFK46wzEsaU/pqgvpz135vHqQ+BKqI5eFA6b15qUtH
	 4NeW85hnPKPyAENP9ooqoADNFgA/hoO5S6cL9Azp0rHAyoxTTMWsBx3CsaDJ04oH4P+Wc
	 WxoRLJhM/hFd4sBcf9sj+Fg7UzDjd5bXlfy1bXGFMHL/zMyQ+dftK3fxRa92FttlcqmXg
	 ym2zSDF3f97hbHWnwRwJwpH8pXvgVeZbxcoD5FfYmS6aj6InefQ8Mp98bCp0hOgeIp3RV
	 RwXnfsEpdpkTBXqAx299l58BZzy3ptoaRumlPc7pVcg3CN598FzlGa5LUJXwKFQQc7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Shk1eTR5TkZANlP+/RscmRJk5C6cYe1ItJLDoMT+z/g=;
	b=iGwm8DnKqzqCP3z9sWG5NnWqid5jbj0cK6sWw2juQia5VTWcpT+2AxQCXFrneJzPFmNd
	 hbjOgbbqTvsH0B1Ro9DvMVEAfCKjqCXZyH2Fi3ZvE5m1mmKnDsC1V6f0Ng12AuYKkEhN1
	 qtUgWSKaQWISYUyWz90LmV9D2rqG5eBBWOkgLIah8gMuyWJOnrmvuNRfiAPsWAqGcS61H
	 4pLqJwddF/sfBzCWOVlujDhCHR6PID01UD0HANbNbT0KRKPBdFZ1EcDaWjGXbMTQyPxiE
	 /BDlcG3OWQ6fyKdcDeDQF8l3emQL1kC/+IavBf/sdZLT+bF9R8+EWlViUmmeMzibNQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AdfQvw3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DBD606A321;
	Wed, 16 Dec 2026 16:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AdfQvw3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6E91F00936;
	Wed, 16 Dec 2026 16:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438410;
	bh=Shk1eTR5TkZANlP+/RscmRJk5C6cYe1ItJLDoMT+z/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AdfQvw3WPf6ifM11+nyRfXug4ykBOAK5OF5KDzq49lvP9arNFmBGFyG24YKak2jHM
	 YojnSbvnEPIF2/ssPnkWnt/2QbVrJFKEjVkYIGCfF9DhSUrcx4RaMcFyKguvUcdl6u
	 f3aJw9o301SB1iiHrFewDMajGYt4XF1iFtWWCzxs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 333/986] tracing: Restrict perf filters that read kernel strings
Date: Wed, 16 Dec 2026 15:43:12 +0100
Message-ID: <20261216145337.290405062@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 9eb7e9068b26120b201e4b10237a5bbe5b95d855 ]

A task-bound, counting-only syscall tracepoint can be opened without
permission to read raw kernel tracepoint data. Setting exclude_kernel
does not prevent its filter from running: perf_syscall_enter() submits
the saved user-mode registers.

Pointer-string filters use FILTER_PRED_FN_PCHAR by default, which reads
through strncpy_from_kernel_nofault(). For sys_enter_openat, for example,
the filename field comes directly from a syscall argument. An
unprivileged caller can pass a kernel address, install a filter such as
'filename ~ "Linux version*"', and use the event count to test the
contents of kernel memory, even with perf_event_paranoid=2.

Check the compiled filter before installing it and require the same
kernel and raw-tracepoint permissions as access to raw kernel tracepoint
data for FILTER_PRED_FN_PCHAR. Inspect every predicate so that other
events, operators, and boolean expressions cannot bypass the check.
Return the permission error through the existing cleanup path before
publishing the filter.

Keep user-pointer (.ustring) and record-local predicates available under
the existing policy. This leaves tracefs filtering and authorized kernel
string filtering unchanged.

Link: https://patch.msgid.link/20261006224005.49636-1-kylebot@openai.com
Fixes: 5967bd5c4239 ("tracing: Let filter_assign_type() detect FILTER_PTR_STRING")
Assisted-by: Codex:gpt-6-astra
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index f11cdc3b1828c..1d0138c77ee72 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -2698,6 +2698,28 @@ static int ftrace_function_set_filter(struct perf_event *event,
 }
 #endif /* CONFIG_FUNCTION_TRACER */
 
+static int ftrace_profile_filter_perm(struct event_filter *filter)
+{
+	struct prog_entry *prog = rcu_dereference_protected(filter->prog,
+						lockdep_is_held(&event_mutex));
+	int i, err;
+
+	for (i = 0; prog[i].pred; i++) {
+		if (prog[i].pred->fn_num != FILTER_PRED_FN_PCHAR)
+			continue;
+
+		/*
+		 * Even a counting filter can reveal kernel string data.
+		 * Require the same access as raw kernel tracepoints.
+		 */
+		err = perf_allow_kernel();
+		if (err)
+			return err;
+		return perf_allow_tracepoint();
+	}
+	return 0;
+}
+
 int ftrace_profile_set_filter(struct perf_event *event, int event_id,
 			      char *filter_str)
 {
@@ -2719,6 +2741,10 @@ int ftrace_profile_set_filter(struct perf_event *event, int event_id,
 	if (err)
 		goto free_filter;
 
+	err = ftrace_profile_filter_perm(filter);
+	if (err)
+		goto free_filter;
+
 	if (ftrace_event_is_function(call))
 		err = ftrace_function_set_filter(event, filter);
 	else
-- 
2.53.0



