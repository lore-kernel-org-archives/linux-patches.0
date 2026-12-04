Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382863;
	b=obFYT+DmQhvO/AuX0kPayeCVBJwaVzrXADdcd+uNgNBMVPvJhl+sQZO2u9qoUBorpmXj
	 xsswZDomRVEngjnJomEv0XTQ6svHhmsbTSxVwBmxriSneDxjsx20eBXG9Mz3OB4hoQlNI
	 6vnd+JG34MWqzsKSi2rH4JkOQF+hziFFYjNEd0ioTZHeAfXsRn1Sud86G6MeIwWpPOJpG
	 L9jMQswhCPAYheDNlo61yTfj9t7UVZxUIpD5npOZlXoN5zEFUZVaZqHRaj1XYZ35jd3rN
	 iOtTObJTyN8b1HMQlxFzptLiJwzXrNQKEicaF4QhGxYKTZfmlUmwKvJp4+Odi8l7iGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jSdeLiNJpGytA0z0aPJ8DRxJTcp1gKFk5epIegNN4Xo=;
	b=kinloiz6VWcBpWCduKZWpgzy+Og8lGFoqGw0yEnXJqbxn1tAUcCi8YSmVCt+eTlccJvN
	 pN+Vj09X/oDiOwuDCL4SdyENT9GoIzbPugPm8qkDEdn9F1IgQkeVK9zfM1Y4skLmLiUvA
	 hFevZnOWJ6dWpQPCowEJ5B9AEb07EXakJF39+AFXMaHhpCWDLNSYHdrmSNIkXvgEuKSwu
	 wMIf1keqmgCUBTVP//oNLv3OQ59Rl4+KzoKT7LFqJAHR52rOQV8QhE8ZZJnYOzWLzVVIr
	 7W/pjsSaighZ/UpOhcY7+KNLBH/42YTTEQAAutNlqfuInjVTc/4VG8vuQ8gZokfnqIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N4xWsRCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C55F606A333;
	Fri,  4 Dec 2026 11:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N4xWsRCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5F81F000CE;
	Fri,  4 Dec 2026 11:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382862;
	bh=jSdeLiNJpGytA0z0aPJ8DRxJTcp1gKFk5epIegNN4Xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N4xWsRCWUAo3p8o5sexHXpbfv9w4NLKe056XIopo1IZqq6hDMu/RdvInPrBZkg4dl
	 2q6h8PdeWNJdqOWsO6VoilEBzwd/6oK3nLGgdsorLSj6bIcq8J5n5gscpQO2pSIhfM
	 H0OSpDw2E6YUxuXSzdvrazr1JXIxIa3sojzYsZDk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 586/703] tracing/filters: Check for missing operand after operator in parse_pred()
Date: Fri,  4 Dec 2026 19:08:05 +0900
Message-ID: <20261204100643.346541308@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 42647658bdd8434a90c1b63391081396f36820ba upstream.

In parse_pred(), after matching the operator and skipping whitespace,
the filter string may terminate (str[i] == '\0') if the operand is
missing (e.g. "ip ==" or "common_pid ==").

For function events, the loop 'for (i++; str[i]; i++)' unconditionally
increments 'i' past the NUL terminator, causing an out-of-bounds read.
For other event types, allocating a predicate only to fail later during
value parsing is wasteful.

Check if 'str[i]' is NUL immediately after skipping whitespace after
the operator, and report FILT_ERR_INVALID_FILTER.

Cc: stable@vger.kernel.org
Fixes: 80765597bc58 ("tracing: Rewrite filter logic to be simpler and faster")
Link: https://patch.msgid.link/179323789181.740114.16161070743864669086.stgit@devnote2
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1712,6 +1712,11 @@ static int parse_pred(const char *str, v
 	while (isspace(str[i]))
 		i++;
 
+	if (!str[i]) {
+		parse_error(pe, FILT_ERR_INVALID_FILTER, pos + i);
+		goto err_free;
+	}
+
 	s = i;
 
 	pred = kzalloc(sizeof(*pred), GFP_KERNEL);


