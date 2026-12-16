Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438843;
	b=UVkcHLMQcwFU7xWhAJwJDFyiPYdFPfff9u5BpEMFXeevrQuOBFklF7PZnDATjDZX5QP/
	 RmuyF719eFTPszeY5grpC3cqkwr0mUHC7zEumdbLlupC8mRlVyFJwhxG3FsBeTVEGY4Br
	 HSBc7ZvGkUKZKmuyfZwQUkmODaX1/GJKhLMAYrofMbB2vBdFRJE6VBclzBL1kUefDrAc0
	 BT0bybby6RAdZRSgd//R5mbaNA1mrO4qvbBbD3h6oUo3QVCD2P3nxcx/ug5TJ1QyzEZsX
	 iK5Zz71U8VAIrpT/yxMpdcQ/VPStXcm3bbbwiPDZHmPRd751ARqKYNaYyAfqACr1n8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4G55iAAgAYNAMzTEXgw2Unwai32xJl1CthqK3b+Lmw=;
	b=tckK3frplgWXkUUygz41A54sPyvbk2ZyZgPJeUgSxC1COKLY8SdO7xJzdPsXY3nMPEKN
	 CWTNiMC238Xp9OH99v/29lt9FVrMYsghXZrmSCrsXGYoOV8mjWleibmyr0CYkmN+rTclk
	 UqSmvd1cf8D63Rdr+A6AfyG6QDpeYmV8JkyGP7BwK8LVsR7I3YXw9i4nu04Aq0/EUOnNa
	 yWiv0ToSR5N2cjL5apzLTY3d7tkU/OosLpDI+ut6v+CTfikvJKYI06i5w10TE6pLtvPj6
	 /HU/oGti6rMY6Wb+W4YKI6bN988dWkbN8YAt0O8LWbOx/0/ZrAq6TRmjZZYUD5mfHFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N6NW3ZN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C3B606A329;
	Wed, 16 Dec 2026 16:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N6NW3ZN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75231F00936;
	Wed, 16 Dec 2026 16:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438843;
	bh=L4G55iAAgAYNAMzTEXgw2Unwai32xJl1CthqK3b+Lmw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N6NW3ZN2IpzqkFYsc1Q7E0rSy+94AALA/l15Lf8yg3feGC8LQnZCEkAwy0MrmVClp
	 4ryDXfWH4I8ftIexzLZJIlXS3OijF0sxfi1BGON1YfkkO3eL8jkGwIn4IC5Ko5vjoN
	 tZwQfD51A9u4OST9S2qMeWy3+PmQNjgaDiM49BBA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	Yifan Feng <evanfengff@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.18 488/986] ftrace: Reject "!!" in front of a set_ftrace_filter command
Date: Wed, 16 Dec 2026 15:45:47 +0100
Message-ID: <20261216145340.732128910@linuxfoundation.org>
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
@@ -5783,6 +5783,13 @@ static int ftrace_process_regex(struct f
 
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


