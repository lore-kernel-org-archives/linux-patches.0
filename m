Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445152;
	b=XUiE5Lam4+Wcp/6jG+ZyRoOTY+ZPU6U9ZKEOHv/blItOUCYQCPKN1bZ2Q3roFm9Vq2he
	 cH/1d7CIL4rZZLRPCqO8ExSNdllHngprpmryd/VYIIZxTqfiRpeMKwka+p6afv8Xocp0/
	 WtSFq0qCWUB+WBLER/7vomsXj8WeWiZwLd7VQSHcLtOKiL3AHm/bqKBiFlB+i0pTIaJCF
	 D+GiiXt/yIQdGFf7X2hg69/wzdg7o4YkNCOgQtKaWWGiVFcRkvLIK9Idw8Qwex1IcVXGq
	 +SEgfUNxOlTs85vxXlyvDlb3D16E3CREF7dYI+jZxaO+efTjTIXZqWrQe8PHa7zbEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qVJZaAwzBoVjoL8XCVMymQrZTkSRun4PivdVJiNtZrE=;
	b=PcJXVKv4Fleq0QRsn8Z4i37UyAoWVsYdWl3Pnr8Mu9/4runI9qqRTMsykY6LdFBCPO5n
	 kmoOkmprRFZ01/oZVLoOSXEBRZx9u41/tLm/45tYvI0G7iHjF02QkEKetrE5G2+pNg7uk
	 WOb7W+q1fqyhyPL8zymsa0CwcU42pfiKtBM8e2qmpx+x64OVSuQsgbDigdq0x5OTcqlJA
	 hd2XZECdPGjGAydjrCCLIfw/dgbSYGoP6FSlglKS6pFYD4OgneXsYoZhtlh5Ky5gKHnxu
	 6FbN8oa11S3eIdkVnJD/Q9ZSHxNg9odMGOoCLVvFBcihLxRoYk/I/ZM0FWqJy7iCYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ct8nDDaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5663A606A320;
	Wed, 16 Dec 2026 18:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ct8nDDaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A31FC1F00936;
	Wed, 16 Dec 2026 18:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445152;
	bh=qVJZaAwzBoVjoL8XCVMymQrZTkSRun4PivdVJiNtZrE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ct8nDDaJwE8C5dYKp8ZWg+S6tA2LAoFiREwIswiSF2HW6eN15f6cPhBX+rklmstZD
	 fKjlQxg7/zFdMdVn+WGMpAmUOWgVVT1u3rIj2QjvUOyudDBTLJrnPzAFVH+igtYjdT
	 6PD3stff3NzibdeF8VExymC4RYHfCn6dxW2ZT8Nk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	Yifan Feng <evanfengff@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.1 309/540] ftrace: Reject "!!" in front of a set_ftrace_filter command
Date: Wed, 16 Dec 2026 15:49:26 +0100
Message-ID: <20261216145254.794589263@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -5069,6 +5069,13 @@ static int ftrace_process_regex(struct f
 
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


