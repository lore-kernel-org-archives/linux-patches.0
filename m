Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435204;
	b=XzSPrlFR9FV3/ArT6HQ/FxAhelK7xYY8sjbV2m2OE/biL3W6HApLCUmvNjsDq7NtqjW1
	 Z3VN7SNYLWNLzmlaBRhaSpyeAfIcHPCpW9AUHLvHnuYAxxITrgbhlastCDJXasltLoNt+
	 Oo6lkmNO5c8ak/F8utHDBryXSxP6n+FCEllXE1Jdl22b4Vo1bWhVjAanmAdZGHT2HVTN+
	 jFGHWxcGwkzIur3Zrd+9MtLOScj+/c69i/Jm8mXInTxck4u5Qx5Ji8u5ZiiQ/y1h10VkH
	 Fb3rhjmpOyab7k3bQmNZAsZWIukwUiU5MTwKzEG+N8CdHLWbciDx2SumwS/fCO50rHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=um7yESlskv9aLfhAZj6LNDDqcgYSAZJNC2iXSvpmzlQ=;
	b=izZS2zuY81ma1gw6xmt6tDa4lynezmpJFQRFIYd2ZY8iDju8Y9euuNLdPVYKc8nI5Uem
	 0yUVzdT70BR2nOHxYnu5A+6VP8ehpUXO/yatbg2tQdxFAgiUn3uJzVkAJ0Nwboa+AhPts
	 XJBc/DxLuiv84FN66UUdm1+35wTGdLq7k4nznE3Puioyuwo/Srql2AR/r1yyARNF4ZUcO
	 zHZNLmtMull3XzEqczTMi06WOP0kcSAP0ufQa+i7n8CS3qYwfEIW/RY3OJcZsuAqtVwgp
	 XGSwh529ElyUki0xNjjmaXjZrl4mkPRUGI9B41coyfjBbbg1oLn4hR/fRmwkx1QfMhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mDOlQ/9b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C78606A31D;
	Wed, 16 Dec 2026 15:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mDOlQ/9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533951F01566;
	Wed, 16 Dec 2026 15:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435203;
	bh=um7yESlskv9aLfhAZj6LNDDqcgYSAZJNC2iXSvpmzlQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mDOlQ/9bLMoBODIL/poRHEEuo3JnH3xMHH0Dm8lBQESpVMclyaNSvB4lK8yPBkN52
	 ngkB83lqcCHbShgWz1eudUdkIfQAHEeqsozQs2N5SQaU+F7TF+trKcv0wcs7p/c8Wa
	 W9r7ztn24BBziRtPsyTwAFBYbF8biKVJ5U7XTOyk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	Yifan Feng <evanfengff@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 7.3 0578/1124] ftrace: Reject "!!" in front of a set_ftrace_filter command
Date: Wed, 16 Dec 2026 15:45:19 +0100
Message-ID: <20261216145357.045045339@linuxfoundation.org>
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
@@ -5842,6 +5842,13 @@ static int ftrace_process_regex(struct f
 
 	/* command found */
 
+	/*
+	 * A double "!!" confuses the parser. This isn't a boolean operation,
+	 * simply reject it.
+	 */
+	if (func[0] == '!' && func[1] == '!')
+		return -EINVAL;
+
 	command = strsep(&next, ":");
 
 	guard(mutex)(&ftrace_cmd_mutex);


