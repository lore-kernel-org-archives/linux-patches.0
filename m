Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440870;
	b=0s8b7yXbqyk4P6XH+xHC+/+HrqnKYIYjkiwHDVigEcsqViJd/MWXWAtTHccVLIS4VvNP
	 F5J4lel/coV345+J16zPv2+VoqT9fpwESuuQIw66+kB0uUvTezHE48NPxMVCNJgg27Euu
	 HYo2jAvI3n2sKNCOzB4MLvRPXSIpv8ndUu8cT3+EqqUuNcYyRYtXkFqN1dtume2aiFv2x
	 fhTRE9QcXCGRQpVFU82vgAhqwnuLaIVQhgEB+/+wn/hFKbMUe7H81e/oIc9Gtg4nAByaS
	 flkv1E6XxEZ9pyjR2FX6k9IZ4sAB0nqIW/C/Hp6Wwe9TSI9vEu7d4WedxMJS//E040A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B0uz0NXiBSLLgEmtJl5lI55E4UUQjMnwxA9k2y1OdZQ=;
	b=cznrnYqbpd2HxmDwSWBf3nol6hBSm5i0DLoQ9/a83dcyfOGSpF4V0sjd1ivIpTOA4Oiu
	 kuAjv1bqg18x4ax0sgs9pT1xvAKqouzZN+Gu6aqA+DisIyDwhIbZJ2ymuGGYsi5vh/9n7
	 YF35is7H2nQuBHnSjVRrbbfgtWBZAIUy8PWxhYWB91vzAMh2sMVaAjzzv0lkVftL+mOS+
	 KmrS/6eFZnHbqu1L8NOvdg7QIAChqA6XgtoNs5V+yeNAn+NXBKHeW0aRmJGnywWh3m/Hm
	 Xv0MYVUj3Wme8rxxVqMDaiVBJLx8J+NIK6/OZmWQXbcLEoN2uST7qsRI113dy1zF4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I4DVg7Sh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046E8606A31D;
	Wed, 16 Dec 2026 17:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I4DVg7Sh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 596791F00936;
	Wed, 16 Dec 2026 17:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440869;
	bh=B0uz0NXiBSLLgEmtJl5lI55E4UUQjMnwxA9k2y1OdZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I4DVg7ShByLnTz0D60I9J/z9RfzuwuPhvsLcD8bXJuhcHSf7BJRYmvBtWlmJ1y6oP
	 pinNtGZKWvrNFjS7of2GJjNi00NAQJDDQ4Nqqdjha7tP8yB9tRVRcRTBPRS5fcCg5h
	 y2C7WNKHzrkYT4cxSwOOAP737YMmXMbEA42eQtso=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Antoine Tenart <atenart@kernel.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 184/747] tracing/probes: Fix race between probe execution and event file removal
Date: Wed, 16 Dec 2026 15:44:14 +0100
Message-ID: <20261216145310.672652311@linuxfoundation.org>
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
index 72ee17e0a5f7c..f361f19c37725 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -2244,6 +2244,7 @@ int trace_probe_add_file(struct trace_probe *tp, struct trace_event_file *file)
 		return -ENOMEM;
 
 	link->file = file;
+	event_file_get(file);
 	INIT_LIST_HEAD(&link->list);
 	list_add_tail_rcu(&link->list, &tp->event->files);
 	trace_probe_set_flag(tp, TP_FLAG_TRACE);
@@ -2263,6 +2264,14 @@ struct event_file_link *trace_probe_get_file_link(struct trace_probe *tp,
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
@@ -2273,7 +2282,7 @@ int trace_probe_remove_file(struct trace_probe *tp,
 		return -ENOENT;
 
 	list_del_rcu(&link->list);
-	kvfree_rcu_mightsleep(link);
+	call_rcu(&link->rcu, free_link_rcu);
 
 	if (list_empty(&tp->event->files))
 		trace_probe_clear_flag(tp, TP_FLAG_TRACE);
diff --git a/kernel/trace/trace_probe.h b/kernel/trace/trace_probe.h
index 6e98ae49e7fae..23c1394476e04 100644
--- a/kernel/trace/trace_probe.h
+++ b/kernel/trace/trace_probe.h
@@ -270,6 +270,7 @@ struct trace_probe {
 struct event_file_link {
 	struct trace_event_file		*file;
 	struct list_head		list;
+	struct rcu_head			rcu;
 };
 
 static inline unsigned int trace_probe_load_flag(struct trace_probe *tp)
-- 
2.53.0



