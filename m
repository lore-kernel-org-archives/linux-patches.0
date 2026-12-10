Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911233;
	b=VhrWK7q7RN1z8vf4XAOcPEZVumF4FCB/fzKr/bw30qSivkcsfbcsXkbWgAVyg2/zCoqJ
	 49sH44k4zbNesQqGfBYIuEog0qs5Pdhyrkf1iNOqq5bIgtxV34zkL3ycqNdU4QpyoXm6z
	 pItEOV2jbCqnBiP2raNqBABriXBhw04Dk25zPz7bIRyQkmS5GgMP8NXfIQduWJv1f8FeS
	 KRuH/GaxPC00yAHb57hfnM9Zx2HXKQtBoiMBBxM3a3/DvR5NCXtaEi46eL/JKm5x0kMjp
	 JC9qdo64QmJQYuP0lXMkUn1NNtDqOKsDLxX+d+PjILNP3ppYLHdbrMHkCU8ZqBJhbvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911233;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KJ1RubeHYkTWSbHwoBahOO8cX7DgWHq/zFa6Vu07HGk=;
	b=UPKi2RxWFIb0zyw7mf5NR0PY5OIoS3I6zIFPJHcXsJvnUxZ8yhRtcmNH2V1Gx1IiKrQp
	 tO+KHeBf7abKhqYcD8WfXZE/eFESuSoZ4uu5PKzRG3Zn+kZeDy0Fo+oh86D8IDDcrxfpO
	 wQlRJkgQWdB6ZqYnCB4FLO3Pumqt1ml+AqQ3sMOlsK55A98fBNSIsE6um+MjghMUoF6Ja
	 Dk35X4IB2uaFdcP88bprsgQggEUT35yyU81V74v6G8RY/Ff0FUVCGnjE6vMCfI6sjJ4Cc
	 zSneKZVDkRJJc9AiQezPe88W4YarFMudkq3Ir5LzSmRu4s2a+QcBEdz7ntFmB6cgDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vQtDcxDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9BC606A32E;
	Thu, 10 Dec 2026 14:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vQtDcxDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914661F0092B;
	Thu, 10 Dec 2026 14:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911233;
	bh=KJ1RubeHYkTWSbHwoBahOO8cX7DgWHq/zFa6Vu07HGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vQtDcxDwOKJKwWE9qDRIwsrs6iGO/P9iTasR25UIGSxZkwnxfQcvAXofwXz/BOmOT
	 yt6rW6iP8ZrXGxIHqq1ga6cH5nSqqOvNA6hvs3ClfZJygLqH/r74uOsNS9yGTAb09F
	 tgUH6Vi2xBC8NVQSL3gL7QaIO7vXT0owbDf31okI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 393/509] tracing: Return EOF on empty readonly instances
Date: Thu, 10 Dec 2026 14:39:00 +0100
Message-ID: <20261210134033.775110147@linuxfoundation.org>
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

commit 659f10eef1b71b734fc06fc23ee36c680c182c40 upstream.

Commit 2c79da099aac ("tracing: Make the backup instance non-reusable")
marked backup instances with TRACE_ARRAY_FL_RDONLY so that no new events
can ever be written to them.

However, when no data is available and update_last_data_if_empty()
returns false, blocking pipe readers still hang indefinitely in
wait_on_pipe() / ring_buffer_wait(), non-blocking readers return -EAGAIN
as if more events might arrive later, and poll() waits indefinitely (or
fails to report readable when unread data is below buffer_percent). This
happens in several cases:

- Reading a per-CPU trace_pipe or trace_pipe_raw on a CPU whose buffer
  is empty while another CPU still holds previous-boot data.

- Calling splice() on trace_pipe or trace_pipe_raw when the CPU buffer
  is empty or only contains a partial commit page (which cannot be
  spliced as a full sub-buffer).

- Reading an empty readonly instance after TRACE_ARRAY_FL_LAST_BOOT has
  already been cleared (for example, while another file descriptor still
  keeps the backup instance alive).

- Issuing a blocking TRACE_MMAP_IOCTL_GET_READER ioctl on a readonly
  trace_pipe_raw file.

Check trace_array_is_readonly() before the non-blocking checks and
blocking waits in the pipe read, splice, and mmap reader ioctl paths so
they return EOF (or -ENODEV for the ioctl) instead of blocking or
returning -EAGAIN. Also call update_last_data_if_empty() on the splice
EOF paths so draining a backup instance via splice() schedules
autoremove, and return EPOLLIN | EPOLLRDNORM in trace_poll() for
readonly instances since their buffers are static.

Cc: stable@vger.kernel.org
Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Link: https://patch.msgid.link/179636442070.1289712.13693367599119586413.stgit@mhiramat.c.googlers.com
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |   25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5337,8 +5337,8 @@ trace_poll(struct trace_iterator *iter,
 {
 	struct trace_array *tr = iter->tr;
 
-	/* Iterators are static, they should be filled or empty */
-	if (trace_buffer_iter(iter, iter->cpu_file))
+	/* Iterators and readonly instances are static, they are filled or empty */
+	if (trace_buffer_iter(iter, iter->cpu_file) || trace_array_is_readonly(tr))
 		return EPOLLIN | EPOLLRDNORM;
 
 	if (tr->trace_flags & TRACE_ITER(BLOCK))
@@ -5367,6 +5367,13 @@ static int tracing_wait_pipe(struct file
 
 	while (trace_empty(iter)) {
 
+		if (update_last_data_if_empty(iter->tr))
+			return 0;
+
+		/* Readonly instances can never receive new events. */
+		if (trace_array_is_readonly(iter->tr))
+			return 0;
+
 		if ((filp->f_flags & O_NONBLOCK)) {
 			return -EAGAIN;
 		}
@@ -5455,9 +5462,6 @@ tracing_read_pipe(struct file *filp, cha
 	}
 
 waitagain:
-	if (update_last_data_if_empty(iter->tr))
-		return 0;
-
 	sret = tracing_wait_pipe(filp);
 	if (sret <= 0)
 		return sret;
@@ -7158,6 +7162,9 @@ again:
 			if (update_last_data_if_empty(iter->tr))
 				return 0;
 
+			if (trace_array_is_readonly(iter->tr))
+				return 0;
+
 			if ((filp->f_flags & O_NONBLOCK))
 				return -EAGAIN;
 
@@ -7377,6 +7384,12 @@ ssize_t tracing_buffers_splice_read(stru
 		if (woken)
 			goto out;
 
+		if (!iter->snapshot && update_last_data_if_empty(iter->tr))
+			goto out;
+
+		if (trace_array_is_readonly(iter->tr))
+			goto out;
+
 		ret = -EAGAIN;
 		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK))
 			goto out;
@@ -7409,7 +7422,7 @@ static long tracing_buffers_ioctl(struct
 	int err;
 
 	if (cmd == TRACE_MMAP_IOCTL_GET_READER) {
-		if (!(file->f_flags & O_NONBLOCK)) {
+		if (!(file->f_flags & O_NONBLOCK) && !trace_array_is_readonly(iter->tr)) {
 			err = ring_buffer_wait(iter->array_buffer->buffer,
 					       iter->cpu_file,
 					       iter->tr->buffer_percent,


