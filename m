Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915001;
	b=lGq5wYUT2xFHzIIN/sT4l82sT0NguhpDF5Alx+frDDJL/4GbW2pwjqHYoZQNNAqNaocg
	 8kLARmq2PCMsso0vojCqgSVDYHCUVYO9njhaOHsNCseM7pR1jEZQq9JsQyml9v78Z/h0O
	 pOYXqZyYgGK+2LTfix75p8Um3gDTj/sDsaBkl3FhglbaBLpMC4TjdIeENxWxIRLnLW6vf
	 5PQOw7Vv/x5IUeNb4u9/XGpL7GGsGx7cvKh5TZLUxtFa9t1raLjoeA6YRNTvGgqLEUh3G
	 446clo1+/ejmQXbPaVmDN9YSq5obH++kBrAVJBtMcCBFjsvIOWPQ61GzRqVGAAGNgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CWt1nRy6ZZLPpesRH2DuoY2S04muWoiirH1NvAPShIw=;
	b=bAvRtHNz+Cd4nMN7Sdx3uX2Yy263uMx6TuqG6gnkqebDoNQ/daYR315qvmJMxoPrOVGC
	 wSeV3DEZhaIDbJHBJGDWD+xeXkkUQ6XsRf4CGg7Cjv4YeO/V15SH0qyySmaYQyaDQP6BP
	 KgQ+4m0PEDrOQWdC9VHDjVQJI7g1NjMKg5l+jWoDd7uhbr5BhOzjx3IEvzSIQekytR9vk
	 Fpik078ABDkzfqy9UlNPg7uh7QfnM6tGgyGhfF/SaVEBHg7EJH8I/96XTSDmEFWVFAcv2
	 xF4eGTKLEw/Zf0u3OciDFqSM3oDG/4vKuPnuVVAKlUfkY6H1BAZSDLblbyaHel/Ya+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T8xeW2cY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A6D606A31D;
	Thu, 10 Dec 2026 15:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T8xeW2cY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8A4D1F0092B;
	Thu, 10 Dec 2026 15:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915001;
	bh=CWt1nRy6ZZLPpesRH2DuoY2S04muWoiirH1NvAPShIw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T8xeW2cYQ697kLbjBGy5i4rt9Ulhd6L2ACTRz3I+D+Y7V/Vv923Qp6Z4dRy+bgm7d
	 Ut0Lg0tqm6hQrTBdux5DGUN1hQLXJIlwDZPtNxNoBn9ODgrFOkgdMwCxvZhf5IP6D5
	 ubSeZrK5SJcqLbEMx8VNqEv3NUFozcQL9ue154lA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fernand Sieber <sieberf@amazon.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 467/592] sched/core: Rank DL server picks as deadline in the core-wide pick
Date: Thu, 10 Dec 2026 14:38:58 +0100
Message-ID: <20261210134044.104099971@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Fernand Sieber <sieberf@amazon.com>

[ Upstream commit edf8ee40167473828c1ae20ab9c6442f2e66dded ]

Commit 4b26cfdd3956 ("sched/core: Fix priority checking for DL server
picks") made the core-wide selection rank a task picked through a DL
server as deadline, so that a fair task competing with RT tasks under
core scheduling still gets its server's bandwidth. It keys on
p->dl_server, which pick_task() used to set.

Since commit bd9bbc96e835 ("sched: Rework dl_server"), pick_task()
records the server in rq->dl_server and p->dl_server is only set once
the task is switched in. The core-wide selection still ranks each
sibling's pick with prio_less(), so a task the sibling's server has
just picked ranks as a plain fair or ext task and loses to an RT task
on another sibling. The server's CPU then runs a task with the RT
task's cookie or is forced idle, and the fair task gets none of the
server's bandwidth for as long as the RT task runs.

Rank each sibling's pick by the server it came through, rq_i->dl_server.
prio_less() keeps using p->dl_server for the core tree, whose tasks are
not being picked.

Fixes: bd9bbc96e835 ("sched: Rework dl_server")
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/20261112161548.78189-4-sieberf@amazon.com
[ sashal: Extended the existing prio_less() to take each candidate's deadline server as an argument. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/core.c | 45 +++++++++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 04d09274f0b15..237748b50f5ae 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -159,12 +159,13 @@ __read_mostly int scheduler_running;
 DEFINE_STATIC_KEY_FALSE(__sched_core_enabled);
 
 /* kernel prio, less is more */
-static inline int __task_prio(const struct task_struct *p)
+static inline int __task_prio(const struct task_struct *p,
+			      const struct sched_dl_entity *dl_server)
 {
 	if (p->sched_class == &stop_sched_class) /* trumps deadline */
 		return -2;
 
-	if (p->dl_server)
+	if (dl_server)
 		return -1; /* deadline */
 
 	if (rt_or_dl_prio(p->prio))
@@ -186,12 +187,19 @@ static inline int __task_prio(const struct task_struct *p)
  * ge(a,b) := !l(a,b)
  */
 
-/* real prio, less is less */
+/*
+ * real prio, less is less
+ *
+ * @a_dl_server and @b_dl_server are the DL servers @a and @b run on
+ * behalf of, if any.
+ */
 static inline bool prio_less(const struct task_struct *a,
-			     const struct task_struct *b, bool in_fi)
+			     const struct sched_dl_entity *a_dl_server,
+			     const struct task_struct *b,
+			     const struct sched_dl_entity *b_dl_server,
+			     bool in_fi)
 {
-
-	int pa = __task_prio(a), pb = __task_prio(b);
+	int pa = __task_prio(a, a_dl_server), pb = __task_prio(b, b_dl_server);
 
 	if (-pa < -pb)
 		return true;
@@ -202,18 +210,13 @@ static inline bool prio_less(const struct task_struct *a,
 	if (pa == -1) { /* dl_prio() doesn't work because of stop_class above */
 		const struct sched_dl_entity *a_dl, *b_dl;
 
-		a_dl = &a->dl;
 		/*
-		 * Since,'a' and 'b' can be CFS tasks served by DL server,
+		 * Since 'a' and 'b' can be tasks served by a DL server,
 		 * __task_prio() can return -1 (for DL) even for those. In that
 		 * case, get to the dl_server's DL entity.
 		 */
-		if (a->dl_server)
-			a_dl = a->dl_server;
-
-		b_dl = &b->dl;
-		if (b->dl_server)
-			b_dl = b->dl_server;
+		a_dl = a_dl_server ?: &a->dl;
+		b_dl = b_dl_server ?: &b->dl;
 
 		return !dl_time_before(a_dl->deadline, b_dl->deadline);
 	}
@@ -239,7 +242,8 @@ static inline bool __sched_core_less(const struct task_struct *a,
 		return false;
 
 	/* flip prio, so high prio is leftmost */
-	if (prio_less(b, a, !!task_rq(a)->core->core_forceidle_count))
+	if (prio_less(b, b->dl_server, a, a->dl_server,
+		      !!task_rq(a)->core->core_forceidle_count))
 		return true;
 
 	return false;
@@ -6078,6 +6082,7 @@ static struct task_struct *
 pick_next_task(struct rq *rq, struct rq_flags *rf)
 {
 	struct task_struct *next, *p, *max = NULL;
+	struct sched_dl_entity *max_dl_server = NULL;
 	bool fi_before = false;
 	bool core_clock_updated = (rq == rq->core);
 	unsigned long cookie;
@@ -6196,8 +6201,16 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 		rq_i->core_pick = p = pick_task(rq_i);
 		rq_i->core_dl_server = rq_i->dl_server;
 
-		if (!max || prio_less(max, p, fi_before))
+		/*
+		 * p->dl_server is only set once @p runs; rank a pick that
+		 * came through a DL server by that server.
+		 */
+		if (!max || prio_less(max, max_dl_server,
+				      p, rq_i->dl_server,
+				      fi_before)) {
 			max = p;
+			max_dl_server = rq_i->dl_server;
+		}
 	}
 
 	cookie = rq->core->core_cookie = max->core_cookie;
-- 
2.53.0



