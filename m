Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916010;
	b=KdKkwCsiUsN3AIoi5WacLVHI2B+2SOTQe98QBtO2t8aT8WfzbOS8UsGuIStUWQI4aoSY
	 CuF1i80LiV8ToWP5Mzq22JzM8Ji5nOejQnSpgXcdJf0vum8UNvuRzgL+8BEezYEuZ0CYq
	 5aGNGP7j9WYJ7iOfoFmRfGe84bk3k6XYlIwj5DRV099+WpylBNlHaGTR5NqU0S9R3Tun7
	 myKu8FwxCbxGESN5UnaCMG5NQxynITbXwDltSN+7gPosiTA5F6wUdwQTTHkztZVxh4CPl
	 r9rHYDz4QlXGLlwEuXDzqmATxcNfFSgaboEbx0UreBGtRIzVrbXpCPg+YhnqOI//ooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9BujQjyzFb7C8KN02F8x3v5K6sCmj3gYqWnBG+s+uBM=;
	b=t2LdwjIQ1N+bPKWRtiLyUeEFaI5z+URX84AvGqO1QqNyaG8QRFBfzX5uwzJgNObhv0O4
	 Z1svX1wcYpjApA3zdOqIDrg6k8fXefU1M88gsDVlktqtKD3hWW1sGkFMlutiz8xRs5W62
	 FTW4SHaqNcA9MMxeAhhHPz9s4Gf53DkaI6+LreYDGWfX9XvR4gmQz3k9G5UHBttI2oxpi
	 4HsNAHhQm2MXkZ2G4YR5FV4sa4yrIx434l10XJoqiu2omuTNNAj6ryC3rI8WsNBDnKDVp
	 Y+kcK73h6L+bhzNTCGjep/qANkzu/4zkS61iRWNK/mIzAbWvfovuqRPqIQUIAVTa67g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L+4baEud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63092606A325;
	Thu, 10 Dec 2026 15:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L+4baEud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B5C1F00936;
	Thu, 10 Dec 2026 15:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916010;
	bh=9BujQjyzFb7C8KN02F8x3v5K6sCmj3gYqWnBG+s+uBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L+4baEuddzTHmuXDCBHoa3q+/bWapC/jMe3ZAf1Mmqnrg84Dx38pvC3s8r2Ve46Mz
	 ZFmGEAE67VAvrWC1F5koESqnaj4/Rgcvx1jD7QFFMnrrBDXZy7f8KWV2cPxEATtIGm
	 Uiz7PX7IVQNJvVz2fWf1T2NxK82JVALr+tpWeNQQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 192/502] net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
Date: Thu, 10 Dec 2026 14:35:40 +0100
Message-ID: <20261210134028.297513159@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 911e929f07d35d4ec1727256c6b8b5ddeaf74a86 ]

fq_pie_reset() frees all queued packets but does not update
q->memory_usage, which is only decremented in fq_pie_qdisc_dequeue().

After each reset of a non-empty qdisc (dev_deactivate(), parent purge),
the memory_usage reported in tc statistics is too high, and once it
exceeds memory_limit the overmemory counter is incremented for every
enqueued packet.

Clear q->memory_usage like fq_codel_reset() does.

Also clear flow->backlog, as fq_pie_timer() keeps feeding it to
pie_calculate_probability() for flows that no longer hold packets.

Found by code inspection (AI review) while looking at an unrelated
syzbot KCSAN report in fq_pie_reset(), not reproduced.

Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
Cc: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Link: https://patch.msgid.link/20261123184602.386372-1-edumazet@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sched/sch_fq_pie.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/sched/sch_fq_pie.c b/net/sched/sch_fq_pie.c
index 1bf86b65dacfd..56824cc0088e5 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -545,10 +545,12 @@ static void fq_pie_reset(struct Qdisc *sch)
 		/* Removes all packets from flow */
 		rtnl_kfree_skbs(flow->head, flow->tail);
 		flow->head = NULL;
+		flow->backlog = 0;
 
 		INIT_LIST_HEAD(&flow->flowchain);
 		pie_vars_init(&flow->vars);
 	}
+	q->memory_usage = 0;
 }
 
 static void fq_pie_destroy(struct Qdisc *sch)
-- 
2.53.0



