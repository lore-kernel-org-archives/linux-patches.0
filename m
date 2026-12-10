Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915614;
	b=Ws1OPehFtCEWuAC1136msSGYS251zfRLNEbkxBa3kx4JJ4ufRoPA2Qr1ufkYxsjcxj2J
	 yvL3f+Q/T/kb3GDtYuAgeOGlpIym7WEjMimLHZUWDQ4YdtuV3gSP4zlbB78pCDseAU73z
	 VIqy7kSFXpzWm272aXadiEXrTga6RS97PXkC3pcKlpKeIcNknYW0mqm10N8mPR7zETppW
	 Tv8AMeUR9Mp3tbMp8Y/5+/8KbV057M9RAWL1uahq75F8sDSmcVEWygsO6NS8NAXm4q9UF
	 VR1AlZ+Y6iAz5bFJxlZVJR+VXEVX5bjoCRvW+JHRKzAAENgt+Onap8J6T4VNMFHtttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=acZI5DOwyHNwgBAz96XHT5AiMZKhtHScXkNYvx+Zxuk=;
	b=lKlkBrbXpTmOkGFagoo9kgiQBOp6P86pWJ558mH7ACKr0MNRoEVh+cpn+IyJV0UOW/3z
	 vyJy6JBNA1e17J06C7vOM347v30T8SNVoJ6CxgdnG/6VyNMBCxMJ0c2Ec/e1hu5iaB4bq
	 GxQmu1bdV0V/Z7zB25vAXiL9psuhnVcnEuFPBQEmA664KFE0UhDWRbcJT6OtUp9/CNhXN
	 WVjsU7oe1qI6NNt4I7rHCh8NYaBGMV+qybU1BE9F6PBJ+gz1zqoXV6lI46zNpZZFIJDrK
	 /j620Ci1RmOzRcQ9CSneiEnxCXOD6HovaDUx7LnxZMcdP7FaGQD4L9LHlmgLIWmIwNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bXjFP3ei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0008606A31D;
	Thu, 10 Dec 2026 15:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bXjFP3ei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F0841F0092B;
	Thu, 10 Dec 2026 15:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915614;
	bh=acZI5DOwyHNwgBAz96XHT5AiMZKhtHScXkNYvx+Zxuk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bXjFP3eisiDGS2QrSw5/G1Zwft6wH3DOmIaNyELiR3ah3V2k9w34jt1r12i6ZhxEM
	 8A4oz8s9qfM9sEA6XmQE3FaQM4yJ7b7qzKgiKjMnq3+ZVpTUBDkf4FCxYxmmHAbou7
	 2mnfxoTESqaYOLAuwZ4IRn6HDLApLklhZMfVr8q4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 095/502] tracing/filters: Fix false success return in process_system_preds()
Date: Thu, 10 Dec 2026 14:34:03 +0100
Message-ID: <20261210134025.724522827@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

[ Upstream commit 5d4eeee1697e63cc0010cf34910a72c0f4776e42 ]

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
[ sashal: Moved fail = false into the success branch and used the older local list/kzalloc/open-coded free loop in place of filter_head, kmalloc_obj and delay_free_filter(), so the old filters are freed after sync. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 3191ad15ffada..cb3ee740a87e4 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -2202,6 +2202,7 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	struct filter_list *tmp;
 	LIST_HEAD(filter_list);
 	bool fail = true;
+	int ret = -ENOMEM;
 	int err;
 
 	list_for_each_entry(file, &tr->events, list) {
@@ -2222,9 +2223,10 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 			filter_disable(file);
 			parse_error(pe, FILT_ERR_BAD_SUBSYS_FILTER, 0);
 			append_filter_err(tr, pe, filter);
-		} else
+		} else {
 			event_set_filtered_flag(file);
-
+			fail = false;
+		}
 
 		filter_item = kzalloc(sizeof(*filter_item), GFP_KERNEL);
 		if (!filter_item)
@@ -2238,8 +2240,6 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 		filter_item->filter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
-
-		fail = false;
 	}
 
 	if (fail)
@@ -2259,23 +2259,19 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	return 0;
  fail:
 	/* No call succeeded */
-	list_for_each_entry_safe(filter_item, tmp, &filter_list, list) {
-		list_del(&filter_item->list);
-		kfree(filter_item);
-	}
 	parse_error(pe, FILT_ERR_BAD_SUBSYS_FILTER, 0);
-	return -EINVAL;
+	ret = -EINVAL;
  fail_mem:
 	__free_filter(filter);
-	/* If any call succeeded, we still need to sync */
-	if (!fail)
+	/* If any filter was replaced, we still need to sync */
+	if (!list_empty(&filter_list))
 		tracepoint_synchronize_unregister();
 	list_for_each_entry_safe(filter_item, tmp, &filter_list, list) {
 		__free_filter(filter_item->filter);
 		list_del(&filter_item->list);
 		kfree(filter_item);
 	}
-	return -ENOMEM;
+	return ret;
 }
 
 static int create_filter_start(char *filter_string, bool set_str,
-- 
2.53.0



