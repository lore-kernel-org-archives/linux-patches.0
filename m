Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442974;
	b=hpCh+EmVeoMOYov39t0V7SkoU9meHpA7uKWwDLXtqbhIX5pKzXqGbRBj7SeRvt8DM0bU
	 PhhGaj2OCPXJUJCw65lb9JXpElSUoyhvvQkaTZR8GA+e31D/9J7uD52kje9quFz4hjGpO
	 1wFH6H+VqcrE8/wJ4MH11IB1I4dZht/hXADY1b1+kB0m8THtHiH31/yh50o4Yg2TNtjlm
	 GZ7iW1v+kTpA9y0V/IJHtngFuCVq1rLk/9bBKxY5Y1x/Gz8Rtn0dIBxm2MW6YvMUVus4B
	 9/zevQJKPtmhroV7+RiFxTAgm+u/0xTD+kNMc+YTzu3XV80+WYdz/pQVV2c8dQyL9xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xwrfqh9jS2k68yf1+iwUQAu7go1vn7OsEJ2eVvGhhtU=;
	b=eaBlup5exO7lKDbGF6cuuG7Irgf1GOdc1nvmylef9X9/YBos+6+sd0x6OALWBmmWH3kV
	 EzvPxmPS/Krhh5IAgwggJtf0413U1SSxtZToIVkItXJ3WQaMBiGIHttpLR1g2UhHGvxQT
	 vGnh/PkoKkpMq+FLqzg/b7rwj8zh1dFM1BOSMkaDEcW/dJVNCCPHcvFxSIP67c92XsD2H
	 iSBVcJF63dM2tM4zizlHa054zzIAb9GV8WkjeGxKvDn2QJOkPYj/GCAG5+LmxVWkiQs3w
	 wrO6i2L/AbUcix1BjDC9KRFZwyhO88kSzmW4WacyPLIkHuqfzGAKDWHeBqCiKjbXv9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wS+P2bJr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAA9606A33A;
	Wed, 16 Dec 2026 17:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wS+P2bJr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53D6F1F00936;
	Wed, 16 Dec 2026 17:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442973;
	bh=xwrfqh9jS2k68yf1+iwUQAu7go1vn7OsEJ2eVvGhhtU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wS+P2bJrf7A+4refv8jlIL39vI8b3AuCdT1FfjqtCZVEPnxgg1S8FVTxl4lzmfTCu
	 vNHBoK5YW2b3So0kcb3LwK+FSb3jpyi6kCTSUkt5AHzdiffctvpuhNNxXDMVvX50a0
	 nTepwhsCe89qO42UjyeFoe8u+4plmIakczmNelTc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 200/631] ipvs: update flags and seqs in backup server under lock
Date: Wed, 16 Dec 2026 15:46:16 +0100
Message-ID: <20261216145259.455799106@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Julian Anastasov <ja@ssi.bg>

[ Upstream commit f3aff3d80b5793dbec1ad4081e2f3bb40aff5fd3 ]

Sashiko reports that we modify the conn flags and seq values in
the backup server without holding cp->lock. The same is true for
other fields such as state, old_state and timeout which are
modified by protocols under lock.

Extend the locked region in ip_vs_proc_conn() to update the
fields atomically.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260927220816.268206-1-pablo%40netfilter.org
Signed-off-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/ipvs/ip_vs_sync.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/netfilter/ipvs/ip_vs_sync.c b/net/netfilter/ipvs/ip_vs_sync.c
index ae5c4b88cb089..301c9adc5addd 100644
--- a/net/netfilter/ipvs/ip_vs_sync.c
+++ b/net/netfilter/ipvs/ip_vs_sync.c
@@ -868,6 +868,7 @@ static void ip_vs_proc_conn(struct netns_ipvs *ipvs, struct ip_vs_conn_param *pa
 			    unsigned long timeout, __u32 fwmark,
 			    struct ip_vs_sync_conn_options *opt)
 {
+	struct ip_vs_conn *cp_new = NULL;
 	struct ip_vs_dest *dest;
 	struct ip_vs_conn *cp;
 
@@ -928,9 +929,6 @@ static void ip_vs_proc_conn(struct netns_ipvs *ipvs, struct ip_vs_conn_param *pa
 		flags &= IP_VS_CONN_F_BACKUP_UPD_MASK;
 		flags |= cp->flags & ~IP_VS_CONN_F_BACKUP_UPD_MASK;
 		cp->flags = flags;
-		spin_unlock_bh(&cp->lock);
-		if (!dest)
-			ip_vs_try_bind_dest(cp);
 	} else {
 		/*
 		 * Find the appropriate destination for the connection.
@@ -957,6 +955,8 @@ static void ip_vs_proc_conn(struct netns_ipvs *ipvs, struct ip_vs_conn_param *pa
 		}
 		if (!(flags & IP_VS_CONN_F_TEMPLATE))
 			kfree(param->pe_data);
+		cp_new = cp;
+		spin_lock_bh(&cp->lock);
 	}
 
 	if (opt) {
@@ -988,6 +988,9 @@ static void ip_vs_proc_conn(struct netns_ipvs *ipvs, struct ip_vs_conn_param *pa
 		else
 			cp->timeout = (3*60*HZ);
 	}
+	spin_unlock_bh(&cp->lock);
+	if (!dest && !cp_new)
+		ip_vs_try_bind_dest(cp);
 	ip_vs_conn_put(cp);
 }
 
-- 
2.53.0



