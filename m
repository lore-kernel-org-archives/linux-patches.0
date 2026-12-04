Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386830;
	b=ydbhByKQuYdc1Oqsv85WLxjE2enThqli1ATTMifjIFFRhbA4bqyi/42stEByNCu3xtZB
	 4wFbhPzCO+c/P4TcZ+WSq7ALk5BmhAUE1SGLCHJizYshalRlLMfOoyRnJAy8jQ9bLo74M
	 bF8csBFJdkq/MUSz3cgM0BSA8Rgz2c9mDyojNCFwYFPuNiidECFuVh7F+OmDhJhAU0b7X
	 /eeZdQQZKDspcYzwONZ8qGXVOLYMn9jRA/s8DOiMXGkXLtnHGc6CMF2SojRT8mgK+lG/r
	 UofI9RddC+SQyuJz7lHywTnbXWKNsKh1xJATJBLefo9kfKog6doq52xKo9tgkb4XXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XqkZQhrGt7fwO39orrMzX8BcUPdHEtrIrnhBxxcMEFE=;
	b=43N69vtbnLMPHNttEJKOfjn3v5vT7AdIfQOi0fziXkhREhynEH5gPqx0cZeLsrgnSEJM
	 piChKBZiltN6oTPLxZEzyyf58xs4x8XTPV59e/2vs6l/fyPxL3JNV/bD8wt9ReMUcPHo0
	 kSyAiF3omCgSb8subFac9E4d1FEZch7c82rsNoGfFynYlY8zznuMP0etznM/za59WLnYv
	 d61SSoFLBhEECtqs9tkNMYJ870a1n/etWxcbK5scPt2Wblds5Q57HJVsUEs2LC2Ta1fkE
	 a2GI3ePJ2CACQy6JMc36bepG4+G0eSKD8uHgmGIFW1o6YmSR/7yDADVcZ28vZigEZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p2rZ5YCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02E7606A338;
	Fri,  4 Dec 2026 12:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p2rZ5YCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B301F0092C;
	Fri,  4 Dec 2026 12:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386830;
	bh=XqkZQhrGt7fwO39orrMzX8BcUPdHEtrIrnhBxxcMEFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p2rZ5YCOznWkFm9haQHeirab33AYB5xzr750fNrWYt+HJBMoh3kalYI1ccE1uU8M8
	 Wfek3r4BesJRZ2/5TUbt7qSd6gikyR/NJNyzxQiNbe2vMhNGJWoG3d9BTQV5jJXWfG
	 R/ij7l03zHEfVluixXv9dSmXPNSpEGPu0e5ZNjYY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH 6.6 1132/1167] tracing: Ignore .function on the function trace event
Date: Fri,  4 Dec 2026 19:09:19 +0900
Message-ID: <20261204100731.673238728@linuxfoundation.org>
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

From: David Carlier <devnexen@gmail.com>

commit 56ce4ed6316cae9536ea891d6686b92f1d930c00 upstream.

For the function event, parse_pred() handles the .function suffix
before the ftrace_event_is_function() case, so "ip.function == schedule"
builds a predicate with no regex. Setting it through perf then
dereferences the NULL pred->regex in ftrace_function_set_filter_pred().

The "ip" field of that event already takes a function name, so ignore
the suffix there and let the function event case handle it.

Cc: stable@vger.kernel.org
Fixes: cfb58e278c6a ("tracing/filters: Dynamically allocate filter_pred.regex")
Link: https://patch.msgid.link/20261119080139.131834-1-devnexen@gmail.com
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1593,7 +1593,9 @@ static int parse_pred(const char *str, v
 
 	/* See if the field is a kernel function name */
 	if ((len = str_has_prefix(str + i, ".function"))) {
-		function = true;
+		/* Ignore if event is already a function */
+		if (!ftrace_event_is_function(call))
+			function = true;
 		i += len;
 	}
 


