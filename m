Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914362;
	b=hM3oqK6hVDcFgZAUISB5JJQf9RniMATeHoZ4MyHxkf02TzAfj1xjzs/gIVeFLsLDV09Y
	 O7mz+u4Mb4/oRomRkyiqeMdyHfQKgNqkienHutyPqP8gmEF2UkMOO4Abc6QW4Wu05RSg0
	 WvQtFEExzUdmyPTGlD1OCdZu+cdDfbHUbCWEQ+OuFUJjmZAcozPbdOGE8ulVJL0Tgwge2
	 BxzpoBXrHSWOBakhmdmtF8Aaegwttl0aeVJPgQerLuYhfO+UWBrkuKy14KYJpQO0FMOTr
	 kPM6//n+fpYStQbjB7dkmWPvDOvJaHnrJFph0JZUcvWhr2kHEo6ASEoq7h8MQWcF6yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdR+8jGOlm9RIxK/ydpSISryTUxhUrLTmzA6nLe1Vlc=;
	b=dqak4YHvtIgGm6dk6HSYyfcEUQ3jxcob9Stkir4oNXU/iNh61wb/7XqMVYQt6+3lHRfH
	 ipWbTEgB6/baDAyx/JHfAgpyO+fPJhqAYYoI5pyuXyJZEL24/x4ji34P5EnEzwSFdIuPu
	 FC8dbOdu6QvNjEenDzCnZ2fFQay/jI0z1ugznMCBCuKmYzWqI2ksoExksuIMbVSjPvz6u
	 Z+VWC5hPz024DUG1/KlF2g+MUUqT0mJYuXdgYiFb6k1MoR7+IilHrPxhiFaQDZTHD5b5b
	 bo7IZZzVVZZPQIyP9SVMj0K75UTjLDO7XvOImZZOmo8X0V2DLFN/7d50ZBNbeqTHeMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAXdbHoU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88C6606A31A;
	Thu, 10 Dec 2026 14:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAXdbHoU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381FB1F0092B;
	Thu, 10 Dec 2026 14:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914362;
	bh=AdR+8jGOlm9RIxK/ydpSISryTUxhUrLTmzA6nLe1Vlc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VAXdbHoUFJYy+6r/Xztk4gUct7JaIA7uFbqm2YM0fB+yZP4L8djPYl8WBlP4Rse+e
	 6Nn6JMqfoCcr4Y8qbndMpoq+GyFmTX0yMmfCEj8BVG+ZKus1tkhw1mMNtCH1CBbDrR
	 6FQhdMTpFN851pcDTlluSG6jY9yCxNwX7aJF8Sjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 241/592] net/sched: fq_pie: clear memory_usage and flow backlog in fq_pie_reset()
Date: Thu, 10 Dec 2026 14:35:12 +0100
Message-ID: <20261210134038.595644753@linuxfoundation.org>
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
index a3c41e81fa80a..e2531b276a3c1 100644
--- a/net/sched/sch_fq_pie.c
+++ b/net/sched/sch_fq_pie.c
@@ -546,10 +546,12 @@ static void fq_pie_reset(struct Qdisc *sch)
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



