Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869211;
	b=tNRAkm9ogSUZRi3a/aGykC+T90iJhDyjICi+jvCnHQMkZbakaBV8EEyOJBoaeX9XefkL
	 7u5t6GF+QXER28/n/hGqope36w+xcuLrltY23aAFC36B8iBRxy/aG95OGJVB5JcN9YDqW
	 UyKO9NNTFYbWvljPe646hqYpClHWVCQd05desNtSQ8m6IRrulUv2OaU8A7FSgTcUvg7RR
	 e5p3tafY11TxA8GQ3MltjDGQlruz4WXOqPW4OvtoEWVngEXYYrUrVYDjTTr12QCfB84Id
	 JoYAKifzlaOWU8B24XTheJI3/PtdlcsdUxMp/oqkbwGxezMCeLyc4c1uQqF3EHeQQTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCASKGL8Ag9JjnP1yqPFceuLpMkmtdxGFnn+FoHBXZ0=;
	b=sdJA/d+VlxDqIYiF4kGC4LcyqlgZDsvUwN8Y+LzQU83jrnjn3hp4Cpwr3hQjWB6whdnm
	 CTUw1kxZ7vsx0TSla9LM6LyijYwYiK32Jicwx0BqZ8uSeU1y1NHew74oXJ6yIG3Ofs+8a
	 wTGL4tVkk1p6yGxyxHpvMR/bZc2XAdn67hbexWaMtpqenYEeHWBsUk/TEZREDVnZs542s
	 QWh62cpHfyZ4R3psR80VfIsub7ZV4LN0QhqMXrs4bcvq5Y1f7DSHvQwhmf1ptoPQqotOs
	 uxLacJ42YkqDa8t7i8v7LqLBcCfLVxJq0oZ/t1n4BNK4VRvi2P2FtsLgrjEF9ERwQLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OPQg8QQS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF6C606A31A;
	Mon, 21 Dec 2026 16:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OPQg8QQS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9861F000D9;
	Mon, 21 Dec 2026 16:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869211;
	bh=PCASKGL8Ag9JjnP1yqPFceuLpMkmtdxGFnn+FoHBXZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OPQg8QQSuvbBScGdwC46u3quDXQEO8w6bskR1NEA3aEMBDGDOdJl7l0bHeSvxkC5k
	 wYJppLCYhKj40swlhjZ7rxauOTqrnoMuMc0dukDvE9+Mo0k47ffdHeJEZAOKjdZWSk
	 M8/9Dr42Mr9eUY8a9SjzwMtLcNxPrly2eY6zYBsA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 305/359] tracing: Fix double free of event probe data on registration failure
Date: Mon, 21 Dec 2026 16:53:25 +0100
Message-ID: <20261221155113.122809442@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwon.cho@skku.edu>

[ Upstream commit db29e94eb11396e6981f442777241dc66f65bfe2 ]

event_enable_func() hands a newly allocated event_probe_data to
register_ftrace_function_probe(), and event_enable_init() takes a
reference on it for each function it maps. If the update of the probe's
filter hash then fails, register_ftrace_function_probe() calls the free
callback for those functions. Dropping the last reference in
free_probe_data() removes the soft mode, puts the event reference and
frees the data, and the error path of event_enable_func() then does all
three a second time.

Let event_enable_func() hold its own reference on the data while the
probe is registered and drop it once the registration succeeds. A failed
registration can then no longer release the data, and the error path
releases it once.

Link: https://patch.msgid.link/179703903735.1977124.4627732198425535429@skku.edu
Fixes: 8d70725e452c ("ftrace: If the hash for a probe fails to update then free what was initialized")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index ba8b96c2a5107..918700f3fe03f 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4520,6 +4520,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	data->enable = enable;
 	data->count = count;
 	data->file = file;
+	data->ref = 1;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
 	/*
@@ -4529,8 +4530,10 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	 */
 
 	/* Just return zero, not the number of enabled functions */
-	if (ret > 0)
+	if (ret > 0) {
+		data->ref--;
 		return 0;
+	}
 
 	kfree(data);
 
-- 
2.53.0



