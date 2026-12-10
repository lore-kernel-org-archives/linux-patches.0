Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916936;
	b=vrnMp0K1it0dytdaQmeLlDxzSw2WzNJu1DYXM8aecATJGsaO1Mf7tNN7rnAHaOLKS3/F
	 LnfnTrr0pMUQAbzdjKupWzIs0KJ3f7fxw8t2SquVEyB9bhHHsFAfNqYlhqhoTNeYhsqQv
	 sjJMubDVRnvhD61Nija59rKRXLQvTKu+ozxkLXJtP6drtniUAjIFzDk5RsggW+XfUXhOB
	 K0F+nAva3kKMGXQD1zB8qBp9q8yT3FSZ5RHvgyGAWHRBkR3EXthHWzQiXb16SM478AePf
	 3CRTme0k7av21nXd5s9ZO9F6XzO3DprqKu7+iK+SCGM2u9BSpubFLpKU0jXJTXyY+2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=honXDYMXhTo501FVcQuxcIpRKpyv4Kzx5J/aSx4We+Y=;
	b=3RtZ2qzQQ2eAKJhHoo9FL88jF7VLUsAIz191vW3hN3NrCepLQbeIVOWqIgLfNt/Vabo0
	 kRdy1Hp+0AzfGswh38ZPXse78v/P6yUNvHvC+7UU4HXyOUqsUtuWh8+pFLk552PBOpyGw
	 GYsyAxghCOh/eXuJoQVpl3kjf6B3h405Zq9PptlaL4OXoB5EO8YT+L/7QA8KR53W1VDLo
	 cc5PBhLxLLZHOaPcdPjpy8Wx7wof259jF95knaHrJOMycqykuegeTzSCsnl4IbYal5KHA
	 Bb+IdhG4+1pw89V1PMk0CuTBfWD7Dfx2vTJj0VsV6e0gMTF9CraSw/b5aragQfCMecg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RXGEvpXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69AB606A327;
	Thu, 10 Dec 2026 15:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RXGEvpXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 481451F00936;
	Thu, 10 Dec 2026 15:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916935;
	bh=honXDYMXhTo501FVcQuxcIpRKpyv4Kzx5J/aSx4We+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RXGEvpXJNnNt8RJyQaMX3x/Hd4H/CCDZeVpfY56QbELR7cTZ89729aTxywWjDkkEW
	 93/BZmvgK6X/hRamJBnrM1AA21pqm9nHUncG5mHV3n+h4n70yixdHnDNienq/EDfXB
	 RRvEVXTHbbjiSzpZ8BnJTmrtTQY5ais9lizsoY1o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 051/443] tracing: Drop the synthetic event ref when clearing hist triggers
Date: Thu, 10 Dec 2026 14:34:14 +0100
Message-ID: <20261210134021.252052497@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: the added and removed lines are upstream's; only the context differs, where this tree calls data->ops->free and upstream data->cmd_ops->free. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.h                |  2 ++
 kernel/trace/trace_events_hist.c    | 20 +++++++++++++-------
 kernel/trace/trace_events_trigger.c |  2 ++
 3 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index c6b3eba6899f6..b054aa569a1ac 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1542,9 +1542,11 @@ extern const struct file_operations event_inject_fops;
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
index edffdcffdfb71..9c5fa3c8b6e00 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6413,6 +6413,17 @@ static bool hist_trigger_check_refs(struct event_trigger_data *data,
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
@@ -6468,7 +6479,6 @@ static void hist_unreg_all(struct trace_event_file *file)
 {
 	struct event_trigger_data *test, *n;
 	struct hist_trigger_data *hist_data;
-	struct synth_event *se;
 
 	lockdep_assert_held(&event_mutex);
 
@@ -6481,9 +6491,7 @@ static void hist_unreg_all(struct trace_event_file *file)
 			list_del_rcu(&test->list);
 			trace_event_trigger_enable_disable(file, 0);
 
-			se = find_synth_event_call(file->event_call);
-			if (se)
-				se->ref--;
+			hist_put_synth_event(file);
 
 			update_cond_flag(file);
 			if (hist_data->enable_timestamps)
@@ -6598,9 +6606,7 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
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
index 401d88d3b2c4b..07c6633bb0564 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -514,6 +514,8 @@ clear_event_triggers(struct trace_array *tr)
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



