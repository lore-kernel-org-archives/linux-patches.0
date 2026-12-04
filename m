Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387185;
	b=a5fgtFpN7DjWLxiUtlgmuk8v6G0KYlOxloDwRk8xtigqmsxXw+DtP/8uPAtfGNL+IRSB
	 e+veG10jAISTcSo8I4aR36lPIBsTUtJN0R0YV3pd7cphb20jTxIgPZYQ3Oo5jhRLwuWq4
	 SyhU+Nnp7mLBxUuXIlxYtFYkMMjglH54lIjcvAy+e7qOpGLc8KTxiEkyFYUVKLEsbgNqo
	 inF7+QTYa8Eo7ho1XNmTkUR+E+R3pdHXCqgWBqzDX1l9agpJeFlQRNLuYMNs6oJ3pejIv
	 VN3J3ACbpVVMpNiuDDAHNWWvU7fnpDgD6z08Z4+FQHJBpHm4VTNfKAYrul/9clawSXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387185;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=14CY9LNMZmA7POIKiZ/q0yqlv/ELvHGCVN1EFCpMFSM=;
	b=PVZxYFRp2zDV9+nWbuR+V4Ae7BwFhZplR1mjQK4A6ZAcJeoB8IVVewK2EC+GtrpyoPn4
	 +1wf5pY15wJY78nH3x6IN0AbF/q7iXPWBqddUkT4Q5z7MkQ6LoHK5d1IDW20GAENMJtae
	 Qd7W8Vd8JVLrNmBWu1x5m9+71pl9CF467F0GIquLzx8IIzg1jN7Qc6tkwukfX8255SZyT
	 jg1V6OeIcF+4wgtxgvR5Vq/ptnhiXLZ2O5uPzNvbxqNGsTfmV8+tobT0XgDXpNh9OjOtd
	 DmZkkEAV2nvW8AFQcT126OsuvOeVduA/pG7vixWA2h8CPSpO00OLr4EW4lVbLj58yJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rITrpFnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38952606A681;
	Fri,  4 Dec 2026 12:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rITrpFnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93DF1F00935;
	Fri,  4 Dec 2026 12:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387185;
	bh=14CY9LNMZmA7POIKiZ/q0yqlv/ELvHGCVN1EFCpMFSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rITrpFnPvIIlzxrrSh/NFIL6gosy7HKaqrxMNyyvuHZmoKBj/Ptn2yHNJPtnXXra0
	 PqAJ0dZCQ7hMJU3xm9MpNPiuyVIgB+jNse0JZNchR4Tkv/4D4d/y9/1PBPJm4J2XfL
	 oDhF6AKzY/N6MPXW2XpwGVudFv0C1ek57I+X6rro=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Linkui Xiao <xiaolinkui@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0137/1059] tcp: ipv6: free ireq->ipv6_opt after an RCU grace period
Date: Fri,  4 Dec 2026 18:54:28 +0900
Message-ID: <20261204100647.766979357@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit fafbc4051123d5459ea6950899cec08ed946e278 ]

ireq->ipv6_opt is only set by calipso_req_setattr(), when a CALIPSO
NetLabel mapping is configured.

Request socket migration (net.ipv4.tcp_migrate_req=1, or a
BPF_SK_REUSEPORT_SELECT_OR_MIGRATE program) clones the request
socket with inet_reqsk_clone(), so that the old request socket and
its clone share the same ipv6_opt, then reqsk_migrate_reset() clears
the pointer in the old one.

Another cpu holding a reference on the old request socket can still
be using these options, sending a SYNACK from tcp_v6_send_synack()
or creating a child in tcp_v6_syn_recv_sock(), when the clone
is freed. tcp_v6_reqsk_destructor() frees ipv6_opt with a plain
kfree(), leading to a use-after-free.

Both readers already run under RCU, like their IPv4 counterparts.
Use kfree_rcu() in tcp_v6_reqsk_destructor(), as commit e3f33b0a1d89
("ipv4: free inet_opt and ireq_opt after an RCU grace period") did
for ireq_opt.

Fixes: c905dee62232 ("tcp: Migrate TCP_NEW_SYN_RECV requests at retransmitting SYN+ACKs.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179369559062.488856.15441115725436277776@kernel.org/
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Tested-by: Linkui Xiao <xiaolinkui@kylinos.cn>
Link: https://patch.msgid.link/20261103090011.4128420-1-edumazet@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/tcp_ipv6.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 62ed0886af74b..479a4a74d1d17 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -574,7 +574,7 @@ static int tcp_v6_send_synack(const struct sock *sk, struct dst_entry *dst,
 
 static void tcp_v6_reqsk_destructor(struct request_sock *req)
 {
-	kfree(inet_rsk(req)->ipv6_opt);
+	kfree_rcu(inet_rsk(req)->ipv6_opt, rcu);
 	consume_skb(inet_rsk(req)->pktopts);
 }
 
-- 
2.53.0



