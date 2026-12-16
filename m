Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443417;
	b=KgYlTxCygnHzFvvRJ64pl4FXiprzDsHWg2gRjvNepOWcKRiOTrQ7pD1RKiVHmoTwVHCo
	 m7nvK8YLkXk2zvoPGdmNoZRPLj8+u28MS2OtyHJO7E1OWoFbEFbzGe+hc6YT7jEctvDek
	 gbRtY8L8f/Z6FzAwxNKxrGJ+ZsSgnVO4PTYjKXRqg3GXT1+UfwypV5JaNtpJFyeAWVdwt
	 x+Wv1Jf6CsPcMgMcHowjKuGzrgFE5cxoyW43icHX3yX+nDgsJukf+61gbmc17ATlZFMMG
	 F0X8SEjl2Lsm9DtdvC43YPbo9yCgHeS76j2QtQQSexW6FSFq4twnOIWCCfKUVj3Ch0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6F276bRnjF+ZBDrqCISlDNI+ad8jefHdvt2HZ3jECus=;
	b=LgjKew4sC1UmUvMceYjRKMuOgfBA9uAyaWGG8w7/BHrwkUf9RNlANws3yiyHeUYdcdNl
	 EN9fvFJB12AiH//HA4KiIdJGQKLiqtS0LJYzHJM1wRMN7iHtQU32IyO4fo/cOwIiVtBRT
	 XxFoFNpusr6F31y5M0+d0m2oPtkVpZTrJJD3toy+7YT0Bl0ntkz7Y7FqpcCsanQSJIZd0
	 gkhseihU+4fwdNsXsdVzncOQS3w0XY0lEIiIwBdkSJQ4oHBgQD5HXPLsD9IndMyDUHGsj
	 DSTb9WH0/Qm1Z866blDdrRjAKz9SK6/pgnL+at9s47TGVCFFeJQgr2WbGYDY9vtpOUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tE9DVzP+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D9B606A31D;
	Wed, 16 Dec 2026 17:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tE9DVzP+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2AA1F01562;
	Wed, 16 Dec 2026 17:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443416;
	bh=6F276bRnjF+ZBDrqCISlDNI+ad8jefHdvt2HZ3jECus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tE9DVzP+pCGer33ooYxtyJzdcAUhEvsK5Jke/q9i1EkwuGyK0XbhRL5b5uwqOyZN6
	 Nci1tm4/Qo/zGv35BET9a2OoGp/e9x5ARb6ClA52TlfbNGxrNz018DfE43LrrDM8gM
	 iUkwf9M8HzJqQLrTGXMMRIZvSOHtXPhL1tbyOdHo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 379/631] ieee802154: keep the original error after a netns rollback
Date: Wed, 16 Dec 2026 15:49:15 +0100
Message-ID: <20261216145304.118620923@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Andrey Misiurov <amisiurov@cloudlinux.com>

[ Upstream commit 006dfe9c1d686698e76c72872dac22d3962a9ece ]

cfg802154_switch_netns() moves all of a phy's netdevs into a new netns. If
one move fails, it jumps to the errout label and moves the already-moved
netdevs back to the old netns.

That rollback loop overwrites the same 'err' variable with the result of
each move-back. The move-backs succeed, so 'err' ends up 0 and the function
returns 0 -- success -- even though nothing moved and the phy stayed in the
old netns. nl802154_wpan_phy_netns() then tells userspace the move worked.

Give the rollback loop its own 'err' so the original error survives and is
returned.

Fixes: 66e5c2672cd1 ("ieee802154: add netns support")
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/20261120065750.3274661-1-amisiurov@cloudlinux.com
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
[ sashal: Adjusted indentation to match the rollback loop nested inside if (err). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ieee802154/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ieee802154/core.c b/net/ieee802154/core.c
index 73744459e5e08..c2d301c1f72ad 100644
--- a/net/ieee802154/core.c
+++ b/net/ieee802154/core.c
@@ -223,6 +223,8 @@ int cfg802154_switch_netns(struct cfg802154_registered_device *rdev,
 		list_for_each_entry_continue_reverse(wpan_dev,
 						     &rdev->wpan_dev_list,
 						     list) {
+			int err;
+
 			if (!wpan_dev->netdev)
 				continue;
 			wpan_dev->netdev->features &= ~NETIF_F_NETNS_LOCAL;
-- 
2.53.0



