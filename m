Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433947;
	b=Zc7xmQ7I1QNNcfmmVNottQ8B9SqEPdjlfYVqGSZHgCZxvMEAYCpHyXNxwOeF5q+igMok
	 7N1Hin31TN12MQLaX/kL+MO+6MvS9jFrRvmrNo+xnP2SUMHDRhOB1IO3i5HOA+yCJSWNh
	 macqmbwy0tH9leEhlgAPFoHy61N35rHCR+rL6fc8tH58kKTxmbOPp6VBozmbU2PMMZGC3
	 mbXl2krbC+te6jGup6OcLC6LiNRKEwpRY04HPyb5zz00LjXPhR9EP62hGpDdocYfhmUIQ
	 PPwZ5817hfpzbJ+diUncJB/NkHHMfgx2yo4C568+FGRzzkltJWYnrgBkVppS0ZKv+/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=46spb2RMApz2VqKuFvQOTIA0lLoAAg3rxLBJUR1Dzqk=;
	b=myNuhg1Gf11ESoLMm1a0uQfkaFCb6KHwMn905joGsxuE8W1IbcOzHgq8ur5eGnBgkr6A
	 T2h46NKi4q1RuiHML1X05DSwF4C2FSCa2/YnvoOpN1umO91bHsQr7Ja+n2JBblhXgPpZ9
	 vqdUBng1a2oiFO+3QP2xJhAH+JzHVcv/mw5guBJqySgVI34lGN5c3E1hQY7f/U0gh8LvM
	 9B1TtsjNg67JgURHAjS2NKnKo/2DO8qcG6/fejT9gn6GxxH4NBed19yttpHi1EgvMaxsD
	 LuErW6OGsbNifxji0CyCnrhijZTUAndr0dHYMCke9cFEqaQQPg4GxfDEPaoJqDZB3Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lt6ZwuRD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDEE606A680;
	Wed, 16 Dec 2026 15:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lt6ZwuRD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711681F0156A;
	Wed, 16 Dec 2026 15:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433947;
	bh=46spb2RMApz2VqKuFvQOTIA0lLoAAg3rxLBJUR1Dzqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lt6ZwuRDZi+sazlf75bLhtqsfnau+aW50DVjcZeh3BQ2+TnZscqW0zu4zPc8RORdN
	 drOtCvnQoO5B2cB3SKi+GdB8mmhUbdL0pF8XP1XOhZN2+vrgin/mVQuS7HzAuhfblI
	 liGEHrNlWDkmVGBLlvOXDJL0smcLxBVtrAju8wpg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0368/1124] tracing: Restrict perf filters that read kernel strings
Date: Wed, 16 Dec 2026 15:41:49 +0100
Message-ID: <20261216145351.635795748@linuxfoundation.org>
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
index 0a84eb2e7eb2a..a6bfa9c9a4910 100644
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



