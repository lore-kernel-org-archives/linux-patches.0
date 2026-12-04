Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386821;
	b=WisC5NBTLjP8NVYPLKQlE+C8mTP5ULfs6eCVej08J4e+Fj9QZFyW2uQGzYeNncQeyiCS
	 Rl8eqCWUU9G69c4VfIIzJMs+iV3N1n0gHR/Cl6oLc9Yfv5FFnmF+0xvsfe0NVximnuI/d
	 7XJQfIinSazQ8z1smuQ5usA5HUX7pGJPdzNesFSo++a9b44sCaLT7jRR+7j9Bb7wPEQk8
	 xDRXtxdgw0N6MpUIoEkMYn+22fMfQT51HFKoPrUPj35ZaEjq1Dvx2NeKbpHh94Dd6cK7e
	 syFyUp7l+4/rwp0WhKkMZhQymTitFnY/BnLDG5el/Mwt4UypwwT4JGXPLiM66kz4ulg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+v4wqyqAv4ZSOhEKmhN6V8IA0QUvNfjwO32rQzSN+k=;
	b=mbteR+5H6UV/hHfRQEev7Iazu6DAwkh00DM6pcH9UZtTKKkzsCux9ZELyJqkSouS2XmH
	 YKZNje1JHEStDIXxNlbpM6eTzOcw2QjIKEFj6uktjzr1/3Hdi0w68v6q8O92XK/s2I+nc
	 Hzfimaq5xM5lu7ipzmOpJaxzWYnf9HgEq//RsaDao4veK7FMowXTOKr/R4RQphmQZhQ6x
	 cKYsM1MiLUAYBdJr4kB5JskxdbUjbKentE1nYU5ggoJs92G8y7eh0Xod/fBLKpXlzrTPN
	 4gR9Uu7j4mtoiLh1mx/o+F6K28gBafy7eAjADE857UYA7uR81UeF7HJtjVFuusmLbWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JgyEcS0t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35BB606A322;
	Fri,  4 Dec 2026 12:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JgyEcS0t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21B461F000CE;
	Fri,  4 Dec 2026 12:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386821;
	bh=J+v4wqyqAv4ZSOhEKmhN6V8IA0QUvNfjwO32rQzSN+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JgyEcS0t+7gnptE7YACdHSb1CiA2achki02YH+dHZ5aP612F2RadTbtUtxutEKyp+
	 OF43kHNfvPfRibE+JoApQL6qVyhhOnGXBb4EdzRiC3F8QkYK//rSjcAgKDzGlAux4I
	 PubhWHIgwyxAwQBHBPTDOTz6rTv6BprZvqEdp4Dw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.6 1129/1167] tracing/filters: Treat zero-length dynamic strings as empty
Date: Fri,  4 Dec 2026 19:09:16 +0900
Message-ID: <20261204100731.596412603@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

commit 97adb02064c6e3f378523b35563848cedbc23ec7 upstream.

The regex callbacks use a length of zero for NUL-terminated strings of
unknown size, such as the trailing buffer in a trace_marker record.
However, filter_pred_strloc() and filter_pred_strrelloc() pass the length
from a data locator directly to those callbacks. A zero-length locator
has no data and need not point at a NUL byte.

In particular, syscall entry events can contain an empty captured array
or a failed user-string copy. Matching such a field with an equality,
prefix, or substring filter can read beyond the record. The per-CPU perf
trace buffer is reused, so an unprivileged counting syscall event can
disclose bytes left by a previous kernel tracepoint even when raw
sampling is denied and exclude_kernel prevents counting that tracepoint.

Handle both locator formats through a common helper. For a zero-length
field, pass an empty string and its actual size to the regex callback.
This gives all matching modes the empty-string semantics without reading
the locator's target. Keep nonzero fields and the legacy trace_marker
unknown-length convention unchanged.

Fixes: 10f20e9f9da9 ("tracing: Have zero size length in filter logic be full string")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261006225642.58778-1-kylebot@openai.com
Assisted-by: Codex:gpt-6-astra
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |   38 +++++++++++++++++++++++--------------
 1 file changed, 24 insertions(+), 14 deletions(-)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -889,6 +889,25 @@ static int filter_pred_pchar_user(struct
 	return filter_pchar(pred, str);
 }
 
+static __always_inline int filter_dyn_string(struct filter_pred *pred,
+					     char *str, int len)
+{
+	int cmp;
+
+	/*
+	 * The regex callbacks use zero for an unknown-length, NUL-terminated
+	 * string. A zero-length data_loc or rel_loc field has no bytes at all.
+	 * Match an empty string instead of reading past the end of the field.
+	 */
+	if (!len) {
+		str = "";
+		len = 1;
+	}
+
+	cmp = pred->regex->match(str, pred->regex, len);
+	return cmp ^ pred->not;
+}
+
 /*
  * Filter predicate for dynamic sized arrays of characters.
  * These are implemented through a list of strings at the end
@@ -905,13 +924,8 @@ static int filter_pred_strloc(struct fil
 	int str_loc = str_item & 0xffff;
 	int str_len = str_item >> 16;
 	char *addr = (char *)(event + str_loc);
-	int cmp, match;
-
-	cmp = pred->regex->match(addr, pred->regex, str_len);
 
-	match = cmp ^ pred->not;
-
-	return match;
+	return filter_dyn_string(pred, addr, str_len);
 }
 
 /*
@@ -928,13 +942,8 @@ static int filter_pred_strrelloc(struct
 	int str_loc = str_item & 0xffff;
 	int str_len = str_item >> 16;
 	char *addr = (char *)(&item[1]) + str_loc;
-	int cmp, match;
-
-	cmp = pred->regex->match(addr, pred->regex, str_len);
-
-	match = cmp ^ pred->not;
 
-	return match;
+	return filter_dyn_string(pred, addr, str_len);
 }
 
 /* Filter predicate for CPUs. */
@@ -1019,7 +1028,8 @@ static int filter_pred_function(struct f
  *
  * @str: the string to be searched
  * @r:   the regex structure containing the pattern string
- * @len: the length of the string to be searched (including '\0')
+ * @len: the length of the string to be searched (including '\0'), or zero
+ *       for a NUL-terminated string of unknown length
  *
  * Note:
  * - @str might not be NULL-terminated if it's of type DYN_STRING
@@ -1028,7 +1038,7 @@ static int filter_pred_function(struct f
 
 static int regex_match_full(char *str, struct regex *r, int len)
 {
-	/* len of zero means str is dynamic and ends with '\0' */
+	/* Zero is reserved for a NUL-terminated string of unknown length. */
 	if (!len)
 		return strcmp(str, r->pattern) == 0;
 


