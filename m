Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381360;
	b=5JyVYxHjXdPNvCIaKDIwr3skZxXf9IEc0RxP7hKUqSTx5CUMzAC3kEgDcjKGpyRiY7a7
	 Iir0lyrcFFlNP+UKzberbrwJ6pPPy3O+PVCy0JwSTzyx46qEVord23rPnBP7gn2ZBXARX
	 yyJ8CnD5VDHyOQQKfosku3JV7l7zdQVBGN+WUmHjqiBt1zFT1f4/h7Ph1atJz3E8cmaxP
	 52wpf89as+TsPCB+Xc/Heqfa6v+5BZlO3Pg4kxafjzZNFs+e/SoLMPDPa4GOFf+J2yIBl
	 vsMu1al5OH5fGb6aJO8CkJZNZdhJw5Xun7R44WR1yTxWMzG4plbQz1CzS1Hz5Za7d+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JrE35Lqf0TeeHFVrx9nG/DEv+daMGpQeZ2xpcsthrHQ=;
	b=BfYlXlD+dYnVYZ0FnBnNJPvE1Mk7iDyB0I1tD43i+6oSzSI5H+ZujSIiiETusj+Hjew0
	 +uLHyWOJXj41TnwfYZ+ZjUfavbEeKCZRYnKRpj7cFf/cW2W5TGMnHVfDsxxRff5yz5/KD
	 9Oy6cflYocxstiuvrapA0t0SKVfr78oNe7tH/j/buR3L9U8rThYkXmLtrysnK1sQu9mqu
	 uCComrZTe0H16xIgMxSKYCW0keB71671F/BG708oSCJ7BenDnPed79skSpEDNe8ZL0n5X
	 CIJnhIX0XlyKH8eGohNr870/evMLwCmb7++xNT3OPoCA7x+sRoqhT/c8LKCeYjbLl8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GUwGm705;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D844C606A330;
	Fri,  4 Dec 2026 10:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GUwGm705
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D4E1F0092C;
	Fri,  4 Dec 2026 10:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381360;
	bh=JrE35Lqf0TeeHFVrx9nG/DEv+daMGpQeZ2xpcsthrHQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GUwGm705XxbBUC8/O/mO/lNM7unQBYGb3qTxiTCvKCby6kaiu6+2r4oHfzRLJfjhf
	 HKXs8Jfolf8isP06fj7O2YqmuOZek+Pbl8ViJqtmJvBJtq3bceRcw3tL+79YGY6llW
	 7OCXYez3NKX2n1+0jinfyuZWLw/y4IC957wPg/7k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 7.3 671/742] tracing/filters: Fix false success return in process_system_preds()
Date: Fri,  4 Dec 2026 19:08:55 +0900
Message-ID: <20261204100652.892949903@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 5d4eeee1697e63cc0010cf34910a72c0f4776e42 upstream.

In process_system_preds(), "fail" was initialized to true to indicate
whether any event in the subsystem successfully applied the filter.
However, "fail = false;" was placed at the end of the event loop outside
the error check, unconditionally clearing "fail" on every iteration even
when process_preds() returned an error.

As a result, if every event in the subsystem fails to match the filter
(e.g., an invalid field), process_system_preds() returns 0 (success)
instead of -EINVAL. Consequently, create_system_filter() considers the
operation successful and silently resets the subsystem filter display to
the default global filter message instead of reporting the parse error.

Fix this by clearing "fail" only when at least one event filter succeeds.
Consolidate the cleanup logic in fail and fail_mem by using ret
initialized to -ENOMEM, setting ret to -EINVAL in fail, and falling
through to fail_mem, freeing any replaced filters via delay_free_filter()
if !list_empty(&filter_list->list).

Cc: stable@vger.kernel.org
Fixes: 80765597bc58 ("tracing: Rewrite filter logic to be simpler and faster")
Link: https://patch.msgid.link/179324101176.752804.17624386967710135045.stgit@devnote2
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |   17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -2270,6 +2270,7 @@ static int process_system_preds(struct t
 	struct event_filter *filter = NULL;
 	struct filter_head *filter_list;
 	bool fail = true;
+	int ret = -ENOMEM;
 	int err;
 
 	filter_list = kmalloc_obj(*filter_list);
@@ -2296,9 +2297,10 @@ static int process_system_preds(struct t
 			filter_disable(file);
 			parse_error(pe, FILT_ERR_BAD_SUBSYS_FILTER, 0);
 			append_filter_err(tr, pe, filter);
-		} else
+		} else {
 			event_set_filtered_flag(file);
-
+			fail = false;
+		}
 
 		filter_item = kzalloc_obj(*filter_item);
 		if (!filter_item)
@@ -2312,8 +2314,6 @@ static int process_system_preds(struct t
 		filter_item->filter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
-
-		fail = false;
 	}
 
 	if (fail)
@@ -2328,19 +2328,18 @@ static int process_system_preds(struct t
 	return 0;
  fail:
 	/* No call succeeded */
-	free_filter_list(filter_list);
 	parse_error(pe, FILT_ERR_BAD_SUBSYS_FILTER, 0);
-	return -EINVAL;
+	ret = -EINVAL;
  fail_mem:
 	__free_filter(filter);
 
-	/* If any call succeeded, we still need to sync */
-	if (!fail)
+	/* If any filter was replaced, we still need to sync */
+	if (!list_empty(&filter_list->list))
 		delay_free_filter(filter_list);
 	else
 		free_filter_list(filter_list);
 
-	return -ENOMEM;
+	return ret;
 }
 
 static int create_filter_start(char *filter_string, bool set_str,


