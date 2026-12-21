Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870012;
	b=JQ3V2f9Cg7qyoVdN0g3uCuwKlbKhjyu0fEk9BwIeEwNvByNc0AQJ3C17ZdiAWtEADqXB
	 VqLeqAmyrqvvaCUN+0FN+/WoMiR3l9bgEHnR58mCkDD0sf04sQsoZHv0o8fNT/RZmDQeW
	 JuQe2tYPUW5Pwdlj/TflPyqQyYOq1ML2MjsnQQ/AYVJGIVxD2KjZwoRmhLW23T1KT1eJG
	 kyEbwltaJYFzMuXSTgMWlqXYEnV93AILeE7YoHq8ncWWATCqModCI+Z2NIp1sao8y7Kw/
	 yXnE0V/dcQXW+OBE9YySi7rpWk1aVtlnv73vOoy56SRu8rHex1k2D71g9ynPuxqp8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LImAJBCRzqjwe3LRK7rtL703wH+sgTVosZVAOsDF5hU=;
	b=wSCfa9r5v97luhuppyTI+K6qLQhGdeJD1wcxOfaxK52hBJ3+FOfXLEunM/GtgTDTj28G
	 udlH7kPBeitdJqxTyfubFCZ3huj1NJy/z3a+W0uHEroOzHNRJREHW6mfdf9c3IQ/Egx/c
	 CcbqHWNB1NDqaQRr+iavuPFY/Co/vObs/kmveqYGDeBCHz0HWbl75nfI7C1uH29560HbB
	 cRXA6KHaIl7wednab1BaIZdktFjDidZCj9oWkicqvdInLxmD7NwCuXm0M9yTF35a9q7lo
	 Os6mGflVSmBsiLEJNgqigQjIxutMYoo/5qZ/t6c1Mga1ylmCgSjoBvUgehylYOSokxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YUzD2nmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B51F606A31A;
	Mon, 21 Dec 2026 16:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YUzD2nmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4DC1F000D9;
	Mon, 21 Dec 2026 16:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870012;
	bh=LImAJBCRzqjwe3LRK7rtL703wH+sgTVosZVAOsDF5hU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YUzD2nmyWnXOqbzF0o5hn3G5OIrT9PZkAkv3ZHZYvb3sMd0C7kjA46ERrPBE1GNdM
	 Nd8nV8lkYPLyTySubGNX1wSb6tqmJLJKHk3W4Hf01va0EgRDKCLn4DF0z6nmmnG/ik
	 hqiHfjcYPZxpR1F2OdXOtIYYtudBlODkXID4VR3s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 264/336] tracing: Fix double free of event probe data on registration failure
Date: Mon, 21 Dec 2026 16:53:25 +0100
Message-ID: <20261221155109.511763575@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
index 3b85273dc40c1..a342e24f35d73 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4233,6 +4233,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	data->enable = enable;
 	data->count = count;
 	data->file = file;
+	data->ref = 1;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
 	/*
@@ -4242,8 +4243,10 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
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



