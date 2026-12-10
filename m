Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916993;
	b=GLTebv0ViS2ynU1Eb2jTt73V7OEVDPXVJiXXEBEfVanIFbkG/UkE8A4qmxNBrCfg6Qk7
	 bvm5Mbme8X9++A5wNBVJ/qS/YbnirOfqxqvX3kpRjfBki/eekfshNiFC/d4a9Dhv8H7IA
	 EnHsMaY/iNoeH1BteOohgkiEHHe08UPPDMwAg2bk2HMii5aMBAzSGH/+wShBffi2LX4N8
	 X6xzvURNI4TJgLp1Qd9iPD/p5sbPGBM8diBFocEJHSCIFjNAzQnj7uy467QZjxpITia1h
	 FhgXV0JgGInCSbH9T7W1FDDBpOlj2dIiWTWxddCAFXaU8Uh0IXqzD5A+4LLlHy0XlUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1U3w376qcszo1/ckQW29W7bD9iO9d7PAHq2k4Jp3E0g=;
	b=YZR5D5c7tgeAYhzQs3h8b6sodIG3yuejWdhR0UjzesknxY+eMoWATiuC8Ldtz4anor8t
	 vjjapFySDrqXwZZ5tj+hVCMmNyahIYcR1PgzF5X2+x4ru7bn3Eu+ApPhdOLNvtWlcCUCG
	 5ZYRzl3JT6JueTX/Yf7V+DzdTRZ7SGiVdH4laGoAP7PomR+LIQ9z6JnTioOySNb2U2LTW
	 XEPq42L4FMoiVgQt6sbgE2Z4TM71m/NduJwQqTL1h47U0Q3Im48zNrr1YnkWf8ciO3eiF
	 J85SejqZAAfKE7cra45WaJntH6xQDrhZjrTroyrQbtAAnVy6mW/OK+3prWsrjhGWo4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXKkrVGC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EE3606A31D;
	Thu, 10 Dec 2026 15:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXKkrVGC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A5C1F00A06;
	Thu, 10 Dec 2026 15:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916993;
	bh=1U3w376qcszo1/ckQW29W7bD9iO9d7PAHq2k4Jp3E0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uXKkrVGCMv/GXQffRKdDJJYxivVe+AZuw6V2AWTVl6OpS3lAcQIBiXbBHLaySFfj+
	 faMbiTDHldpx99p2wYXk7yZVCLIE/6SmRHdGCnjHzdbRMhb2htLIcA15606a387Y3+
	 mypeoD8cRl69avd8f5DRcha/kyk2cyTiPMZwLfFU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 073/443] tracing/filters: Fix false success return in process_system_preds()
Date: Thu, 10 Dec 2026 14:34:36 +0100
Message-ID: <20261210134021.892212982@linuxfoundation.org>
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
[ sashal: Adapted to the older list_head-based filter_list handling and kzalloc(), using tracepoint_synchronize_unregister() and an open-coded list free instead of delay_free_filter()/free_filter_list(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 4ff941f309210..7a587e8750b33 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1831,6 +1831,7 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	struct filter_list *tmp;
 	LIST_HEAD(filter_list);
 	bool fail = true;
+	int ret = -ENOMEM;
 	int err;
 
 	list_for_each_entry(file, &tr->events, list) {
@@ -1851,9 +1852,10 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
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
@@ -1867,8 +1869,6 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 		filter_item->filter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
-
-		fail = false;
 	}
 
 	if (fail)
@@ -1888,23 +1888,19 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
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



