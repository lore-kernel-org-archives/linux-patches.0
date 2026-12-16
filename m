Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438192;
	b=lgA/mdfb7tbzLE+fXhstncdlJiEQ9tVXYDCqSrq2dl/Q4Pu5W0BuzFKfFxPlYwnAIt5Y
	 hoIW0X1Lq3gbdQpe6QR57xCLu1noS8P4QP/Z4/nX5T1B0pSZiTlwEvbW/QKmaDdImqAUl
	 BJJy3JFOwVLvhSP+2TvDwg0JwVUcvcJMJLM7tvGN5Z7ybCG8e4r8dAPWbezUBgpmaPZfa
	 VYhlbGj1yzC8EbMKvimdB4IGe3cKSBYcDHHDmONyMmDNDtfqfOJgCIytYr3AgNq9BDFIh
	 /VmPcmsazpnk0WuKNbgowqGn/56BkQpT44boQJoFKHMasic6gvTw8FfyodILW+Eu4xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438192;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SHR2UAH14ltJfAqonUj2RfzPT1Enoee/ZlBXT207Gs=;
	b=UqC7aoeKxf9xc+uW4fc4Koc5sMaNMRDvzn+aVbuMRLHZh5Pc1l7wRyi7tP6uZRqc+DRv
	 NUmpshLwdP8xCkJ0m8IHpoVeLNgo3bknOUTZMgbm1NnceEFeT++7AJoixZR1eKTo2IGyd
	 jYabPj2YljaWPAOGdsJ3V992Yv7jKIOew3bHnvRG7QfnamKZyD4DWj93LKVkmlE22Raj6
	 p4OZVv4fRLNi5qckOTyCjRRgRRF0S3PfN2sc9De/jQKxLBvTL2E7wuQRjwWOeRz92KBzJ
	 JPieXkaAZNhBf8P0jmRiDnSKRGedcVQDEBleSo5aJOxEZrwzT7QF8UMTWnirsi9bmEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LdwTDbIF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33273606A31D;
	Wed, 16 Dec 2026 16:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LdwTDbIF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841911F00936;
	Wed, 16 Dec 2026 16:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438192;
	bh=0SHR2UAH14ltJfAqonUj2RfzPT1Enoee/ZlBXT207Gs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LdwTDbIFwuM8YUi2Xw8VXLIw2Sxacxnn4lMWhn6MZxxLEXM7fAz+a7Zvvv0pI9OCn
	 0qttVstUSXOWXfmPmiArSQWjYIIr3zhHmeB5ofx8yxhmrJzAgqKu/WR8oZokKwB/az
	 xHZs5GFn+8Vn/pNX8vZTK+xxp9oBpRC9xG8KJXWQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 254/986] ipvs: update flags and seqs in backup server under lock
Date: Wed, 16 Dec 2026 15:41:53 +0100
Message-ID: <20261216145335.486950300@linuxfoundation.org>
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



