Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440971;
	b=pHjC+LZP3aM5p0OI9R9NpcjB0bnUY9IcpvV1NFZWXg8l+ByFWni4oHBsb0bAjjZu7ivy
	 FgLh7I1vmW3nJM+97M/q77uU70pSi1zImBk+CmRhvU9uHqf7a7gOtfO253tjazf/jO5tQ
	 Er3Vf9zDXNNysgoXr3ydiEznATIM1bHZLzbSiCcatZhdqf1GghxQEcLmDkHOgNrmCPTZW
	 MMu5cs9F/m4fcCSShTuYIp0t3zs9ioRCalXlKgol3Zk7ztVR7IzL9QpSDVfP9WJd0zHzW
	 +pVXd0shvukKerq+ev8+XQV+NlK1zaGzGGfqf+gCfX49vd7hOrnkjBzSxpJ7AbFxhcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=27pTnX7xFlhMn6e1m9a1IzavKtQOpOUyI3b3s14DP4Y=;
	b=bfi53SckOKcHncwbCp3RfzFXjp/Q49j/M33wb8BgbbO2QhY5UsVZWZQ3YjjNG+p9a2q0
	 5FdeVSWEhJ8sg+NX/gv/tvuisT1s1AJejcujAm6TpApkIHswBDmenGM84q2MXd5y14smF
	 AFssmiaVVIzzlvFhA8FM73w8sI0NFQLGVTctabVMUc0GxQE5IbBd8O2k9YPTQSxaszYkZ
	 yIsIsTLu5oRNwLOETfkCAZk6dZxdebCnQoCRxg27QSHIkIjmgSO1ZozUxr923H5UbINo0
	 /LsrvkxOih1mBepmBpdvNFB8Jv1Xg+Pa5bsGz5+Bxo3ZbW1jrAqWWkqkxlTPKjgFhjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fQsqhQpp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44600606A31D;
	Wed, 16 Dec 2026 17:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fQsqhQpp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9680E1F01562;
	Wed, 16 Dec 2026 17:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440971;
	bh=27pTnX7xFlhMn6e1m9a1IzavKtQOpOUyI3b3s14DP4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fQsqhQppvY9s/IcnrAgq0Fy6JSmINydMEndY5sVB0chqZEXEKKQJ1rFgRHV2TBYxh
	 isOUXEoJvJCCuMypfHKqREnF74Lrs9Iih7N/xtHb9jgfesUj+9GOTiFyYl+F7Xljbo
	 nPu3toKMW233NZsnH0ibjX9utFJ5EQCCoEE83tso=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 257/747] ipvs: update flags and seqs in backup server under lock
Date: Wed, 16 Dec 2026 15:45:27 +0100
Message-ID: <20261216145312.802816128@linuxfoundation.org>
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
index 4fa74d4fa0461..3110f3e2e2c08 100644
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



