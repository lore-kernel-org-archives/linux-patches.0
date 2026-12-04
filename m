Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379068;
	b=iVf11xtYaa5pMSKG8IbRHGzdQrzhPlPEnSKgNyRdQX1xomRlyYp3DfzZ8GAiJTx2vaUs
	 69qnqtlkZvq8akWfua1w7+omliafvsDzMEDH7i55JUg21pjL7dy3YtcWmccDZyVv7WGeL
	 xaXWGrqgAhh5e7zn2ouwhdWarcLLTg4VaklfbZtA3Iq7gXnE1Ty7uMHbkHoT97sROrtqN
	 tlZ3eixQ1F9EpKHlwZDWfLFyVXl0e47JVSLebU7YeYFv2D+me3HV91qseIJdtgcRtdimn
	 C9wWAZqNEsQPHnwgps8PsokxMu+iKMLRXvSa82n4UDJiHB/FrVRB5u5f5XLyWY9Vwgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ockm3fHhytpIYc4R5Vq5/TlOf6De5TDn4zD/E/JX3kQ=;
	b=ubhKa4J7kmxd5kDbCY/notu3MzM3kWEMxO23tvhMb6vPI3QC1mJ98VwRxuik9X/b2Lnp
	 LkwUwc0RT5Lf07zV3Rny1IX9eD31b/6q07llL0htIu1ECXcVfQVlcufRZy9mh0+VjZQkZ
	 v3+KrOFwZG2EfFk1dCITwwdew0MhifOTLrzm8J5FrLSKoUynYchjioq3RWQCTpC2MlpnY
	 9dT2dDv551/if8Ud8WjinVJT3pXVUnpyb8egZ3/clLSS1nmg0AVRWnFHgNpXmcv3womsD
	 vhDh7DTIDWlKyEPhEXciVXQlW20Qj+1pxcz1OKN+yNDdaDQ8bZ42kS1n+pKR6VYKosw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NntFTTgJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526CD606A322;
	Fri,  4 Dec 2026 10:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NntFTTgJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7189D1F00936;
	Fri,  4 Dec 2026 10:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379067;
	bh=Ockm3fHhytpIYc4R5Vq5/TlOf6De5TDn4zD/E/JX3kQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NntFTTgJMzfZWfqzSdvQo+V4Qj80E5EzIpWue7g+LOc1wGjSy92KtxPtMVRdBu9QA
	 AjNHmR56nVq1nVCrGoaw0T//NBInAwxXYf7Sd04yT4bkbZFbFsiAc5L9PyfkFHGEpL
	 hdnvEv73eXoxg+iarD278DFBtbT96uk7eh/74HjQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Kayra Cizmeci <kayracizmeci@gmail.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Josh Don <joshdon@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 001/742] sched/fair: Use guard in sched_group_set_idle()
Date: Fri,  4 Dec 2026 18:57:45 +0900
Message-ID: <20261204100635.078560140@linuxfoundation.org>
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

From: Peter Zijlstra <peterz@infradead.org>

[ Upstream commit 9a92f776dfa6a88fc16fe0512c725734190bf9d0 ]

Cleanup the code by using guards; prepares for further changes in this function.

Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
Reviewed-by: Josh Don <joshdon@google.com>
Link: https://patch.msgid.link/20261105170157.453569788@infradead.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/fair.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index d1ea0e53f1657..bb32341728d0f 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -15819,12 +15819,9 @@ int sched_group_set_idle(struct task_group *tg, long idle)
 	if (idle < 0 || idle > 1)
 		return -EINVAL;
 
-	mutex_lock(&shares_mutex);
-
-	if (tg->idle == idle) {
-		mutex_unlock(&shares_mutex);
+	guard(mutex)(&shares_mutex);
+	if (tg->idle == idle)
 		return 0;
-	}
 
 	tg->idle = idle;
 
@@ -15834,13 +15831,12 @@ int sched_group_set_idle(struct task_group *tg, long idle)
 		struct cfs_rq *grp_cfs_rq = tg_cfs_rq(tg, i);
 		bool was_idle = cfs_rq_is_idle(grp_cfs_rq);
 		long idle_task_delta;
-		struct rq_flags rf;
 
-		rq_lock_irqsave(rq, &rf);
+		guard(rq_lock_irqsave)(rq);
 
 		grp_cfs_rq->idle = idle;
 		if (WARN_ON_ONCE(was_idle == cfs_rq_is_idle(grp_cfs_rq)))
-			goto next_cpu;
+			continue;
 
 		idle_task_delta = grp_cfs_rq->h_nr_queued -
 				  grp_cfs_rq->h_nr_idle;
@@ -15859,9 +15855,6 @@ int sched_group_set_idle(struct task_group *tg, long idle)
 			if (cfs_rq_is_idle(cfs_rq))
 				break;
 		}
-
-next_cpu:
-		rq_unlock_irqrestore(rq, &rf);
 	}
 
 	/* Idle groups have minimum weight. */
@@ -15870,7 +15863,6 @@ int sched_group_set_idle(struct task_group *tg, long idle)
 	else
 		__sched_group_set_shares(tg, NICE_0_LOAD);
 
-	mutex_unlock(&shares_mutex);
 	return 0;
 }
 
-- 
2.53.0



