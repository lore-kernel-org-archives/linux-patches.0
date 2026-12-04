Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381383;
	b=PaJs/QeR3iUlCtqhh+K+iOoFkmvhna8MgbF2QtE+yxqZEVxmS0bz/wg8ic5SPYD+RJMS
	 gWUjgps83CLboZWEcRMHVeSXrOCFuhzxWv2nMtFvay63gyk0eMX3I9+R2ox0ITZk4tL/V
	 STf5V7Ui3n7qCgT4/5KMIyy6YWQLZg2Ct8lB4L87RMmIavPyDuAKRLwABfA/i4pCKWwt7
	 1ZcZGfWX1lRtcnjGA4yUzcWS2XvGYhluC1JriJVTFRDszXsYaBBgR7BFSyc+Hm9KfHX00
	 klul1NLCp4lLnYJAX6CI8M9fVIM/1vfj1QtAkDNS+Jzre3z+b9ljLJxTR0WOlZ9GmMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uafH0QKLjD/1ZgIN6IIjKlHz47CNpX9t0LrGKuSQfsg=;
	b=uqy2tREEef26qS8CNZOiS1uVXQcPE6zTls5/yZnSBSKxCffLi/kRS9hV6qLYN0Jr9Pol
	 iO3z5Y0pYpVMVNyzNLxrIvVLtP1dWCzSwH82KWDakm9mtSCiiexsgR7xqgg7UXAzPysIY
	 oW6t3+UXywmKVJ6pIN0hVM2KR56KSUCfw3RgkQzW/6ke1DrkT5ppQQ1gY1D4vZgpm//6/
	 JxBQf8vplDd7TQIAcLbJcmbCW6TpETyLLmi4NWLBasyASiu/mpjsTDLdkmKEIFeY/9jVv
	 L8J2K92VkOpBm1zgl1gLvj10XcAKgZQj0YSUE3KBziNhzA2IYBFBUYfilcwtLNNMl6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V4HCHZQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74963606A32D;
	Fri,  4 Dec 2026 10:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V4HCHZQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F991F000C2;
	Fri,  4 Dec 2026 10:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381383;
	bh=uafH0QKLjD/1ZgIN6IIjKlHz47CNpX9t0LrGKuSQfsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V4HCHZQVWFn0qILrE31JtvxyV4RZ2bABmHQGp+Vteggnu7HxyTTicOn68g3QNqJGp
	 Doyjy5cjCnnbF1hdjWsU84PVhdV22fBqhtQX2IKmVE5LokK350HmZBjsrgQIzH9+ZJ
	 Rc35ghVKYea+LzSi3StTHwCZJTEjuBIlfBA5//hQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	David Carlier <devnexen@gmail.com>
Subject: [PATCH 7.3 680/742] tracing: Ignore .function on the function trace event
Date: Fri,  4 Dec 2026 19:09:04 +0900
Message-ID: <20261204100653.121226065@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
@@ -1722,7 +1722,9 @@ static int parse_pred(const char *str, v
 
 	/* See if the field is a kernel function name */
 	if ((len = str_has_prefix(str + i, ".function"))) {
-		function = true;
+		/* Ignore if event is already a function */
+		if (!ftrace_event_is_function(call))
+			function = true;
 		i += len;
 	}
 


