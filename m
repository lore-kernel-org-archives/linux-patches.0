Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917088;
	b=zVqTdnOtOakte3D1g5WNrnjerjf/jU431SHq65yeuCvAmL5pmgv34zDYMvzbTi3CAfKz
	 rnPK+1bMNIaDGTr0CrRFDbThfOomG8DDPPBtPgddFrw26vuCenX+FykZUeIzXwXSAmIma
	 wREMZAJ2KYntsCOT26DBWVyv8tHjdji9140fYxKAC5k4gPooUupdEDuXEBiBZcrj/YxVB
	 BQeFjKoRB+nHSE7as7eLKtQd0osUDIIV90K0UtZ57nHpeGuIZW98DKbn45ZiYhbEqlKSb
	 UnNy1pu5Hzasd8Sxwpv6UKnsEq0nLKZiG/yit6D4I2I/mAAK5FJqC8pIqwA7In3Jrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917088;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fu5k73337pYiFg3d8V/AnMdwJn1dvGz8WobYhMCR7sk=;
	b=4NuwfRI6Vgaw/EqMoBu1VxLAM8V92vGEnQ0R7tYcgCyn6RgKJI/SfOByNK4PuCz1z9/d
	 zM3nTYb65gFrcherPzmGZX3s4nV5m2LTe8WNW+RPztod0b8Lhr90CjfijhV2CCBxOLUZ9
	 PM/G0v+l8mFF3tpkWVVwD3LnRSTnZQCbv5naC3qf3rUpod8pBZIfNXPNeAv2u0OOPPziU
	 EuYpE1Y2vkh9ruKvH5Oq1m6FYieZyxQi5j7QAH0MN/jWkPTm3OM9hOL7BsLyUvqi+Tt3l
	 qNVBypv8ZX2RRpqBgl1J8hAbSQvCOt+VCtMIjTR8SRP7R16UlV7kZYK92d+mZCk0ImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aMkcKBZy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75FD606A325;
	Thu, 10 Dec 2026 15:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aMkcKBZy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1473A1F00936;
	Thu, 10 Dec 2026 15:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917088;
	bh=Fu5k73337pYiFg3d8V/AnMdwJn1dvGz8WobYhMCR7sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aMkcKBZyhaM8ht9lBZSOiKKZ+ZqWAcJNPbhwWSzuSYZ8WXbrjiZvYJbcNUGZe0cLm
	 ymB0f9T6yvVpDcxt/hKSOsFsl+AJOdE5zL2I2/Jm1YCFIrlia1C1X6ZGs+YAvacXA8
	 BlYAhDuUzf+5WoJBIMdBGYw/lTddCO44S80BHIB8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Axel Mierczuk <axel.mierczuk@1password.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 068/443] ipvs: skip cport 0 connections in ip_vs_conn_out_get()
Date: Thu, 10 Dec 2026 14:34:31 +0100
Message-ID: <20261210134021.730809646@linuxfoundation.org>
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
[ sashal: adapted the new check to the older loop structure, with different surrounding context lines and indentation in ip_vs_conn_out_get(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/ipvs/ip_vs_conn.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index 1208153ad6dd3..31651dbb0a05b 100644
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



