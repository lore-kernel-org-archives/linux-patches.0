Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440224;
	b=u5fLybvNL8HQZ2VK+uWrkkuduBOL/cDxGlfoEfgyaImlPBbK20syCAViJqFnBmjOh+T3
	 RNhJrN6nLkqArRBrQqzAqajt+9ftKwGQWWdixnHXhx8LuWdwf2Lcx4yVTfdltsfWTp1bX
	 ks5+uJhlQ4qM28V0J65fJBlPksk9m1U7EUe/WX7kDPZvT3392juPcIbL96VtJ5xLvm4mK
	 8FX5qVBcRGKtf5+wXxUvLGRCNmTQmUpGl8gb04ScXJuDF+HdDFk/magOy3Ih1iPqWmOZB
	 MLthqcwRPBADQb5HJ7+1VrvnyEV5KNemN+5hvuCs5FmJK5iDrlgGYsEeNp14QPS+opQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8YuxfIq60yrm4P7a1oYYrh0gcD5H9E5LP1sI9Fr/B7c=;
	b=ZhVjvasRCd/NBcKWpybwzjCA5d2M7HvbvG8Ni2fWsJeS/ULS4OTtyaMJODwaunVDJECK
	 JHZgdg+NJ/asdstEvKXXNyuWDVso2nL9gXMW6o5qkhc9X4A8Qvqj29F35J04yV1ZnU1mD
	 OOFfJY8/0JyjuVVznMhgZdF1VTE6Qpp2qCXZxJVgGwpaxcMgCiqnqU4HLq6AZKGcublCu
	 3dTI7a+c5C8EEawo+4zMfZDguxqTk4I1SG6KAFlHMHqwpsnhaVSqD6GBGp661PyPyLUM0
	 Od0eeiScACpHGwFYFSebFm8fKLg1KlbiYugW/cT6JVKPlGGmC6nFh+cjbvllqaPXU7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ci5gA6qN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED74260A6F4A;
	Wed, 16 Dec 2026 16:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ci5gA6qN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370BA1F01568;
	Wed, 16 Dec 2026 16:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440223;
	bh=8YuxfIq60yrm4P7a1oYYrh0gcD5H9E5LP1sI9Fr/B7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ci5gA6qNP+87xstcjH1Nz0yX9p3u/RVa04t0Wfkl8gwwrPQgw6gkrSyszS6D7q+3e
	 YoeVMnkaKVDwatEBjkGzZW2dAkJGvZWjWTDT9ZzbXFfJzjbXHqOpwDZgr/ZknWzA5W
	 jCYzN9kAcIvMIx/+YiGOQLlYm1soYIMUL9+iCr0Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Luo <luob87709@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 977/986] tracing: Sync and disable fsnotify_work before removing trace instance
Date: Wed, 16 Dec 2026 15:53:56 +0100
Message-ID: <20261216145352.416081319@linuxfoundation.org>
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

From: Bin Luo <luob87709@gmail.com>

[ Upstream commit a559f93c571944445902b4da4e08ddf7c4f94e3b ]

Dynamic tracefs instances create a "tracing_max_latency" file via
trace_create_maxlat_file(), which initializes tr->fsnotify_irqwork and
tr->fsnotify_work. Whenever a snapshot or max latency update triggers
latency_fsnotify(tr), it queues tr->fsnotify_irqwork, whose handler
queues tr->fsnotify_work onto fsnotify_wq to call
fsnotify_inode(tr->d_max_latency->d_inode, FS_MODIFY).

However, __remove_instance() never synchronizes tr->fsnotify_irqwork or
cancels tr->fsnotify_work before calling tracefs_remove(tr->dir) and
kfree(tr). When an instance is removed shortly after a snapshot or
latency update (for example, mkdir + echo 1 > snapshot + rmdir),
kfree(tr) frees an active work_struct and latency_fsnotify_workfn()
subsequently runs on the freed trace_array / removed dentry:

  [    3.687019] ODEBUG: free active (active state 0) object: 00000000d52f4277 object type: work_struct hint: latency_fsnotify_workfn+0x0/0x170
  [    3.994370]  kfree+0x2e0/0x530
  [    4.000631]  __remove_instance+0x6d4/0x960
  [    4.007053]  instance_rmdir+0x94/0xd0
  [    4.014144]  tracefs_syscall_rmdir+0xe4/0x1a0
  ...
  [    4.983120] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000005: 0000 [#1] SMP KASAN NOPTI
  [    5.055845] Workqueue: tr_max_lat_wq latency_fsnotify_workfn
  [    5.065508] RIP: 0010:latency_fsnotify_workfn+0x66/0x170

Add trace_destroy_maxlat_file() to wait for tr->fsnotify_irqwork via
irq_work_sync() and disable/wait for tr->fsnotify_work via
disable_work_sync() before clearing tr->d_max_latency. Call it after
stopping tracers and event triggers and before tracefs_remove(tr->dir)
in __remove_instance() and in the trace_array_create_dir() error path.
Also guard latency_fsnotify() against a NULL tr->d_max_latency in case
trace_create_file() fails or an early trace_array has not created its
tracefs files yet.

Cc: stable@vger.kernel.org
Fixes: 91edde2e6ae1 ("ftrace: Implement fs notification for tracing_max_latency")
Link: https://patch.msgid.link/20261209043233.384-1-luob87709@gmail.com
Signed-off-by: Bin Luo <luob87709@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Inlined cleanup in __remove_instance() because directory creation can only fail before the latency file is initialized. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |   13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1937,7 +1937,7 @@ late_initcall_sync(latency_fsnotify_init
 
 void latency_fsnotify(struct trace_array *tr)
 {
-	if (!fsnotify_wq)
+	if (!fsnotify_wq || !tr->d_max_latency)
 		return;
 	/*
 	 * We cannot call queue_work(&tr->fsnotify_work) from here because it's
@@ -10376,6 +10376,17 @@ static int __remove_instance(struct trac
 	event_trace_del_tracer(tr);
 	ftrace_clear_pids(tr);
 	ftrace_destroy_function_files(tr);
+
+#ifdef CONFIG_TRACER_MAX_TRACE
+#ifdef LATENCY_FS_NOTIFY
+	if (tr->d_max_latency) {
+		irq_work_sync(&tr->fsnotify_irqwork);
+		disable_work_sync(&tr->fsnotify_work);
+	}
+#endif
+	tr->d_max_latency = NULL;
+#endif
+
 	tracefs_remove(tr->dir);
 	free_percpu(tr->last_func_repeats);
 	free_trace_buffers(tr);


