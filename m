Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917847;
	b=kMJl3lBKpHbAP56cmMC2+tF0bFm9D8GLiQIOJTW9UIZ8Kh191edSwlj6FmN+t7g0oQzQ
	 9aEWASF/xtXPaugQYpAamoIn6qYgS/IJNL6H+475rsNLI/cHLgZdgAlDZ4kG6sMO0t4A1
	 SpnVMM9GgdMkqNuQiBxr4GXOyG7xgkHPJx8R7CHlw8b1Na/Hh8Dk/JDSeXjJNyMc1bwZk
	 vkmrrzLe6Fcf38Oq5L+esstmdIDXkp8DVF4v2p8ig56GOS1lUeKUUmAZKDbi6ZweC9ev6
	 LCjrrudbxWUWFJZayYLvksu/vDlT7gFxBz9J+SIS8YGmXjEyEPlcKKED0tGspEX3XAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AUNtPmUJgdv0mnu9lqzhdjoBOD5gow4w/EEWptioobI=;
	b=l7sjbKeqgBnoKbtIgdx0hzRpXIDDoc1xmMoHvj0qp4HA3R8cAcJs3udVH5pb6r4P55sR
	 88yVRmixZ2RKa8du14w+KFugjO9gn2xRUuO0gwXrJQ5BoLZX+AWjtvFadkkCJtZrkuZJZ
	 bcjdXAvjHYHwdDBVbpHT0mEM9WbMKSzTQoFFOpj7CzRbqBp28BJtAdevl9nqsGX1rZJ4t
	 CvqtggEkWrP1Nqqu3/eNCBAgc6V4xSPdpAs8yj0oV6FYy+3k8SkWO98HPMyOOYxnmBsr7
	 vOA1t6KGA2XPQNVn6Te1SMAw0sYGL5EchEtUqXdTTo6vZ4AnqjXA+Zf2mplCKRNNCfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjHXLPMe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7844E606A31A;
	Thu, 10 Dec 2026 15:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjHXLPMe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1E551F0092B;
	Thu, 10 Dec 2026 15:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917847;
	bh=AUNtPmUJgdv0mnu9lqzhdjoBOD5gow4w/EEWptioobI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QjHXLPMe+UUV/cIYrUcKWT1G+kL28dpp+ZairVOa1BNzJIH1y29wOUUzxBpg8c5qN
	 vFVB2skUdPOsjbkAp1i6hT61IyWziw3ZmmqGs3a9ha1BS2U02YpvJTazLml9m5I9Ob
	 WGTYopjqbHW0iyhMOXcxhBZ/gbGcq/gUdOOCNEo8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Luxing Yin <root@tr0jan.top>,
	Zihan Xi <zihanx@nebusec.ai>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 375/443] ipvs: avoid stack overflow from recursive connection expiration
Date: Thu, 10 Dec 2026 14:39:38 +0100
Message-ID: <20261210134030.059845796@linuxfoundation.org>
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

From: Zihan Xi <zihanx@nebusec.ai>

[ Upstream commit d4e4cd04de2c47ed05f837a26edd20c56be3f097 ]

When a controlled IPVS connection expires, its controller may be expired
synchronously if it has no remaining controlled connections. A chain of
controlled connections can then recurse through ip_vs_conn_expire() and
exhaust the kernel stack during namespace cleanup.

Continue expiration with the controller after the current connection has
been fully cleaned up instead of calling ip_vs_conn_del() recursively. Keep
the expiration walk under RCU, preserve the immediate-drop timeout for a
controller with its own controller, and switch to deletion mode before the
next iteration.

This keeps controlled-connection cleanup synchronous while using one stack
frame for the whole chain. The timer callback race during connection
deletion is handled by the preceding connection-deletion fix.

This patch depends on "ipvs: fix problems during connection deletion" to
protect the iterative controller cleanup from the timer callback race.

Fixes: f9200a52eedf ("ipvs: avoid expiring many connections from timer")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Co-developed-by: Luxing Yin <root@tr0jan.top>
Signed-off-by: Luxing Yin <root@tr0jan.top>
Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
Signed-off-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
[ sashal: Inlined the timer-reference check at the controller call site using del_timer() in place of timer_delete(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/ipvs/ip_vs_conn.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index 4b823968ae0f1..57739fe160e59 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -853,6 +853,9 @@ static void ip_vs_conn_expire(struct timer_list *t)
 	struct ip_vs_conn *cp = from_timer(cp, t, timer);
 	struct netns_ipvs *ipvs = cp->ipvs;
 
+	rcu_read_lock();
+
+repeat:
 	/*
 	 *	do I control anybody?
 	 */
@@ -862,19 +865,20 @@ static void ip_vs_conn_expire(struct timer_list *t)
 	/* Unlink conn if not referenced anymore */
 	if (likely(ip_vs_conn_unlink(cp))) {
 		struct ip_vs_conn *ct = cp->control;
+		bool next = false;
 
 		/* does anybody control me? */
 		if (ct) {
-			rcu_read_lock();
 			ip_vs_control_del(cp);
 			/* Drop CTL or non-assured TPL if not used anymore */
 			if (!cp->timeout && !atomic_read(&ct->n_control) &&
 			    (!(ct->flags & IP_VS_CONN_F_TEMPLATE) ||
 			     !(ct->state & IP_VS_CTPL_S_ASSURED))) {
 				IP_VS_DBG(4, "drop controlling connection\n");
-				ip_vs_conn_del(ct);
+				next = timer_delete(&ct->timer);
+				if (next && ct->control)
+					ct->timeout = 0;
 			}
-			rcu_read_unlock();
 		}
 
 		if ((cp->flags & IP_VS_CONN_F_NFCT) &&
@@ -898,7 +902,11 @@ static void ip_vs_conn_expire(struct timer_list *t)
 		else
 			call_rcu(&cp->rcu_head, ip_vs_conn_rcu_free);
 		atomic_dec(&ipvs->conn_count);
-		return;
+		if (next) {
+			cp = ct;
+			goto repeat;
+		}
+		goto out;
 	}
 
   expire_later:
@@ -913,6 +921,9 @@ static void ip_vs_conn_expire(struct timer_list *t)
 		ip_vs_sync_conn(ipvs, cp, sysctl_sync_threshold(ipvs));
 
 	__ip_vs_conn_put_timer(cp);
+
+out:
+	rcu_read_unlock();
 }
 
 /* Modify timer, so that it expires as soon as possible.
-- 
2.53.0



