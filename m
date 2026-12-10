Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914410;
	b=m5mSYRpVhKMeYsBTP8Mmwx+uhCKGq7n0y7A1FlHrIVq/7j/yE7THY1So4PqzTrCWskZz
	 6ZtkRMouJYo2oofCwGqlNgm0Z5H3bsvwic1bYAicLV77LLqjlH5TMkXGCj3y8jaQdswea
	 3jC7VpNDEzVoLYZ6jHe3fdNQz7tlbwuRGEqdDXUU2+5yyGfUVT7tDGVpZhEG7Y6BgEnBG
	 srppjU1RGwlm6jqTg7oTlRGG93EsLnqs5NT+sqSZaco5QwXq0n2/7Q6x4ixzaTu2d8j72
	 r+GF+RlPDo80L4kvFR+YFAlaQ0Bh/pQ4T0iq0iMlYY8TuXM93pIPQds+doLGpdCRMXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hZuiSQvo6kuI5t9Ot2tVX/g4eIVTOPvj6fpK7jZhpCE=;
	b=JezACDQch+5rpdJZlaEfVgq+6j4P+i2qquIvrVc49bcvlTMEfncHvdqSlTAFEyvw0wOT
	 7BMQFwBwMWivA+8dSWKauPmygLRO+hcYwe7aGi1TlxqgNRZYvyVezsAW2OA9GSSpRbwaN
	 c/QUDmlvHXiWttmIhO59E+4pIrEUWjsdd02WceQBrcMlbmZVhI+YMRNjofld+XoTqnAE7
	 27mxO+m2SVtNEAtwtAEt+0feYapyXwiJLcLRmssBO7QmcT0xv2rlIA9kTQyLSdloLshf/
	 05ejKYt7Mt9n3cTJP37PM5Dbd1O8HtSjDc9gkCa3BxLEuC4mcxsV9MfC95GzvX0WjCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bIDhU9Lg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4755606A31A;
	Thu, 10 Dec 2026 14:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bIDhU9Lg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E415E1F0092B;
	Thu, 10 Dec 2026 14:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914410;
	bh=hZuiSQvo6kuI5t9Ot2tVX/g4eIVTOPvj6fpK7jZhpCE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bIDhU9LgpMrHX+QwroPC6WZ77y+GsSvW+GB2pDfClo4mDLf+SgxqQ7ccONHvECmWr
	 jA8+emvS443xmx2KZMbWV0CiGd0p1JVM7tw3142nwDYrpr8UPWj9ndqC/1MWOvsg8W
	 afY1CPM0gbg27wMPKXMPoWXymBej4VT0t7kdxx8A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ma Xinmeng <1564938642@qq.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 257/592] netfilter: nf_tables: only disable tables on a dormant transition
Date: Thu, 10 Dec 2026 14:35:28 +0100
Message-ID: <20261210134039.016871168@linuxfoundation.org>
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

From: Ma Xinmeng <1564938642@qq.com>

[ Upstream commit ee5c04c7d9d5cefd08ca7eb6e9bf434fecf44f92 ]

nf_tables_commit() calls nf_tables_table_disable() for every NEWTABLE
transaction that has NFT_TABLE_F_DORMANT set and __NFT_TABLE_F_UPDATE.
Since table adoption introduced __NFT_TABLE_F_WAS_ORPHAN, UPDATE no
longer implies a dormant state change: re-owning an already dormant
PERSIST orphan sets UPDATE because of the adoption, even though the
table never left the dormant state. The commit then clears DORMANT,
walks the basechains, and unregisters a hook that was never registered,
which triggers WARN_ONCE("hook not found") in __nf_unregister_net_hook().

Note that NAT hook refcount corruption is also possible along with
WARN_ON(users == 0) since NAT hook unregistration follows a different
path.

Use __NFT_TABLE_F_WAS_AWAKEN, which records an awake-to-dormant
transition, instead of the current DORMANT flag. This skips the disable
for an already dormant adopted table while preserving the genuine
awake-to-dormant path.

Fixes: 31bf508be656 ("netfilter: nf_tables: Implement table adoption support")
Signed-off-by: Ma Xinmeng <1564938642@qq.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/nf_tables_api.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/netfilter/nf_tables_api.c b/net/netfilter/nf_tables_api.c
index 7553ebdced1d8..37be1249c6005 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -10472,7 +10472,7 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 					nft_trans_destroy(trans);
 					break;
 				}
-				if (table->flags & NFT_TABLE_F_DORMANT)
+				if (table->flags & __NFT_TABLE_F_WAS_AWAKEN)
 					nf_tables_table_disable(net, table);
 
 				table->flags &= ~__NFT_TABLE_F_UPDATE;
-- 
2.53.0



