Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389577;
	b=bRca/32JWZUszifcrdTdOylRZv91LAKEuYitRUUkyIZGHbvi1xJW2AwUKTYdQ1EGGygI
	 e/P/2bk9+pzLigrfU9v5PVZXHkJkf3hgz2v26WpGKnOVPUelJFEEz4Gw84Y5yarYoXwWi
	 DXFTk8kfb5sd9UebUJoyNTkt8Qt57OrPT/PUomVMSqjB5pejl+i7ShDTF/lttBJfogcop
	 u+ipWpki4UNe3WBjW6lrutZ9eCge0pVfw2vc874mVdAMbOLL+qt4VJpW8nMYzEGQeNqkg
	 0Rzv2spkRjDnUcQN7VCZ5ct6wdzU0jtWOH8XieOYT2u/AuyOCL0+QYBdXReMnbz2p/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fb0qXBM7mFjDvST1TUyT9HL0bqedZwivKNyrZFjJtNk=;
	b=pcQF9TDAQ04jC6W+H+kzI38eWCdLGs4w/6ZzxhGcB9kEkq4k1pCkkeCEUBhLFXORlhTV
	 3vIshwA+LpAPUyQIl0QNFqOl9FskwB8ANzM/9giPeR4chZneYvGpDejjjp2WG3g3+fyxd
	 bsBl/TTKYsx/Q8G/Nan3tjXT0kOBdh7tkDpBSrZ1SdBFdlC8r0HoEQ6rpGmaKgWwdZBhh
	 c65xZmKLxVdeE1wJvxcFQxGFS/QzR+6J4iDGek0xyKjLhir5nM7iXtS41f8LYm3+sdV7O
	 D5SSTgNvGkWB7rI8OwtGMn1aKNy/NhVH24Taw1quxwcuJuwjNmUZ9C6Iv0z4YRq8cIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FoEj4BVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D9A606A32D;
	Fri,  4 Dec 2026 13:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FoEj4BVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BC231F000C2;
	Fri,  4 Dec 2026 13:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389577;
	bh=Fb0qXBM7mFjDvST1TUyT9HL0bqedZwivKNyrZFjJtNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FoEj4BVwJYKWozjAN+Vm6VXTRvCM/rCoHTd4oLR812kF000b6ZZxjixsAVkJ1mAe3
	 +w68sga5whhyynuoBG85W/vXaa17WGhywJmsM3K7tzvfZG4DJ69BOM/rH00jvC4Gdx
	 GnCfwYw8g5V7Kj4ys4VkQ6L2OZDRGn6V/7XKlbR8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.1 1019/1059] tracing/filters: Check for missing operand after operator in parse_pred()
Date: Fri,  4 Dec 2026 19:09:10 +0900
Message-ID: <20261204100710.371083003@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
@@ -1420,6 +1420,11 @@ static int parse_pred(const char *str, v
 	while (isspace(str[i]))
 		i++;
 
+	if (!str[i]) {
+		parse_error(pe, FILT_ERR_INVALID_FILTER, pos + i);
+		goto err_free;
+	}
+
 	s = i;
 
 	pred = kzalloc(sizeof(*pred), GFP_KERNEL);


