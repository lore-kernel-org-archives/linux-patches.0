Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911224;
	b=JO0HGQkN30x31BJ8wQVvjFn5B1tNc0QfKsLsCCQ4W+TOORFDdFYCIgoKBoHC/v7U6hXy
	 450cwsn+lrgXB19zHogxywwvpprUEdfON152s2KJcvqvGdUyv3qAN/JVgIzNfWr6NMWvs
	 nT5d4mupQd78d2Qz9hkI3nFDzZIZqThUEncXkaa+fcprfpD1zHGPs2Qu3xCVY0eS7Kw4c
	 OUBCq8h90O92/b20BysRajGK7I1qEdElgrVT5rllaxWxLok4dl6i2I9/b2/VjZ58ZnYIo
	 E3mkl97mjJiZCsQRB2UBqIerzK2V9fpdoC/vLmEGfXoxrL6jBURQ5LIZrxH7Cq0PwJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wqlFo8J2PjjKzZhGk6w0sS9mxCY3efuqnjn/bsRes2c=;
	b=p/MkS8iy7q8tbr9fDvqBSl4hyHYNcwr6XHGn61OJzSZd6I5jPT+njk2M9HZcCamMIQsF
	 5rKwmNzEI7pBevGRyM9QEI7RSB28j/e13L9cFpom1DUujp0J53I0V5E64pOr/BkC1n8+k
	 osOcuvg0gkZrEYtbHlBbAorNemV7edZfJEuuMyzQxd/7VN/iYcsywrvm4I/3ycft0hfvv
	 /R9ac2dM71EZAD1oqpkeolfLsWmTkM1uWr4+uR4l2Og5VFG7s/8J4hVM5Er+gWe1c4DAy
	 DqWCHSq9Kyo/K4fQexy+a8bXIHaRgPg7H8nz5SUY8dw02tGxs50avngly8s4FrbyM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hxoHXQZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1AC606A33F;
	Thu, 10 Dec 2026 14:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hxoHXQZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414DF1F00936;
	Thu, 10 Dec 2026 14:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911224;
	bh=wqlFo8J2PjjKzZhGk6w0sS9mxCY3efuqnjn/bsRes2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hxoHXQZ8r+DRyIUlhgqEVRy5VeRA+vY/696sz18uWQWoyA8aa9cYnyLos4/RZFZZl
	 zPikt+g7bp9jZ6yLF2gOGqVFGqAn9um2HqgrAfAzNGFA2av4KFmGRpEZnIrXpYHQ4V
	 Km7sBqMksDL4k8CGaCzRX6633ORrCw77p6as4+mg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 390/509] tracing: Reject backup instance opens only after autoremove is queued
Date: Thu, 10 Dec 2026 14:38:57 +0100
Message-ID: <20261210134033.698506661@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit a6a40ab36abb91e698b08cc7a0d3dc9455fcfaf4 upstream.

Commit eca33fdab47b ("tracing: Remove the backup instance automatically
after read") sets tr->free_on_close in update_last_data() once all
previous-boot data has been read out or cleared, and queues
autoremove_work in __trace_array_put() when the last user reference is
dropped (tr->ref == 1). However, __trace_array_get() rejects new
references with -ENODEV as soon as tr->free_on_close is set, even while
existing file descriptors still hold tr->ref > 1 and autoremove has not
yet been queued.

This breaks userspace consumers that keep multiple file descriptors open
on the backup instance while finishing a dump. For example, a reader
that keeps per_cpu/cpu*/trace_pipe_raw open across CPUs and drains them
via read() triggers update_last_data_if_empty() on the final empty read,
setting tr->free_on_close while those pipe file descriptors are still
open. Any subsequent open of another file in the same instance before
closing the pipes -- such as reading per_cpu/cpu*/stats or opening trace
with O_WRONLY | O_TRUNC to clear the buffer -- then fails with -ENODEV.

Introduce a tr->autoremove_queued flag set when autoremove_work is
queued, and check it in __trace_array_get() instead of tr->free_on_close.
This allows opening files while existing references remain, while still
blocking new opens once autoremove is queued.

Cc: stable@vger.kernel.org
Fixes: eca33fdab47b ("tracing: Remove the backup instance automatically after read")
Link: https://patch.msgid.link/179622393332.9100.10906884385392450114.stgit@mhiramat.c.googlers.com
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |   12 +++++++++---
 kernel/trace/trace.h |    4 ++++
 2 files changed, 13 insertions(+), 3 deletions(-)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -585,8 +585,12 @@ static struct workqueue_struct *autoremo
 
 static void trace_array_kick_autoremove(struct trace_array *tr)
 {
-	if (autoremove_wq)
+	lockdep_assert_held(&trace_types_lock);
+
+	if (autoremove_wq && !tr->autoremove_queued) {
+		tr->autoremove_queued = true;
 		queue_work(autoremove_wq, &tr->autoremove_work);
+	}
 }
 
 static void trace_array_cancel_autoremove(struct trace_array *tr)
@@ -619,8 +623,10 @@ LIST_HEAD(ftrace_trace_arrays);
 
 static int __trace_array_get(struct trace_array *this_tr)
 {
-	/* When free_on_close is set, this is not available anymore. */
-	if (autoremove_wq && this_tr->free_on_close)
+	lockdep_assert_held(&trace_types_lock);
+
+	/* Once autoremove is queued, this is not available anymore. */
+	if (this_tr->autoremove_queued)
 		return -ENODEV;
 
 	this_tr->ref++;
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -462,8 +462,12 @@ struct trace_array {
 	/*
 	 * If the ring buffer is a read only backup instance, it will be
 	 * removed after dumping all data via pipe, because no readable data.
+	 * @free_on_close is set once the buffer is drained or cleared, and
+	 * @autoremove_queued is set when the last reference is released and
+	 * @autoremove_work is queued.
 	 */
 	bool free_on_close;
+	bool autoremove_queued;
 	struct work_struct	autoremove_work;
 };
 


