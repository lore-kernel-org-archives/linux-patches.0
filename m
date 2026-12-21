Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869131;
	b=4/qfna2J+yq8npzgVZLV0QJ6ZEg84SON14WV+ZSfP2QEC2HV2pJ+85J/2MqT2n/XdzHX
	 AeuDYysAy5ia76mLiiN6pOkKVn9zmsv00IeFYTmYhLyY6iwCprrR/KC9gs4iotJmwQg1c
	 y55wTsKCAiDQZmm+P16yMk42hVG02hSc1y2raPX+E91Thjy6NzV2ngAeThJmCRUTrfol9
	 yAX6G969KaLZ3bacdFReozBC7hqwJD6aqU9avcXpLXgW85kBOZzNVSzfl4YWjQ2Q4kGip
	 cJYlaUbkkwzUFs4eNQrP7YPLll+bEy8ItFFaBVpMAtjZ9VETqsYq3Ju+HPEM5P79lCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=64b22Kulgbmlcn36K1Yg7rtE9lAA8mFbarp/0FeCfTA=;
	b=RsT4u7zyYk980C7H6nUNzkWa2BEeElH3q6UrfEfhqAsA/dhX0jllRPUNBocH7jAs9uDt
	 a50CjV/pRH77zDuJzi75TRlkfcpsLWAg6N6XhW6H+JRau8IyLX4YMClvtvuLpNJP4QoOQ
	 cLzNz0LBdksKbLR0gW+zJDtzTcr6s4QzQgBkwH6dyu21uSy7msuGnPj2GUp/MBHocY2dN
	 sqI6msh+UlayQo/3Vjakv9Qd1rMXuoZQWPQdZY/TSrqw9YGnJXzul0by326MRxOuo1K6G
	 3Arwo9x/CSH/vQV0rbvdUCNWlLFxa59GuJWLX5pLXaa6zX03NaTnp5wxK0p7QzjUuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rOx41wqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914AA606A31A;
	Mon, 21 Dec 2026 16:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rOx41wqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0AE01F000D9;
	Mon, 21 Dec 2026 16:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869131;
	bh=64b22Kulgbmlcn36K1Yg7rtE9lAA8mFbarp/0FeCfTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rOx41wqrevoBTgbcJWiimW+eR1qyShZ6BecxjW/PfWBX1sfdtBS3tQj8ij9xM6tEu
	 1ar2SKim1e/cuaEQgRBfr9ZSyzLa6PK0LvcSMcxII/e35BI9IgDyknfe09M0OIxbZL
	 htCZwfsQAWNZG9hzboi0KOoUb21Y1rlIfsLAvRzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zijie Zhao <zzjas98@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 267/359] crypto: nx - Fix double of_node_put() in find_nx_device_tree()
Date: Mon, 21 Dec 2026 16:52:47 +0100
Message-ID: <20261221155112.251020864@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Zijie Zhao <zzjas98@gmail.com>

[ Upstream commit 703737c39ee5d84dd9ba67d3f617bed948be2d1f ]

nx_powernv_probe_vas() walks the children of an NX node with
for_each_child_of_node_scoped() and passes each child to
find_nx_device_tree(). When the child is a matching NX FIFO node and
vas_cfg_coproc_info() fails, find_nx_device_tree() drops the child
reference with of_node_put(). The caller then returns the error, and
the scoped iterator drops the same reference again when it goes out of
scope.

The helper never took a reference of its own, so the put there is
wrong. It was correct when the caller just returned, but
commit 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
added a second put in the caller's error path, which
commit f7738c07b5fe ("crypto: nx - Simplify with scoped for each OF
child loop") later turned into the scoped iterator cleanup.

With CONFIG_OF_DYNAMIC the node refcount is decremented once too often
when NX VAS configuration fails at init, which can make
of_node_release() complain about a bad of_node_put() on a node that is
still in the tree.

Remove the put from find_nx_device_tree() and leave the reference to
the iterator that owns it.

Jonathan Cameron pointed out this double put in 2024 while reviewing an
earlier conversion of this loop to the scoped iterator, but no fix
followed.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: 1406f0f34402 ("crypto: nx - add missing call to of_node_put()")
Link: https://lore.kernel.org/all/20240204210804.0febf2fc@jic23-huawei/
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/crypto/nx/nx-common-powernv.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/crypto/nx/nx-common-powernv.c b/drivers/crypto/nx/nx-common-powernv.c
index d6185740ff937..92995af3ff29c 100644
--- a/drivers/crypto/nx/nx-common-powernv.c
+++ b/drivers/crypto/nx/nx-common-powernv.c
@@ -895,11 +895,8 @@ static int __init find_nx_device_tree(struct device_node *dn, int chip_id,
 {
 	int ret = 0;
 
-	if (of_device_is_compatible(dn, devname)) {
+	if (of_device_is_compatible(dn, devname))
 		ret  = vas_cfg_coproc_info(dn, chip_id, vasid, type, ct);
-		if (ret)
-			of_node_put(dn);
-	}
 
 	return ret;
 }
-- 
2.53.0



