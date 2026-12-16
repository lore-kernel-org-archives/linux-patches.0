Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438689;
	b=xzbx2kzRxgwn/ps07WS5l75EJnMYIvbNaKhp75o/0kj9sodZQpkzklZWdkv9YStzFLm4
	 HpoCwG2Tx6XI+epw3is4k+9oscO2gquUV5Ojqd98zftpAXL3TqgxgjgATir27vs2YXXeC
	 jmAYkRjggblnts8mugPQszjtVgsCCXknDDXPLu2QEsT4I1F3nv81o2v+RRGPj01nXObt2
	 ufX2A5wmk9Ctf27WJ2A9luUs7Bx/eh8KqSFk6cB+Z8J24IiLKA9W2JbUECHl48rEABXit
	 LLCvy7UsNVO6XT9SICGdGPx3Mke3v/FuQf7270/7enTX/5lIj8Sv8KG76bT54OzGXUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQuFcExT+GdZyp3D+UCfgL5V50DNGeOM32RZBrOPczo=;
	b=m4ez0rqqtjiNVovdkny0+4xkWLz8wNJXijf7rl4fhYSF09Y8WxSh7pp/29L2CaXMfiBd
	 zmDLIqCc3KUEw5anGBdrZaFW3OhpJYEJpmYzac+OQGe6/tEgkHW2Krt3LaGm0Jpuu7l96
	 QRNjRWxyaASD3vClxcN7DRVZqKD57FLX9/CLcZ591LpUEVmgkFTZZW8NqzlTX9MCNMEZf
	 pRYwQVbHa7gi6RUjTALIogvQKVkk7RBwOWTVHrO7zVDGc9J32kF147xirx/PXmI4+Nwhx
	 jpffgxQNBjQvxj9LIIu2vMtHkkmkdx2+9PFMcyLHpeCwbOAcKc9J6ST9KYgSHosoc1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JQPtODMo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71041606A326;
	Wed, 16 Dec 2026 16:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JQPtODMo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B928C1F00936;
	Wed, 16 Dec 2026 16:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438689;
	bh=DQuFcExT+GdZyp3D+UCfgL5V50DNGeOM32RZBrOPczo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JQPtODMouDI25Pm31DiiF6Ia8kCcUIQ4PU7LMuXaIHf3AKRSj0bB4pz9W/Ar0sZaj
	 b2BHfMvsSZypbjdnvM3woe2iDWx5eBjCyuAHpnkYLJ82wN2qS4PdzV2mbJLLPmAVpb
	 +6KXKS6T335uOpQI7RsJphHuM+ux8fRkSLFViUHE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fernand Sieber <sieberf@amazon.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.18 394/986] sched/deadline: Dont charge core-sched forced idle to the DL servers
Date: Wed, 16 Dec 2026 15:44:13 +0100
Message-ID: <20261216145338.628101999@linuxfoundation.org>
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
@@ -551,6 +551,13 @@ static void update_curr_idle(struct rq *
 
 	se->exec_start = now;
 
+	/*
+	 * Forced idle was not time available to any class on this rq, so
+	 * don't let the deferred servers consume their runtime on it.
+	 */
+	if (forced_idle_rq(rq))
+		return;
+
 	dl_server_update_idle(&rq->fair_server, delta_exec);
 }
 
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -1412,6 +1412,16 @@ static inline bool sched_core_disabled(v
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
@@ -1533,6 +1543,11 @@ static inline bool sched_core_disabled(v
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


