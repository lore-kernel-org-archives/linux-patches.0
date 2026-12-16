Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436663;
	b=5ZlqokV0maEzaAXwYQuXWGIYmOTqUbWXkz9YlPcPUcj71efzoDZYqWLP8W4Rg5K/exAl
	 afTBNYrgyIxF0o6OWv5e38K+aOc2ArW9NXihUCmN254wwocRrqmykbMc6d9h/kZwub6cQ
	 7sAZy8FmwKYAU/8aSgnieSnd1SMBNIp3ZuhMKKfeLLWwsuem1I9q4sPP/6Fxi80TVajEb
	 zCeRmx3OEKRzRRW3hvtak2SDBT+T7/y0DaJ6c7czQKa8BT1D9yF9Zu0iD88xx4BlbRcU8
	 br+nRcBE2hGbSlTAvi3lEHz59gOV+8k0hGKIHoKeULKaAO7hRcG7l0DwfpItJ1LNdcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oBR3mxFTrzZVpc5hVGYY8bTDZmkVSA2tx0LMHnCfHLA=;
	b=w6N2+k9gCuOdHA8eyZrCLnZaBGmQorEsbc0o9Ij7Mt5KKIITbmbtZGrnVO3F2n4DqnFY
	 q0zXIUqVdnVHRW1vOFvGwlgekaJ+KYSvJkp1UC5lUVur3M+kGn4l6X5aci9e5y9R/Mznd
	 0kp1VHlNtGlXPSseWNLwV5uK0HnhLbn5oM0S/twLneIv0a81kBOHK6nkIVbhk8SJS+TiA
	 005e0KHCav1noOeHg/hu0ILpPqj7hp/M83GN4BUcx1s3HojXcjC3s+6kOP+Y2LX0ok+z3
	 n65PmoVsmF3Jwu7mi1G48cS+BFcV6sOTpk6mNZmnYxkDWNh1awcDBIx8EN+SyJdOqRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IhL9fsIg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D555606A321;
	Wed, 16 Dec 2026 15:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IhL9fsIg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A3A1F00936;
	Wed, 16 Dec 2026 15:57:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436663;
	bh=oBR3mxFTrzZVpc5hVGYY8bTDZmkVSA2tx0LMHnCfHLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IhL9fsIgoLHmOeAcX+BdCq/sxF/Kqti82MsJtrdKKqwO5iNa5TuACvMO9w1cf1xRt
	 8kHTP1+xERJUNL5EVO0yiYqE6omLp4uogiE9uMkiuAu2KdxmWC78FTD9wWElg8I517
	 wIuF8+34Rgg7g0vyHKVjaGu+MP/lGm5KYufCxK6Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antoine Tenart <atenart@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 015/986] tracing: Free all event filters after RCU synchronization
Date: Wed, 16 Dec 2026 15:37:54 +0100
Message-ID: <20261216145329.762682638@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

[ Upstream commit 83df541b1f18c8cfde571fe1a9e23ecb61c93613 ]

The global functions free_event_filter() and ftrace_profile_free_filter()
do not wait the full tracepoint synchronization needed before freeing a
filter. That is, if a tracepoint was activated and disabled, there could
still be an in-flight reading of the tracepoint that accesses the filter.
If the filter is freed before that RCU synchronization, it could cause a
use-after-free bug.

Most of the filter freeing code uses a delay_free_filter() call or uses a
try_delay_free_filter() to wait for the synchronization period to finish
before freeing the filters.

The try_delay_free_filter() allocates a temporary list object to use to
hold the filters to attach to the RCU and work queue callbacks. If the
allocation fails, it simply calls the trace RCU synchronization needed in
the function (causing the caller to wait).

Since filters are only created when used there's no reason to create a
separate descriptor to hold the RCU and work queue fields. Just add them
to the struct event_filter structure and then use the filter itself to
add it to the RCU lists for freeing. This means that the
try_delay_free_filter() call will always succeed.

Instead of having a separate item and list head descriptor for the freeing
of the filters, the event_filter itself is used. For freeing a list of
filters, use the first one as the list_head and attach the rest to that
filter and send that first one to the RCU function callbacks.

The try_delay_free_filter() is replaced with a free_filter_init() that
will initialize the filter->list to be an empty list and send it through
the delay logic.

Now update the free_event_filter() and the ftrace_profile_free_filter()
functions to use the new free_filter_init() so that their filters wait the
necessary duration before being freed. This also removes a lot of code and
makes it simpler.

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261201155010.3f9d268d@gandalf.local.home
Fixes: a9d0aab5eb33 ("tracing: Fix regression of filter waiting a long time on RCU synchronization")
Reported-by: Antoine Tenart <atenart@kernel.org>
Tested-by: Antoine Tenart <atenart@kernel.org>
Link: https://lore.kernel.org/linux-trace-kernel/20261126132830.14992-1-atenart@kernel.org/
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Kept the RCU callback on system_wq and replaced kzalloc_obj(*filter_list) with kzalloc(sizeof(*filter_list), GFP_KERNEL). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.h               |   5 +
 kernel/trace/trace_events_filter.c | 153 +++++++++--------------------
 2 files changed, 54 insertions(+), 104 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 15e159a892809..7682b7a0ce4ea 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1489,6 +1489,11 @@ struct prog_entry;
 struct event_filter {
 	struct prog_entry __rcu	*prog;
 	char			*filter_string;
+	struct list_head	list;
+	union {
+		struct rcu_head		rcu;
+		struct rcu_work		rwork;
+	};
 };
 
 struct event_subsystem {
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index c9889fa93f85d..f11cdc3b1828c 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1354,11 +1354,6 @@ static void __free_filter(struct event_filter *filter)
 	kfree(filter);
 }
 
-void free_event_filter(struct event_filter *filter)
-{
-	__free_filter(filter);
-}
-
 static inline void __remove_filter(struct trace_event_file *file)
 {
 	filter_disable(file);
@@ -1377,45 +1372,31 @@ static void filter_free_subsystem_preds(struct trace_subsystem_dir *dir,
 	}
 }
 
-struct filter_list {
-	struct list_head	list;
-	struct event_filter	*filter;
-};
-
-struct filter_head {
-	struct list_head	list;
-	union {
-		struct rcu_head		rcu;
-		struct rcu_work		rwork;
-	};
-};
-
-static void free_filter_list(struct filter_head *filter_list)
+static void free_filter_list(struct event_filter *filter_list)
 {
-	struct filter_list *filter_item, *tmp;
+	struct event_filter *filter_item, *tmp;
 
 	list_for_each_entry_safe(filter_item, tmp, &filter_list->list, list) {
-		__free_filter(filter_item->filter);
 		list_del(&filter_item->list);
-		kfree(filter_item);
+		__free_filter(filter_item);
 	}
-	kfree(filter_list);
+	__free_filter(filter_list);
 }
 
 static void free_filter_list_work(struct work_struct *work)
 {
-	struct filter_head *filter_list;
+	struct event_filter *filter_list;
 
-	filter_list = container_of(to_rcu_work(work), struct filter_head, rwork);
+	filter_list = container_of(to_rcu_work(work), struct event_filter, rwork);
 	free_filter_list(filter_list);
 }
 
 static void free_filter_list_tasks(struct rcu_head *rhp)
 {
-	struct filter_head *filter_list = container_of(rhp, struct filter_head, rcu);
+	struct event_filter *filter = container_of(rhp, struct event_filter, rcu);
 
-	INIT_RCU_WORK(&filter_list->rwork, free_filter_list_work);
-	queue_rcu_work(system_wq, &filter_list->rwork);
+	INIT_RCU_WORK(&filter->rwork, free_filter_list_work);
+	queue_rcu_work(system_wq, &filter->rwork);
 }
 
 /*
@@ -1424,43 +1405,25 @@ static void free_filter_list_tasks(struct rcu_head *rhp)
  * Instead of waiting for it, simply call these via the call_rcu*()
  * variants.
  */
-static void delay_free_filter(struct filter_head *head)
+static void delay_free_filter(struct event_filter *filter)
 {
-	call_rcu_tasks_trace(&head->rcu, free_filter_list_tasks);
+	if (!filter)
+		return;
+	call_rcu_tasks_trace(&filter->rcu, free_filter_list_tasks);
 }
 
-static void try_delay_free_filter(struct event_filter *filter)
+static void free_filter_init(struct event_filter *filter)
 {
-	struct filter_head *head;
-	struct filter_list *item;
-
-	head = kmalloc(sizeof(*head), GFP_KERNEL);
-	if (!head)
-		goto free_now;
-
-	INIT_LIST_HEAD(&head->list);
-
-	item = kmalloc(sizeof(*item), GFP_KERNEL);
-	if (!item) {
-		kfree(head);
-		goto free_now;
-	}
-
-	item->filter = filter;
-	list_add_tail(&item->list, &head->list);
-	delay_free_filter(head);
-	return;
+	if (!filter)
+		return;
 
- free_now:
-	/* Make sure the filter is not being used */
-	tracepoint_synchronize_unregister();
-	__free_filter(filter);
+	INIT_LIST_HEAD(&filter->list);
+	delay_free_filter(filter);
 }
 
-static inline void __free_subsystem_filter(struct trace_event_file *file)
+void free_event_filter(struct event_filter *filter)
 {
-	__free_filter(event_filter(file));
-	file->filter = NULL;
+	free_filter_init(filter);
 }
 
 static inline void event_set_filter(struct trace_event_file *file,
@@ -1479,47 +1442,33 @@ static void filter_free_subsystem_filters(struct trace_subsystem_dir *dir,
 					  struct event_filter *filter)
 {
 	struct trace_event_file *file;
-	struct filter_head *head;
-	struct filter_list *item;
-
-	head = kmalloc(sizeof(*head), GFP_KERNEL);
-	if (!head)
-		goto free_now;
+	struct event_filter *filter_list = NULL;
+	struct event_filter *efilter;
 
-	INIT_LIST_HEAD(&head->list);
+	if (filter) {
+		filter_list = filter;
+		INIT_LIST_HEAD(&filter->list);
+	}
 
 	list_for_each_entry(file, &tr->events, list) {
 		if (file->system != dir)
 			continue;
-		item = kmalloc(sizeof(*item), GFP_KERNEL);
-		if (!item)
-			goto free_now;
-		item->filter = event_filter(file);
-		list_add_tail(&item->list, &head->list);
-		event_clear_filter(file);
-	}
-
-	item = kmalloc(sizeof(*item), GFP_KERNEL);
-	if (!item)
-		goto free_now;
-
-	item->filter = filter;
-	list_add_tail(&item->list, &head->list);
 
-	delay_free_filter(head);
-	return;
- free_now:
-	tracepoint_synchronize_unregister();
+		efilter = event_filter(file);
+		if (!efilter)
+			continue;
 
-	if (head)
-		free_filter_list(head);
+		if (!filter_list) {
+			filter_list = efilter;
+			INIT_LIST_HEAD(&efilter->list);
+		} else {
+			list_add_tail(&efilter->list, &filter_list->list);
+		}
 
-	list_for_each_entry(file, &tr->events, list) {
-		if (file->system != dir || !file->filter)
-			continue;
-		__free_subsystem_filter(file);
+		event_clear_filter(file);
 	}
-	__free_filter(filter);
+
+	delay_free_filter(filter_list);
 }
 
 int filter_assign_type(const char *type)
@@ -2306,14 +2255,14 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 				char *filter_string)
 {
 	struct trace_event_file *file;
-	struct filter_list *filter_item;
 	struct event_filter *filter = NULL;
-	struct filter_head *filter_list;
+	struct event_filter *filter_list;
+	struct event_filter *efilter;
 	bool fail = true;
 	int ret = -ENOMEM;
 	int err;
 
-	filter_list = kmalloc(sizeof(*filter_list), GFP_KERNEL);
+	filter_list = kzalloc(sizeof(*filter_list), GFP_KERNEL);
 	if (!filter_list)
 		return -ENOMEM;
 
@@ -2342,18 +2291,16 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 			fail = false;
 		}
 
-		filter_item = kzalloc(sizeof(*filter_item), GFP_KERNEL);
-		if (!filter_item)
-			goto fail_mem;
-
-		list_add_tail(&filter_item->list, &filter_list->list);
 		/*
 		 * Regardless of if this returned an error, we still
 		 * replace the filter for the call.
 		 */
-		filter_item->filter = event_filter(file);
+		efilter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
+
+		if (efilter)
+			list_add_tail(&efilter->list, &filter_list->list);
 	}
 
 	if (fail)
@@ -2520,7 +2467,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
 
 		event_clear_filter(file);
 
-		try_delay_free_filter(filter);
+		free_filter_init(filter);
 
 		return 0;
 	}
@@ -2543,9 +2490,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
 			filter_disable(file);
 
 		event_set_filter(file, filter);
-
-		if (tmp)
-			try_delay_free_filter(tmp);
+		free_filter_init(tmp);
 	}
 
 	return err;
@@ -2595,7 +2540,7 @@ void ftrace_profile_free_filter(struct perf_event *event)
 	struct event_filter *filter = event->filter;
 
 	event->filter = NULL;
-	__free_filter(filter);
+	free_filter_init(filter);
 }
 
 struct function_filter_data {
@@ -2942,7 +2887,7 @@ static __init int ftrace_test_event_filter(void)
 
 		mutex_unlock(&event_mutex);
 
-		__free_filter(filter);
+		free_filter_init(filter);
 
 		if (test_pred_visited) {
 			printk(KERN_INFO
-- 
2.53.0



