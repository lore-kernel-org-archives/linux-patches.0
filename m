Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915589;
	b=z+RVZltr3ekY1mpJwPQrmbCbmvynD9hR9CASgAcoxsAj/zd8jlEsXhZohW8hgezzhjIy
	 WwIaHYrVtkCQQ3+mmQBX+6vd73wOTxQJopyJ/U4Tr4eVmMCs3tzqlU/kjpjvwTo9l8WIN
	 yIqzezSNDlcFVFmUXyoaHi2nHSO0tVkf+HWIT8FHWHYcuQpVBaacBdumbXXdDrCONJu9L
	 L4fA7/bYWsU7XDARlieO74+/7IioVKnOfQLK3+L1y3PW+TzMDxM9s6at26NSHHZTjwvci
	 CSl/VX+RcWPytb6CB3wfRLs35TxVwGSh0/HPO4OnsF9jbx1mIcOX91K8anSaIXcAesg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HRvQdVe7pu2fTV8w7q4n9vZYDiveLt3wztg1WyKIOFI=;
	b=q1uaFGgC+HH5F7wncKgRNeCcpBj2HP/XYVPz78XbWIqvknLSBHdk76QB11s0SxzIzfyy
	 tCmrtUCbf3lPbOLxqI1G3cH9AwbRdFqTC5QwMKFr14siLU3OrHkNxCu1t03rDbz8/5cbu
	 dQAzbWe/vrwDX+AMXcGjENlTNujMk0nBPSrPVGeL0UYw6c10p74c25HJ3lX5xHduab8R7
	 k9OjxPzHoMOVIJcfn1FhSn77heGSxGl6T3vn/Wkkihz40osVWdoEiEo0lxJzItcEvmiVp
	 KUXslNj5U16gRBSQYbsevV2zhjUQsgVNXSLqlShaxxJNZ7gtSqhM5cSkAeXt2s9OAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2UgNRWu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA4C606A32D;
	Thu, 10 Dec 2026 15:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2UgNRWu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1C8D1F0092B;
	Thu, 10 Dec 2026 15:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915589;
	bh=HRvQdVe7pu2fTV8w7q4n9vZYDiveLt3wztg1WyKIOFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2UgNRWu9xoKfD+ocfQnrAPHfv2aj7ieZvNk4JDr1jz20dalKtXRiEHwSqIFSg0TLe
	 VjD2Jgz+h3cjtJM2EaCp1Z4hyVSGxRtzWcbePiJJfpAlDAvTvdWqf1v0kLlxvKvDq1
	 mp4qQRpxpdAnW1H5VvmTeP7qSeoUd95fTuIAZboU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Axel Mierczuk <axel.mierczuk@1password.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 087/502] ipvs: skip cport 0 connections in ip_vs_conn_out_get()
Date: Thu, 10 Dec 2026 14:33:55 +0100
Message-ID: <20261210134025.504435148@linuxfoundation.org>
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

From: Axel Mierczuk <axel.mierczuk@1password.com>

[ Upstream commit 5c8d6e2596e0935e2ace0b94e86ffb99e8434cd9 ]

ip_vs_conn_out_get() does not filter templates. A template with
cport 0 is matched by a packet sent to client port 0 that traverses
the out hook, and handle_response() then runs ip_vs_set_state() and
the timeout update on a connection that must never see packets. A
backup server receives such templates over the unauthenticated sync
protocol. An ordinary connection scheduled for a client that uses
source port 0 has cport 0 as well and is matched the same way.

Apply the rule used by __ip_vs_conn_in_get(): a lookup for client
port 0 matches only connections flagged IP_VS_CONN_F_NO_CPORT, which
still wait for their cport, and a lookup for a nonzero client port
matches only connections without this flag. Test p->vport, which was
already compared with cp->cport, instead of reading cp->cport again.

ip_vs_ftp_out() relies on the first case: it looks up the data
connection with client port 0 to find the IP_VS_CONN_F_NO_CPORT entry
created for an earlier PASV or EPSV reply. That lookup keeps working.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Suggested-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Axel Mierczuk <axel.mierczuk@1password.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
[ sashal: adapted to the older flat hash-chain loop in ip_vs_conn_out_get(); the condition there still carries cp->ipvs == p->ipvs ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/ipvs/ip_vs_conn.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index aa057130653ab..a07b83eece131 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -426,6 +426,8 @@ struct ip_vs_conn *ip_vs_conn_out_get(const struct ip_vs_conn_param *p)
 		if (p->cport == sport && cp->af == p->af &&
 		    ip_vs_addr_equal(p->af, p->vaddr, &cp->caddr) &&
 		    ip_vs_addr_equal(p->af, p->caddr, saddr) &&
+		    (!p->vport ^
+		     (!(cp->flags & IP_VS_CONN_F_NO_CPORT))) &&
 		    p->protocol == cp->protocol &&
 		    cp->ipvs == p->ipvs) {
 			if (!__ip_vs_conn_get(cp))
-- 
2.53.0



