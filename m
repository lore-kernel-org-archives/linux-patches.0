Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433610;
	b=eUTUJ4LV3uV+podpJMLBYKH1KYrnXS9ULE9Ru3o+lqHrl8rOknSKy4oNnW3J68nc3L7j
	 G3fU3o9spFi7cr0qTmWiDxh4jsHdcW9QXO+clsDmQ32zYpciWxCS3GhEO4bnui+561wvU
	 i4Azv4PSUhQRSb0/OXC7Wcsjx8DuHEbv+5bw+HUryaJB1A3UK08blYX4v24tiWJYKGIsy
	 MyeFskqQAAuueHFTpdIX0xN2lb8vT+1kqUg7qWL95E0y6RcG9BQe3qEgeIuX2N5UymDSn
	 UPPWIRcfPnQosuR/OJ63iHtt0bVn+ADvQOA9dkDYSL6lRtKKiJ88STyFNzf/4P9Mgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YXeIyIKytheA+bUiz5Dkj32i+SLHF/3Zx1IgzJBGwY=;
	b=xeUTw4GqfejtW8i9rmhyGnFD2lj8b0ms0b6O0TbW6FM1ztPJrxtbSndjwTMILWmXWsBp
	 2gTEjYGVK/0NisYGYHTnOR8IWQvxujp4KfB4XTeTvfOZfzu8yKBzWFOIr0zqlvyXpCWUw
	 OhDFaQsESmFMmtLhRyxCCaRfnOJRZxl6uQJLBLG9VulyiugKGQ1pQib3NqI4UhbrxQ5PT
	 n1d8Nh8z6a8CpJEgMzAcp4vQfCwxA5Qas49NmM6nmfuwBaq8YjNvRNK1UdEVZadv/CWql
	 TVOBmMU6+lUuk2Z7usMePF9dFj+cbVBdRgHI7PCEwtW9bbOlgCM577JwmKDbujcVmLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qdkgMaIq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE45606A31D;
	Wed, 16 Dec 2026 15:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qdkgMaIq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927DF1F01562;
	Wed, 16 Dec 2026 15:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433610;
	bh=7YXeIyIKytheA+bUiz5Dkj32i+SLHF/3Zx1IgzJBGwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qdkgMaIq44RQA/VK9lNWD69JN1kJY2+nMwTOaK//+RD+AVRqMAqS8PW0++aAL7SMm
	 8b/7wksVrRMeMrcB3I4c11QZXgz0y8vKJI6jKA4l0rAzFr4eVgiIFVhtQq7HTsI+6u
	 IcjsLUMAH9zOyUmd6y2xtLidmrMiPVj1lTU7/7pg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0266/1124] ipvs: update flags and seqs in backup server under lock
Date: Wed, 16 Dec 2026 15:40:07 +0100
Message-ID: <20261216145349.131196457@linuxfoundation.org>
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
index 9500fb2d6fbf0..4488ece311c13 100644
--- a/net/netfilter/ipvs/ip_vs_sync.c
+++ b/net/netfilter/ipvs/ip_vs_sync.c
@@ -867,6 +867,7 @@ static void ip_vs_proc_conn(struct netns_ipvs *ipvs, struct ip_vs_conn_param *pa
 			    unsigned long timeout, __u32 fwmark,
 			    struct ip_vs_sync_conn_options *opt)
 {
+	struct ip_vs_conn *cp_new = NULL;
 	struct ip_vs_dest *dest;
 	struct ip_vs_conn *cp;
 
@@ -927,9 +928,6 @@ static void ip_vs_proc_conn(struct netns_ipvs *ipvs, struct ip_vs_conn_param *pa
 		flags &= IP_VS_CONN_F_BACKUP_UPD_MASK;
 		flags |= cp->flags & ~IP_VS_CONN_F_BACKUP_UPD_MASK;
 		cp->flags = flags;
-		spin_unlock_bh(&cp->lock);
-		if (!dest)
-			ip_vs_try_bind_dest(cp);
 	} else {
 		/*
 		 * Find the appropriate destination for the connection.
@@ -956,6 +954,8 @@ static void ip_vs_proc_conn(struct netns_ipvs *ipvs, struct ip_vs_conn_param *pa
 		}
 		if (!(flags & IP_VS_CONN_F_TEMPLATE))
 			kfree(param->pe_data);
+		cp_new = cp;
+		spin_lock_bh(&cp->lock);
 	}
 
 	if (opt) {
@@ -987,6 +987,9 @@ static void ip_vs_proc_conn(struct netns_ipvs *ipvs, struct ip_vs_conn_param *pa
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



