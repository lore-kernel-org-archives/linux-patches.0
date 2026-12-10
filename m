Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915631;
	b=lqUq1K7SU36ya/ldfGQ2dbkXymKW6/9R4KhEdjqf1ylbFxBNBEfOZhzSL7P6o6iaizQV
	 Jil+tfsN1s98dlInCFvQIdNw8ne1VMu3PBqn8ntkjvlG3gZB7+niS86a0qi5DzUkQjYgX
	 j7NRd5Y8kq0se41B2Gq6qhkw7KJvNJHLBrPmLfuesrIDqpSsCNen3NqGCkigvPBAv68AG
	 4LDijbNC/tK9VVZHq+fdaqEaLtu+4JaUY4eskgKsjGvQUFglbLmBa0RN99fv/OdQgLKEc
	 MCD9/+tuzggZWLKd83hdAgUcuiDUTYv53pP4WO91unq8bkzeB/xYy3F1tSvmpAIt5Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xBTlikhuOznNSmsDRFC3YQP+m13Sn/rbnqdYy9mzhYw=;
	b=L+u8x/ghNVSO/OrDM16RU3MC9QFjyPRFMcdW7eWcz6s6WPfF1OGezXMZlr8ox3HSGR06
	 hsuwxVGBrCT2XITOMR3/+IBOeFFvRe5nPnNR+IvKJ61pSIwatf28C6jKbq7Xn+9bTn8Z1
	 vAtLAmfD2N81MdPKu3O3DVTgSES3dz5P8fcmPXqQmAxTJvJwiuEOZsxF3Xdl5+Rl71bQY
	 pRgHSf8/+h4UqCXOcG46AGzyVKhLOw9Gbeyam4h3FegQYrHeA/kbKSXArmwJw/AqnpW7R
	 hQ+ktNA0mo6IlfSgzIWFpnX1QTMmusPkw8v4fi9NNrdWZFKPDIBUKenhOdeS+uh/xfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EA57NoMO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC5E606A31D;
	Thu, 10 Dec 2026 15:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EA57NoMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF0731F00936;
	Thu, 10 Dec 2026 15:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915631;
	bh=xBTlikhuOznNSmsDRFC3YQP+m13Sn/rbnqdYy9mzhYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EA57NoMOMqLGIkr4lM0OEGY4/Tnj+yO/mEwp1e35heILkLOU2DdFZ1V+Voaa8NzlX
	 oVqBxMDDdCI4vZMGUXLZBcJQXTNSIgweXyXe4ciEWzM+ARdYUmMPel+1YMn/6hSLO6
	 cx9iB6q0IpXFSALNEs8PCJPlh4iCaGXjmuzq2HBM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 064/502] tracing: Drop the synthetic event ref when clearing hist triggers
Date: Thu, 10 Dec 2026 14:33:32 +0100
Message-ID: <20261210134024.872689619@linuxfoundation.org>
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

From: David Carlier <devnexen@gmail.com>

[ Upstream commit 2b3bed9617bb71c9b1893d9f54ef8df59a239224 ]

clear_event_triggers() frees a hist trigger on a synthetic event without
dropping the se->ref taken by event_hist_trigger_parse(). Removing an
instance with such a trigger leaves the synthetic event busy forever.

Cc: stable@vger.kernel.org
Fixes: 4b147936fa50 ("tracing: Add support for 'synthetic' events")
Link: https://patch.msgid.link/20261022205405.1228742-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Added the upstream hist_put_synth_event() call before the tree's existing data->ops->free(data) in clear_event_triggers(), since free is not reached through cmd_ops here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.h                |  2 ++
 kernel/trace/trace_events_hist.c    | 20 +++++++++++++-------
 kernel/trace/trace_events_trigger.c |  2 ++
 3 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 640257a8405d7..935d9077d71a1 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1599,9 +1599,11 @@ extern const struct file_operations event_inject_fops;
 #ifdef CONFIG_HIST_TRIGGERS
 extern int register_trigger_hist_cmd(void);
 extern int register_trigger_hist_enable_disable_cmds(void);
+extern void hist_put_synth_event(struct trace_event_file *file);
 #else
 static inline int register_trigger_hist_cmd(void) { return 0; }
 static inline int register_trigger_hist_enable_disable_cmds(void) { return 0; }
+static inline void hist_put_synth_event(struct trace_event_file *file) { }
 #endif
 
 extern int register_trigger_cmds(void);
diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 0975d59cac2d1..41a896d334507 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6725,6 +6725,17 @@ static bool hist_trigger_check_refs(struct event_trigger_data *data,
 	return false;
 }
 
+void hist_put_synth_event(struct trace_event_file *file)
+{
+	struct synth_event *se;
+
+	lockdep_assert_held(&event_mutex);
+
+	se = find_synth_event_call(file->event_call);
+	if (se)
+		se->ref--;
+}
+
 static void hist_unregister_trigger(char *glob,
 				    struct event_trigger_data *data,
 				    struct trace_event_file *file)
@@ -6780,7 +6791,6 @@ static void hist_unreg_all(struct trace_event_file *file)
 {
 	struct event_trigger_data *test, *n;
 	struct hist_trigger_data *hist_data;
-	struct synth_event *se;
 
 	lockdep_assert_held(&event_mutex);
 
@@ -6793,9 +6803,7 @@ static void hist_unreg_all(struct trace_event_file *file)
 			list_del_rcu(&test->list);
 			trace_event_trigger_enable_disable(file, 0);
 
-			se = find_synth_event_call(file->event_call);
-			if (se)
-				se->ref--;
+			hist_put_synth_event(file);
 
 			update_cond_flag(file);
 			if (hist_data->enable_timestamps)
@@ -6910,9 +6918,7 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 		}
 
 		event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
-		se = find_synth_event_call(file->event_call);
-		if (se)
-			se->ref--;
+		hist_put_synth_event(file);
 		ret = 0;
 		goto out_free;
 	}
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 3ef1fe15493d3..304ad15c8866b 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -516,6 +516,8 @@ clear_event_triggers(struct trace_array *tr)
 		list_for_each_entry_safe(data, n, &file->triggers, list) {
 			trace_event_trigger_enable_disable(file, 0);
 			list_del_rcu(&data->list);
+			if (data->cmd_ops->trigger_type == ETT_EVENT_HIST)
+				hist_put_synth_event(file);
 			if (data->ops->free)
 				data->ops->free(data);
 		}
-- 
2.53.0



