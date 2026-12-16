Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441124;
	b=PXkwPyeoqahcqFvK099tVpoZA/IMxyGqZxJ89akpNESo5vWCh4nM7ewwThQUcHduNgIL
	 G70iwdU8xJNtoTOFDGPXm2G85/kQClpjIi27tcLDpblmRovy4nDSISX2KukUN27ED192/
	 X0UQ46q+9UpREG+WWGG471PY5FIooNJQ4sry0Ue2vSEzQCyjNS5mvOWlzjppAARQzlEdg
	 rrwpnVlm3jT2BgUidmRQgJjE/XpQVkWqlfBgYsWepGU55XIca1XsXqv1O7eIjwZXMJGmA
	 Ns/beovECXpKiWgX3sREhgmcpOb86OmouNR+WVPnfOlgBDI+LgH1sAwEswUTJFITUOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zVmDoSC7QVyul5EjMth/vEa5ZII7mQMmTFrv7lWDyS0=;
	b=n5eJCUiwMw3EXvE+DrFn3XYcqPpBZpNIR8Fq3o2p0hQCK2eIMAr+myN5T4XaoMrQnoM5
	 eIbblMfdzc2d1p4drpeRiuL1VTdtMWiBvlQ/U2Q00Zb8mMWPyqB4yFwNSO90wgSwhStlc
	 9hGFeVMp4I5ix7ve/RiYLlgCKbhs2M42xLY1kbyV5/JldbqtDcRAwC+zEVc+WJGPUJq6q
	 Q7XE3xLaPuZOEIOCAWMIxIqhfLK7Z9HEF+uDcHX/nbsutJizatcK9WFzuXIDZEe5LtDci
	 YS1QjJPmBq20gHnO2D/N800WTXpsk86w/MB+TgJMF5UVjpyVBzNwipgZ2/LnrT83K6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HOOYi+4W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3851A606A31D;
	Wed, 16 Dec 2026 17:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HOOYi+4W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D481F01568;
	Wed, 16 Dec 2026 17:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441124;
	bh=zVmDoSC7QVyul5EjMth/vEa5ZII7mQMmTFrv7lWDyS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HOOYi+4W6MsWVFqe+mEv0s8vVm2RnYTXfZrgaFW5NLbkeXvgps9D/pZTBN25rTlVa
	 EZ1pmGRudX2e0PnoLnqLQQZk5DUscOjQk/b+32iYgrwbbX4hkA53SqIxMRov5uSxBu
	 iZ5aO+90YNrb09jNUnbSW4wGGxjvGvEabRazPdvA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 313/747] tracing: Restrict perf filters that read kernel strings
Date: Wed, 16 Dec 2026 15:46:23 +0100
Message-ID: <20261216145314.390529255@linuxfoundation.org>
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
index e7cdef7ce8a67..b549783225870 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -2652,6 +2652,28 @@ static int ftrace_function_set_filter(struct perf_event *event,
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
@@ -2675,6 +2697,10 @@ int ftrace_profile_set_filter(struct perf_event *event, int event_id,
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



