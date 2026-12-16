Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441566;
	b=VU0d858h2d9JKwvwcUA4ISJthxZa7GbaIMSDNHJldnzRDqHXgueef7ehN7Vwcl+n1eC5
	 uJRp91WqPV21+O1j0DBT2XOQp9maG0tKrB3KDEBbQZIQ8uy1ZwtUnT4+nN3ObQ+sp5yi7
	 HpOFCsjXEIIgjSM8pe+uLaJtEU54MGomZAZ7e799+3hkaIAu8bX9GmotXkRxZVmrs85Om
	 NZ2mWaGNAq6RIkV2q/sRasItzrjmYBq2wxdFllBkyUSxv5WONOEdIoGSXNmmyXYN7mTKp
	 qKOVwptvyDChQzQmvWdLcqIV2qCCKinAu0RGqx8uSf97w5nUoa7kYyqI+/tq/6vusTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRaSOak2EsJTD48z7g+O9K3VQkCyqOs1yJZhmGGQYDg=;
	b=lT6dbCoJS2viy/ujYCiGcAw39drRa/SRHUSgSHoBl/udQJwy2sFIhWKIXvZbOPXiT43z
	 paNshKpPN25pR629T7L2n16H41BTlI7irWmLSz/WviQIzLHQiOoTR6NXkoX2UxcNgrcUY
	 5SR5ViS26zGNWyAqYj+BSi9Rp/sul08/adlaGNXp13aQObnlTosyYQLzpd+zFljVnCepJ
	 oqqDRprK5uv4h6S/Xs1FvZUtI6HXDTFSgv2KyNmvpafb3oIETmcQ6azEYXSC7kWRTeVia
	 cbab7dpnFESCgvhawnxJF99vKQCyBHmr1vlVtguztGXMvxDgmkw7EFmmL2QCLxEtZOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WmEYDsTj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92648606A31D;
	Wed, 16 Dec 2026 17:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WmEYDsTj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E10631F00936;
	Wed, 16 Dec 2026 17:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441566;
	bh=XRaSOak2EsJTD48z7g+O9K3VQkCyqOs1yJZhmGGQYDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WmEYDsTjKTvbgidr+BdOnNDLzsZ7tkBNrXOHtd0ANTFv8NljcAh8KRS8YslAmc3/b
	 udpOjaTMxNq1WuPfsABs4UD4y/+qewFbXPjydBzUM4o9U/B1GJrigJgIZLfDjNQSzd
	 rSokdUtPi2/dv++WMy4syYdA2EcZ9CgHDPPIvuJ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	Yifan Feng <evanfengff@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.12 433/747] ftrace: Reject "!!" in front of a set_ftrace_filter command
Date: Wed, 16 Dec 2026 15:48:23 +0100
Message-ID: <20261216145317.765359284@linuxfoundation.org>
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
@@ -5721,6 +5721,13 @@ static int ftrace_process_regex(struct f
 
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


