Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914071;
	b=wrk5tS5fgI1546zi3i8kpc04b/mKS+/GV4dxSGHuGbRri6SUlGUkI9blzlFlcVHvJeSN
	 WJ5ZLOkAZENiFKY9i+d6QpOSNhcRrPTwOcvubnZdGrDdbWfQR5+HT5ivWiudMHJRhbOYm
	 mtjO3eKY75Eo/oI4JTS6z2HZVdPL2a9IT6Q2twWUPS/iQPWOJc9ZlV8HUIgZNRK60wtCk
	 zL98GDkpyl1mGUDYBL2dMHlHg21rvuoS1fhKyugR2i1+zBzr1EC9AXl+ZTtv10oHwsyZW
	 NGnACC2F2MLV4xjGplxg1GIoPrsb+aHvYCeETZ03cxNHEVxNElAVHoCGylXzWEk1vCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z170ZyZsjwqP2rtLTHV/GHMUgVGIWWrdERI9rQ5qWz4=;
	b=hIENBuxIPz+pDxrPitYc5+9ZDu6WRMvO5oT6bc05XggyjmH6e/IatP4mD7FD4GRqOAtT
	 PvgNCV+RycJbAZd+lkYQiooFfpEcwL8FPX40pEw2ENZty4ECRipXFVoKriyT3LMMQ3l5A
	 h21MqYLEDtgpmDynmRYFctTLck8PtM0DsHEuYYuYZUUFlrpwS56EbEqum1Aglw2DpfYp4
	 W6qyS9Qwy6HjGvw7+GkpTyYDE12r9w3eQPWeZPy1AyZqHSUrJWTz1VLQd1mePCFIesXWV
	 dFaGN99U6Qj8mRxgpfSlm2h56ZtByclOgOZysSqL9kEPe7OUjBaRP7rFqTQyTXKI8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M+fDgg4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1998B606A327;
	Thu, 10 Dec 2026 14:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M+fDgg4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689D51F0092B;
	Thu, 10 Dec 2026 14:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914071;
	bh=Z170ZyZsjwqP2rtLTHV/GHMUgVGIWWrdERI9rQ5qWz4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M+fDgg4bGGkhYgi03F0cxp5pHHYWlea9NkHQ/0Rtxj2zi0B9NP95Z0MiTNPHbR2wx
	 aHmNUZfsvmITObIH4goDu8u5fKlch6+2NKRh9Wvu9rDxPs8jYthfosqQ+QaMZA/Sgz
	 GWp0Hr04gVY+9U6yPM+ozMA+oTjbalwpcPyC6+4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Axel Mierczuk <axel.mierczuk@1password.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 100/592] ipvs: skip cport 0 connections in ip_vs_conn_out_get()
Date: Thu, 10 Dec 2026 14:32:51 +0100
Message-ID: <20261210134034.930534641@linuxfoundation.org>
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
index f88c99a1ca5b7..e509755c00f37 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -427,6 +427,8 @@ struct ip_vs_conn *ip_vs_conn_out_get(const struct ip_vs_conn_param *p)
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



