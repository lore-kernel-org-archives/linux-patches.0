Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912251;
	b=YFCCkQtwkidGGayuwf+wkq/BmHMhB9my7xcxRAyv4HjIduEwJIQb6M5M9nVHc4q78DT+
	 lfHQiKJi5eAtTUY11iPkS2RftYYmbJuMZeYHZfH7rYNwjiD/hxh6C+pnFo6P3a1d3U2aL
	 tx8NTGlDLity0pI4xDpRs2uR2VtrOwk44RoD4VYbI0qk5aZrFmJvGxACqYL6SUysOgs4A
	 fvGuyB7uNZlLKfDZfQPZifVtJphWN1xlJnmx88owAmQAEL2M3aEv1NhxbY2QnJ9zQg+Pu
	 X80ZOVu9qUVAFeB9t+ltDhPLQC/FlX6SHVs8lSpUkPmQAE5loYDFakCWxiIthx2wm7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ijD8VdUMu44yvonRPjDe/3SLM5Sn9bqnFb8Uee5CcxU=;
	b=4HXYcotZbVN+VSA14hsUFfWHVv7JWWKL2gI3XqM75grPid7qSiOJr0+yjBSIkYfDytS4
	 BxK/R2ZZcNanCan7e5a1TudaeF20pnAXt6u0ntdOAxo8oywUCML+hecOgMDQXx9XAP9KO
	 kOeUa2j9tnJ5W21a8BkwRzwVSCCiwoXc3RWqJD61l3xXnbwOPBvIVAnLrgAARSE827kpb
	 L2eG08phPgAHBBDPStrOQzK5hlZ8Zl41xZI+PKmsNOl/AV5fVvnvhvKaw5ICLB9u9QOSa
	 V3oyhJraZdoaWc4flV3EzXsAy4cYSj//DlCC+1hkYVLxBZmAMBbYbWB/GHy7iL1Ll6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KTY4pdsZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F68606A325;
	Thu, 10 Dec 2026 14:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KTY4pdsZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CBC41F0092B;
	Thu, 10 Dec 2026 14:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912251;
	bh=ijD8VdUMu44yvonRPjDe/3SLM5Sn9bqnFb8Uee5CcxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KTY4pdsZXlPviLsPAbHewSTCQabvSwRqVi6YNzrgMnO7x/svCGLI/r7qolqepD1c2
	 fL8cLWPnFNHt4TkXdj1x6MRYhoIkApRLy2tJ7XJN0+6knkV9kRhiTiMSdAkQG8DPV2
	 Qa2UH6wN5kjgnoi1ODlOIJFAzLgZDIiTOxpKDciw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ma Xinmeng <1564938642@qq.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 248/588] netfilter: nf_tables: only disable tables on a dormant transition
Date: Thu, 10 Dec 2026 14:35:20 +0100
Message-ID: <20261210134038.459752879@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index a248dc75c5a0a..ae02d2591c5cf 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -10983,7 +10983,7 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 					nft_trans_destroy(trans);
 					break;
 				}
-				if (table->flags & NFT_TABLE_F_DORMANT)
+				if (table->flags & __NFT_TABLE_F_WAS_AWAKEN)
 					nf_tables_table_disable(net, table);
 
 				table->flags &= ~__NFT_TABLE_F_UPDATE;
-- 
2.53.0



