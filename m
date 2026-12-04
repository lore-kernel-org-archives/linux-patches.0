Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386815;
	b=o3rgX3RaR6bqpuN1652v0vaCuPstCouJi9zw4FXkOXqbaJRECftfdJy7674n29ywu4Ob
	 vBZxPYkJiZ0dUCoaUa+w66oCl2QWY3CLF3MD39mSilceUmtSwnuH+L3IBaG7SpvtUwJzK
	 +TszvLkiEtn6PUfWDee9WCgEx4mu2ogn5s6ldqbFj7qUVq0pZqbLtRG23xBttZV4CVpyj
	 7l9LkgiV6h+jphMRsVoIvVq9dP1VPPylAx1wk92JOrifOG7n+wpET6My3zEB0aCbmrVeV
	 MlkZar+cgRJRi3wMtM5MXyhtvUXBa2HISCZCp57M65kZIZRaKILlcITWpfUCgqX+r+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ltvH0zlo/k91R4TjKXTa41sHFqN9midiHU0mjipkMpM=;
	b=DOjv3vkf/031oj2cRq42uCvLimeQ0slZerG39P+STsyljacYzLO3zYTbZb2on9klj5G3
	 06LU1+Mb/MHf24WDG9ffViRxZBQaZaGvhSD+eG6pin4ckrm24orPF2wfWHAL329swMslK
	 eUU6kZmBA96PgulCjDpbRjDAXr/NAo9ctdNSLeg4/IR22rjnwRPvLBqMjjlEEquH9wj+X
	 RT8Xk0Xl5R3hb0x9oAyPBww4V9fw9wZOzXmswmIwO63EU3yucV8EOHjdkw4ThcU/mza3j
	 Q61Z4uVr6E80brzuWEH+RvDgSjmI6sen1feew1HrE3FVqPEZOSCM7J+wcsfKaZTVKMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2cWu0m0o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DEA606A322;
	Fri,  4 Dec 2026 12:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2cWu0m0o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6812E1F000C2;
	Fri,  4 Dec 2026 12:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386814;
	bh=ltvH0zlo/k91R4TjKXTa41sHFqN9midiHU0mjipkMpM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2cWu0m0oYrQ4cuEV+u73GxsDSaA42f37ntnZ/tyOMABuXUroMZV3PRQorA6IqCRu2
	 lh6/lW0FQ4bPCY/sU3YuYt8ZCjvVudIg8QB9R141L4BHawEdOFfbCM7IzGGFQ3Q4gg
	 tIihocsqsvQZ32T9fajPpx5e0mvNdMImfxfl25r4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.6 1126/1167] tracing/filters: Check for missing operand after operator in parse_pred()
Date: Fri,  4 Dec 2026 19:09:13 +0900
Message-ID: <20261204100731.519463145@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
@@ -1583,6 +1583,11 @@ static int parse_pred(const char *str, v
 	while (isspace(str[i]))
 		i++;
 
+	if (!str[i]) {
+		parse_error(pe, FILT_ERR_INVALID_FILTER, pos + i);
+		goto err_free;
+	}
+
 	s = i;
 
 	pred = kzalloc(sizeof(*pred), GFP_KERNEL);


