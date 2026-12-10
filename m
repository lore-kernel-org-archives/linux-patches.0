Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910898;
	b=b2E4jsRm6nVys4ivtngLAfVTdJEA3luxQPdBELIHnl+xkvh4Ynf8DrzFdyoizWP+sIyy
	 LX0MiZc2tmzRg+9prLgZUJknIyab2F2lmEZm2HIMMHs8zwHSvWXXdcZN5dAO74I4KOttL
	 953d10wT2e9YL9pqbMGWOxtvPwGJ5cHupFeIg2wHVDGNQ6Ja9suPsizm/fuhtW/DLKC56
	 O85yWaOajh2/wXADWhNFxGZ2/qDcvhq9qbgQwT3tSNJeK6AOmG06rPjolt9eMHRmJ9TJ9
	 tvL53UcelFtDfSVVbMDNiUJpJ6K8MF4WBtvLA7yLTix+VZ/8NJwgfBf6Se6AmrVVOGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E4r5c1ZOOdwxxFQ4SI0N3TJzol/vqtaLieXxdwhV7hE=;
	b=npjh0lpa7zC3mwmRz45xT3Mb0mupTq0wSfkutFoRSa+psDYH5EfB/R6pGZZCqrzf/LQM
	 M98cjIyoot8vR4L58BmhbU7s/l81vdhuQWI9vd1fHA35IUP+YwqrN3SzA+qHd0LeE5tBM
	 9uOaCvuc6MSCmhVHWvlPUR4SDPD/v8HM+GBInemyfdI/bguVGXPSs+SppP3Jeep+LYfMc
	 fvVgF0eeqsMeEFRo3EnVY1tu1gLo1SoZ+tHNwn0SGdXfQ/F+0x7hWTpBincbZ317AuEhB
	 HDNBLdJaulE4Qlp/lmgjc0JjxbxeN6xvpKNOCcMgQCRGsF2Z4Nscd/k3pht8ElzV6sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a0GF5cc+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0469606A31A;
	Thu, 10 Dec 2026 13:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a0GF5cc+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5831F00A04;
	Thu, 10 Dec 2026 13:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910898;
	bh=E4r5c1ZOOdwxxFQ4SI0N3TJzol/vqtaLieXxdwhV7hE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a0GF5cc+qCngfEjW76Hjc5XoxnUXC1sPbwSbrv7TKSAx/tD5zPjZLkBDFKkc7i5dw
	 8IAEfeeLggxc5ExPt5zw88hTDGUvpHoKrvh9UQPeac2LsO5SseBN88EYfv3f9OPGa1
	 AhKIoA23DApT8hbaT3mCoNX3jjdXw216fmFjifl8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ma Xinmeng <1564938642@qq.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 275/509] netfilter: nf_tables: only disable tables on a dormant transition
Date: Thu, 10 Dec 2026 14:37:02 +0100
Message-ID: <20261210134030.641028296@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 1322f37b96359..fd62d020ba456 100644
--- a/net/netfilter/nf_tables_api.c
+++ b/net/netfilter/nf_tables_api.c
@@ -11044,7 +11044,7 @@ static int nf_tables_commit(struct net *net, struct sk_buff *skb)
 					nft_trans_destroy(trans);
 					break;
 				}
-				if (table->flags & NFT_TABLE_F_DORMANT)
+				if (table->flags & __NFT_TABLE_F_WAS_AWAKEN)
 					nf_tables_table_disable(net, table);
 
 				table->flags &= ~__NFT_TABLE_F_UPDATE;
-- 
2.53.0



