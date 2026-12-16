Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434735;
	b=PQshi5yN/I5b459MUow0cmmGQt/CDBWrr4s0BYBCdC403iP3ttqWyll1o8hserlpTpbP
	 WownBlIVIDJElkIgD4RTF0tbNvW8IUkF0d+fTHswFx59MpYdPszPHbTIoYNOrNB+UF2Nw
	 JBpwP+3WWq70cem7r/CiUp04n1olnK3g2GzpyxJfU3JOYQKckfZ4ulWUj5/E02ois/UJH
	 jMLRBG4A5507yBqhTYopCQPlV4amgxYjYXIJgqX10bvaSETe7rACEkz58Ou6Zwi51dmFv
	 E8GG5jhWl7I9c/rot5YhqzNFW7lx1YXAhYGSKbKrSUY+oEpRORV43RomQTTgNdNlAtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3g0tLEc8saEkEkF6E85I8EhOFzYw15om8eg4YUXtUwU=;
	b=H1aWL6tFs0s2hUpeoiUlnaHWlr/bLglQYcKMdaATHFyzvcT12q5kSYnm9x0ghbok+PLz
	 q9ygf4tr64gwhoytn/s+DESyVdkvMskW1eACqRMTN7PcVIIVoH20BD53iL7aiFCcClG3h
	 nSPM+FlNXuc8TiAZnFypXH1PMgO8h5L2HJM5RDHLVDht9tsBADnBPHL8YNwpgglYJYUPK
	 njtVo0Kegot42yxmzgv58+rov52cbBwg/pNCx5XSKTKcaP1h3Zz5SqgD6XJL4Hwn2oMmG
	 D76oMxZjhr0+6N4QCJqHeZ1Zp1zVt+llEvSHpYSvqnNq9+6pj7qEav/xnJa93kO9Sqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pe0vTIGh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8099606A31D;
	Wed, 16 Dec 2026 15:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pe0vTIGh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E521F01562;
	Wed, 16 Dec 2026 15:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434735;
	bh=3g0tLEc8saEkEkF6E85I8EhOFzYw15om8eg4YUXtUwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pe0vTIGhsOCUMY6ruY2fZRc139fM8CoL9FcPQBOLJiJSe2TasmWFIAjklJ4IKjTgO
	 Tj4uoNRj/jRopccKrZrI7kSB4OXJlJk+qq3g0xi3ZTkC9sAxotRKr/h0BgLsMHOrjM
	 jM8hqUbLF1WMEK4TcBmYlq3A0mk/5C49wdWwcrfM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fernand Sieber <sieberf@amazon.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 7.3 0448/1124] sched/deadline: Dont charge core-sched forced idle to the DL servers
Date: Wed, 16 Dec 2026 15:43:09 +0100
Message-ID: <20261216145353.665617322@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Fernand Sieber <sieberf@amazon.com>

commit f4626e1c3c14306453e89bfc7799bd295f38b402 upstream.

A deferred DL server is charged the idle time of its rq, on the premise
that the time was available to the server's class and went unused. Core
scheduling breaks that premise: a CPU is forced idle when a SMT sibling
runs a task with an incompatible cookie, so that time was available to
no class at all.

update_curr_dl_se() then runs the server's runtime out while it is
throttled and calls replenish_dl_new_period(), pushing the activation a
full period out. dl_defer_idle does not help, as idle_rq() is false on a
forced-idle CPU: nr_running is not 0. Every period of forced idle pushes
the activation again, the zero-laxity timer never fires, and the class
the server reserves for gets nothing.

Reproduction on 2 cores x 2 threads with the default fair server
(50 ms / 1 s): a SCHED_FIFO spinner with a core-sched cookie on CPU0 and
an uncookied CFS spinner on CPU1 force-idle CPU1, and the CFS task gets
under 0.1% of a CPU instead of the reserved 5%. The ext server starves
sched_ext tasks the same way, and there a plain CFS spinner on the
sibling is enough.

Don't charge forced idle. A server still only loses runtime to real
execution or real idle, and one whose class has nothing to run still
stops through dl_defer_idle once the rq is idle for real; with core
scheduling off nothing changes. Getting the reserved bandwidth back also
needs the server's pick to win the core-wide selection, which the
preceding sched/core patches fix.

Fixes: a110a81c52a9 ("sched/deadline: Deferrable dl server")
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261112161548.78189-5-sieberf@amazon.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/idle.c  |    7 +++++++
 kernel/sched/sched.h |   15 +++++++++++++++
 2 files changed, 22 insertions(+)

--- a/kernel/sched/idle.c
+++ b/kernel/sched/idle.c
@@ -573,6 +573,13 @@ static void update_curr_idle(struct rq *
 
 	se->exec_start = now;
 
+	/*
+	 * Forced idle was not time available to any class on this rq, so
+	 * don't let the deferred servers consume their runtime on it.
+	 */
+	if (forced_idle_rq(rq))
+		return;
+
 	dl_server_update_idle(&rq->fair_server, delta_exec);
 #ifdef CONFIG_SCHED_CLASS_EXT
 	dl_server_update_idle(&rq->ext_server, delta_exec);
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -1503,6 +1503,16 @@ static inline bool sched_core_disabled(v
 }
 
 /*
+ * True while core scheduling keeps @rq idle because a SMT sibling runs a task
+ * with an incompatible cookie, even though @rq has runnable tasks of its own.
+ */
+static inline bool forced_idle_rq(struct rq *rq)
+{
+	return sched_core_enabled(rq) && rq->core->core_forceidle_count &&
+	       rq->nr_running;
+}
+
+/*
  * Be careful with this function; not for general use. The return value isn't
  * stable unless you actually hold a relevant rq->__lock.
  */
@@ -1636,6 +1646,11 @@ static inline bool sched_core_disabled(v
 	return true;
 }
 
+static inline bool forced_idle_rq(struct rq *rq)
+{
+	return false;
+}
+
 static inline raw_spinlock_t *rq_lockp(struct rq *rq)
 {
 	return &rq->__lock;


