Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442363;
	b=T042394r6TbTZQ+zYoboSiV6BXFfWy0zU7ekWZoP0cIXI1Uf1xtwRhmoBQmmdiTmrgfD
	 3j+F54dFUCCorELkNrMFTCb3BXpyuUwFaUMc9VoX6VQFQYB5W81llT9YPrDzpjDhcvnun
	 pWvSmpechxsKJVFpLbOoXrgecakF7dYUDhPHmNqI0waKy63Gq7LjZSuSEt+S3s7gcDVWq
	 nZ6X6lbdS912bJp/cFbONdITeD1fyi8rjrBCxdsblTRleEphzRD74oNnCaeNHT/+jypbp
	 3eyv3cU5VooPUhTyUnw2sqbPGqvRNOdlyToXJePjxoELI/4fGcZ5RxI+3RCW6Wt+jlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l4qsaxbqX1hhvtfDP2P+0x1mr2WcyGGuacf6byu5T4c=;
	b=f5OLVEEKR4ywtiXHg1x9mjgcLGoq7bqZAfXnn6NWo+mtNr9xq44L5e4eXaAfzYyCTpER
	 X7bzSzjhoEDRXjlpZY1LtrHbBh59Oz0dsjUvfctfrdr+YgsJ+0SsOoI7DZPFlWblHK2bY
	 U8eLMwxcXRwDGcb0JA4E3QqCiWAYBZ9HdJFK6qgYCLhTAmvj2qABpC6adNhiDFsfqNvls
	 00d5ZI01Qqg2KkthlnCgqgfL4ajt7KnwHxmjAYzBgFsB55icIqZzzKZxuAPaO7w1PgrXb
	 OP2ke77mbluI+4/3ryl641lsBP5dgh4lXRvABA5s6POsCqzjexjcwgZWjFPEnpY/8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BZluVLuh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F79606A31D;
	Wed, 16 Dec 2026 17:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BZluVLuh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670531F00936;
	Wed, 16 Dec 2026 17:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442362;
	bh=l4qsaxbqX1hhvtfDP2P+0x1mr2WcyGGuacf6byu5T4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BZluVLuhk3v7Vp+G7kN9IDaCxPQrNEY+Ty4dQs9WmKCln/yUvnjTiCequbNFJZhWj
	 veu/WITlgFZcaV90Qp1Ij+jfL8aRRzUi1D7G6b8bXYKdOSwFMRKQxR/NvmiMxc6+KR
	 8WXCh3C2IGekGSrdUM1Fz7E7WhXJtNgIUtN8MrIA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Usama Arif <usama.arif@linux.dev>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.12 720/747] perf/core: Fix perf_sample_data reuse across software events
Date: Wed, 16 Dec 2026 15:53:10 +0100
Message-ID: <20261216145324.619058098@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Usama Arif <usama.arif@linux.dev>

commit b57e800b6e70a0957642ab2bf1db3e176ac229b5 upstream.

do_perf_sw_event() passes one on-stack struct perf_sample_data to every
matching event. perf_prepare_sample() fills in the fields an event
samples, marks them in data->sample_flags and skips fields that are
already marked, and those marks survive from one event to the next.

So a sampling event later in the list emits the sample ID, timestamp,
pid/tid and callchain prepared for an earlier one. Its record size is
computed from the earlier event's dynamic fields as well and can come
out smaller than what is written, in which case the kernel writes past
its ring-buffer reservation over the records that follow.

Two "perf record -e page-faults,context-switches -c 1 -a" sessions
running at the same time hit this: the one started first gets the
other's sample IDs and fails with "Bad address".

Commit:

   1d1bfe30dad5 ("perf/core: Fix perf_sample_data not properly initialized for different swevents in perf_tp_event()")

fixed the same problem for tracepoints. Do the same here: initialize
the struct for each matching event. While at it, drop the unused 'data'
argument of perf_swevent_match().

Fixes: bb447c27a467 ("perf/core: Set data->sample_flags in perf_prepare_sample()")
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261119211235.99805-2-usama.arif@linux.dev
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |   17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10178,7 +10178,6 @@ static int perf_exclude_event(struct per
 static int perf_swevent_match(struct perf_event *event,
 				enum perf_type_id type,
 				u32 event_id,
-				struct perf_sample_data *data,
 				struct pt_regs *regs)
 {
 	if (!perf_pmu_enabled(event->pmu))
@@ -10246,11 +10245,10 @@ find_swevent_head(struct swevent_htable
 }
 
 static void do_perf_sw_event(enum perf_type_id type, u32 event_id,
-				    u64 nr,
-				    struct perf_sample_data *data,
-				    struct pt_regs *regs)
+				    u64 nr, struct pt_regs *regs, u64 addr)
 {
 	struct swevent_htable *swhash = this_cpu_ptr(&swevent_htable);
+	struct perf_sample_data data;
 	struct perf_event *event;
 	struct hlist_head *head;
 
@@ -10260,8 +10258,10 @@ static void do_perf_sw_event(enum perf_t
 		goto end;
 
 	hlist_for_each_entry_rcu(event, head, hlist_entry) {
-		if (perf_swevent_match(event, type, event_id, data, regs))
-			perf_swevent_event(event, nr, data, regs);
+		if (perf_swevent_match(event, type, event_id, regs)) {
+			perf_sample_data_init(&data, addr, 0);
+			perf_swevent_event(event, nr, &data, regs);
+		}
 	}
 end:
 	rcu_read_unlock();
@@ -10282,13 +10282,10 @@ void perf_swevent_put_recursion_context(
 
 void ___perf_sw_event(u32 event_id, u64 nr, struct pt_regs *regs, u64 addr)
 {
-	struct perf_sample_data data;
-
 	if (WARN_ON_ONCE(!regs))
 		return;
 
-	perf_sample_data_init(&data, addr, 0);
-	do_perf_sw_event(PERF_TYPE_SOFTWARE, event_id, nr, &data, regs);
+	do_perf_sw_event(PERF_TYPE_SOFTWARE, event_id, nr, regs, addr);
 }
 
 void __perf_sw_event(u32 event_id, u64 nr, struct pt_regs *regs, u64 addr)


