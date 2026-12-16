Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443332;
	b=ZPmTmHj+OFyh0kbrqSV2+ZzHwLPwezNtI5RD8HHPdVNDCnWkGL7vHq6ukAYfq5Ba0L14
	 OeNbtE/nMY7Z+9D0sKD5OXQXu5WR1LI3yUG3jx77HWTeJ49dHFH6bZnCn9Opkqqfj1eOs
	 cneGVgq62lzPZKslKIW77RbcYaSUAHaqCkMHA6vcwcal9gw/jgHs7kyjmqdv3ApOiBjjF
	 6FvKGcvv/H+x0Ot26GTKsMD5je5j8LkF0Y7rBH1t70jbWCISpu9iGEG7kqLz+L/1Tc/rx
	 FdRDpahLEJsK5MTqXDGzwArrFyDPHdoiH3bO6bRAEnXdAyEoGv9Pr39TdJdpo0OFIHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2mF4YvoTwdmm1KgCKnkVGs+NjUluDbBEftQKxqjM6DA=;
	b=VIiwzWB3Kn67k4ncMTxO+I8XWBGvhrN6YipgcE6FYY/UvMKEGoE4ztw5FN/sYl6x+NEY
	 WOt/b8EaS6zmnXXoEIG9SWVprKow7DdrPd++1hysnFn+gOvshgcKqdL/spzy11WTmnkC1
	 1s5G5+QzetDNjsuUMpvGgtnJYuXVQ2ahs9b6KWDV36o0lWimQ4ta3Yl0FFcMg8/tdXK6B
	 8ILFGLkmBfzAnWr9Ot03Nsbix+2CURG2+YVikSFfI3uMz64KSo7vL6tHtIREd86TjlKCl
	 tZRFNHWBc/JZ1T9J9cXFVl7Q7wAeKucbvGYsdbPsDECjOPvdQgaQDHcUF1X49Uz0/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LFHgyWsp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46B5606A31D;
	Wed, 16 Dec 2026 17:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LFHgyWsp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36F951F00936;
	Wed, 16 Dec 2026 17:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443332;
	bh=2mF4YvoTwdmm1KgCKnkVGs+NjUluDbBEftQKxqjM6DA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LFHgyWspNbr4nsygtfXTWDU/lte8TSiA30ZrLYyRrKoGUcrmW/SAv7pVX5gWC7Hrz
	 dzcBCIsML+2ifHDxkOzTJMENGOthWWrSZU5XOVKSF06FUjT0VlwUH1oaIg4ckwpNA1
	 JuKlPrlMkGtD0OjXgF0Nr8IqZTIG0rrmmOp1A4rw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	Yifan Feng <evanfengff@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.6 348/631] ftrace: Reject "!!" in front of a set_ftrace_filter command
Date: Wed, 16 Dec 2026 15:48:44 +0100
Message-ID: <20261216145303.349747556@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yifan Feng <evanfengff@gmail.com>

commit 041d89bf5b0135e17fcadf8048c8b7c965c587c0 upstream.

A command written to set_ftrace_filter with two '!' in front of the
function glob triggers the WARN_ON() in
unregister_ftrace_function_probe_func():

  # echo '!!vfs_read:traceoff' >> set_ftrace_filter
  WARNING: kernel/trace/ftrace.c:5675 at unregister_ftrace_function_probe_func+0x662/0x870

The command callbacks strip the first '!' and pass the rest as the glob
of the probe to remove. filter_parse_regex() then reports the second
'!' as a negated glob, which function probes do not support.

Return -EINVAL for such input in ftrace_process_regex(), before a
command callback is called.

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261119191205.32892-1-evanfengff@gmail.com
Fixes: 23b4ff3aa479 ("ftrace: add traceon traceoff commands to enable/disable the buffers")
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/ftrace.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5198,6 +5198,13 @@ static int ftrace_process_regex(struct f
 
 	/* command found */
 
+	/*
+	 * A double "!!" confuses the parser. This isn't a boolean operation,
+	 * simply reject it.
+	 */
+	if (func[0] == '!' && func[1] == '!')
+		return -EINVAL;
+
 	command = strsep(&next, ":");
 
 	mutex_lock(&ftrace_cmd_mutex);


