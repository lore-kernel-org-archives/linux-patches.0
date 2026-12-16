Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437923;
	b=luhDcobD3Qzi3sc+IynHyc21nDRTCzqtP6xtnMdF9Yv/lmC8Qt/UUjhIoRXs1pw8+iCY
	 dXOyzPiAp4jEZD3v/eyCxELSdkThgUrjEpEtqIkeBAbT4M6gX6g1y+IIiEAclsGIbfvfE
	 q/rljoEYO3vcwpht3kcxYWY7yjK4cdPEqTWmwihqiQ4NF2aDI9AAyhz85xNJkeZMr+uIS
	 jrOH226vBwi4+OdU2tXXuemh9J9YZofkgr8fDXYmCykRLROtoMZJYjYBTzi2S2c2GRJ2J
	 /U8j7ckVx/PkUIfF5SOUL4YXknQAy+4fgcPLQZ3bKDYrS/OR4sw5bKNh05hP614iRLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pI9Ec/XmC8G5Xil2Q+vnskezcog66+xsEHGSlxNM0zg=;
	b=vLPQWtgVENzoM+W4FdjEXCRSrhbYJcx/6RMGTnzRjMU4AogWDDBviCYElNArJMHem7Io
	 rVMsxgJrk9GKyxo2BoDsj0z/EFSZ3y+GF0fOiOooxzZ2WH622s0gsqnsMWaYiQ0P0Q/tb
	 CbMNpJqny5+Ht50U7RblJUmg/EjBpfp8vAn1t0LYv6nWpm8bKQvbTR67W1nKl6yhK3UrV
	 tSDxRm3X8aAA1/td0x9m6/9izlO9NVi93rw2AtxbCkV3eLzojz8p/NYAeLVccEJoKN8q/
	 LBzKdKC2yN81hNoLUJL/rZoupDZILToXA35QZjDqgtoqJjUIPjNE1T1WYiJwiSRWuQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dkEHNbYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B50606A321;
	Wed, 16 Dec 2026 16:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dkEHNbYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1D621F00936;
	Wed, 16 Dec 2026 16:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437923;
	bh=pI9Ec/XmC8G5Xil2Q+vnskezcog66+xsEHGSlxNM0zg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dkEHNbYeCWpJFbZZaUphw3+VdATBgLR34h9rOgG7AEql1xsf7JKXHBFj8pFywfUqk
	 /Q/JtpIYNZWMWQph2/7v3337CpYEwkCYNkzs0fKOaU+yH/bd5yCayJ/fTb/rg4hgJa
	 2AqgOHfydj/uWRV8wsjst5t4rsYlKmYCFGWCOdZ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Antoine Tenart <atenart@kernel.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 160/986] tracing/probes: Fix race between probe execution and event file removal
Date: Wed, 16 Dec 2026 15:40:19 +0100
Message-ID: <20261216145333.381897113@linuxfoundation.org>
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

From: Antoine Tenart <atenart@kernel.org>

[ Upstream commit 3d72601e0d97ef248b589ca9cd01ca6571526b01 ]

A probe being executed can race with its unregistration happening on a
different CPU and lead to a UaF, which can trigger KASAN or crash the
kernel.

  BUG: KASAN: slab-use-after-free in kretprobe_trace_func+0x68d/0x7e0
  Read of size 8 at addr ffff888173328390 by task hammer/1619
  CPU: 32 UID: 0 PID: 1619 Comm: hammer Tainted: G S   7.4.0-rc1+ #1 PREEMPT(lazy)
  Call Trace:
   kretprobe_trace_func+0x68d/0x7e0
   kretprobe_dispatcher+0x128/0x220
   kretprobe_rethook_handler+0x10f/0x1d0
   rethook_trampoline_handler+0x181/0x510
   arch_rethook_trampoline_callback+0xcd/0x160
   arch_rethook_trampoline+0x2c/0x60
   entry_SYSCALL_64_after_hwframe+0x76/0x7e

The race is the following:

          CPU 0                             CPU 1

  kretprobe_dispatcher
    kretprobe_trace_func
      file = link->file
                              disable_trace_kprobe
                               trace_probe_remove_file
                                 // Frees link after an RCU grace period.
                                 kvfree_rcu_mightsleep(link)
                              unregister_trace_kprobe
                                unregister_kprobe_event
                                  probe_remove_event_call
                                    event_remove
                                      remove_event_from_tracers
                                        // Frees link->file.
                                        event_file_put
      // UaF.
      file->...

Looking back at history, disable_trace_kprobe used to have the following
snippet:

  /* Synchronize with kprobe_trace_func/kretprobe_trace_func
   * to ensure disabled (all running handlers are finished).
   * This is not only for kfree(), but also the caller,
   * trace_remove_event_call() supposes it for releasing
   * event_call related objects, which will be accessed in
   * the kprobe_trace_func/kretprobe_trace_func.
   */
   synchronize_rcu();
   kfree(link);

It made clear synchronize_rcu was not only there for link users, but
also related objects. The comment was lost during refactoring in
b5f935ee1339 ("tracing/probe: Add trace_event_file access APIs for
trace_probe") but synchronize_rcu stayed, in trace_probe_remove_file.

Later, a6ed2aee5464 ("tracing: Switch to kvfree_rcu() API") removed the
synchronize_rcu/kfree pair into a single kvfree_rcu call. This works for
freeing the link but the side effect of protecting related objects was
lost, leading to the UaF described here.

We do not want to put back the synchronize_rcu call as it has a
noticeable impact when removing probes. Instead, defer the freeing of
the link after an RCU grace period.

The other snippet of the commit mentioned in the Fixes tag was fixed in commit
fe58f457ad8d ("tracing/osnoise: Call synchronize_rcu() when unregistering").

Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>
Fixes: a6ed2aee5464 ("tracing: Switch to kvfree_rcu() API")
Link: https://patch.msgid.link/20261202162333.168965-1-atenart@kernel.org
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Antoine Tenart <atenart@kernel.org>
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe.c | 11 ++++++++++-
 kernel/trace/trace_probe.h |  1 +
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index 33fb1a42bbad3..512e96c5de356 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -2373,6 +2373,7 @@ int trace_probe_add_file(struct trace_probe *tp, struct trace_event_file *file)
 		return -ENOMEM;
 
 	link->file = file;
+	event_file_get(file);
 	INIT_LIST_HEAD(&link->list);
 	list_add_tail_rcu(&link->list, &tp->event->files);
 	trace_probe_set_flag(tp, TP_FLAG_TRACE);
@@ -2392,6 +2393,14 @@ struct event_file_link *trace_probe_get_file_link(struct trace_probe *tp,
 	return NULL;
 }
 
+static void free_link_rcu(struct rcu_head *rcu)
+{
+	struct event_file_link *link = container_of(rcu, struct event_file_link, rcu);
+
+	event_file_put(link->file);
+	kvfree(link);
+}
+
 int trace_probe_remove_file(struct trace_probe *tp,
 			    struct trace_event_file *file)
 {
@@ -2402,7 +2411,7 @@ int trace_probe_remove_file(struct trace_probe *tp,
 		return -ENOENT;
 
 	list_del_rcu(&link->list);
-	kvfree_rcu_mightsleep(link);
+	call_rcu(&link->rcu, free_link_rcu);
 
 	if (list_empty(&tp->event->files))
 		trace_probe_clear_flag(tp, TP_FLAG_TRACE);
diff --git a/kernel/trace/trace_probe.h b/kernel/trace/trace_probe.h
index 6ebf1f721f8f5..812625ec7715b 100644
--- a/kernel/trace/trace_probe.h
+++ b/kernel/trace/trace_probe.h
@@ -272,6 +272,7 @@ struct trace_probe {
 struct event_file_link {
 	struct trace_event_file		*file;
 	struct list_head		list;
+	struct rcu_head			rcu;
 };
 
 static inline unsigned int trace_probe_load_flag(struct trace_probe *tp)
-- 
2.53.0



