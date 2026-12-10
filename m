Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910802;
	b=sMI575au/7/sjo3r7kC2eUprVaXjZjD7OwBTBlWCeAaid9M4gOzjrTbAonK3Z0bhyFYj
	 2SGR9HZUzFCZtB4MWDKq29blL7kpdt112PaTlEpRha4BEIDYj7Hll4bXmR9PZK85nQGuD
	 nrj4cM2R5GGOQ2lWk6Ri8ObQ7edJXt0n9BcRy0/rrElAqhdIn+M1dfrbRDx7ed87i4xMK
	 HgM9Sfd2Ye0upFD2TWLQAzKqAJuNJeKrsh9Mmb34eCKhpT2DhlvY99Q8MW1r12xYLai42
	 bRGFpeqE7JjkME7SZZFOm+D4sw9UnlwwM4e3HJedFwBE/ntVYfdgDEmBSr3aCa4I0ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o18JOX3dO3SeRjrHfrmFfeOLHaZi7KT/WewcmmEedGk=;
	b=kIICR8Ba36GrsJD4FHeX30q28ezW7lLDlKORt/Dxpa3/OQlFzdUdE4FlZFR/rOMI+ons
	 dRTMH/2qWLdlNu+OeI0BDwP8tqCXKn546y27/LYS4oPU/kDKwhpjgTMFHpGvLAbEGQvwq
	 vy1YdHXYtzlFETrbVK9Y9c3TzFcZeuU9w+udVujKBN3O++67RdnMcB92FETruReEZk8ql
	 BUGMROSw1FVewkXqw+AWKXBpqFBXkdcP5zQdAvXmWkscpWQLARnWtjb1SuynO/kJp0qhp
	 V7uP0lMUL2sGopXH+0NaU1vn2I8/nKihvETjD7cSSPYlZmuiGdl3aMJftVrmtlITJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z4fxi3O6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62EA606A31A;
	Thu, 10 Dec 2026 13:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z4fxi3O6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029341F0092B;
	Thu, 10 Dec 2026 13:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910801;
	bh=o18JOX3dO3SeRjrHfrmFfeOLHaZi7KT/WewcmmEedGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z4fxi3O6sAI0gIfjYQI0UCuNZmH6DoB/us1uvxRY7rlrMJ9xp7fnNmHkwzaJ4wcHR
	 W9J9lbTY5nronN5u7uFt/jBr63KufUrzq5jK0tRbiVt0+ghEWuyE08G8GW5ynPMoaU
	 KoiLO682oEZzA7IXUfj0JVC9GGt6MS2Sp66PEBKU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+19cbce4cc656ecd4febc@syzkaller.appspotmail.com,
	Aryan Arora <aryanarora.w1@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 203/509] mac802154: Cancel scan work synchronously during hardware teardown
Date: Thu, 10 Dec 2026 14:35:50 +0100
Message-ID: <20261210134028.750651916@linuxfoundation.org>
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

From: Aryan Arora <aryanarora.w1@gmail.com>

[ Upstream commit f89a03c1e1db40791665512cf0262fcae6f52560 ]

Scan cleanup uses cancel_delayed_work(), which does not wait for a
running scan worker. The worker can requeue itself after cancellation,
leaving an active delayed-work timer when the PHY allocation is freed.

Cancel scan work synchronously before destroying the workqueue.

Fixes: 57588c71177f ("mac802154: Handle passive scanning")
Reported-by: syzbot+19cbce4cc656ecd4febc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=19cbce4cc656ecd4febc
Tested-by: syzbot+19cbce4cc656ecd4febc@syzkaller.appspotmail.com
Signed-off-by: Aryan Arora <aryanarora.w1@gmail.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/20261012120934.64632-1-aryanarora.w1@gmail.com
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac802154/main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac802154/main.c b/net/mac802154/main.c
index 8ed6de111f5af..ba6311e98c8b8 100644
--- a/net/mac802154/main.c
+++ b/net/mac802154/main.c
@@ -285,6 +285,8 @@ void ieee802154_unregister_hw(struct ieee802154_hw *hw)
 
 	rtnl_unlock();
 
+	cancel_delayed_work_sync(&local->scan_work);
+
 	destroy_workqueue(local->mac_wq);
 	destroy_workqueue(local->workqueue);
 	wpan_phy_unregister(local->phy);
-- 
2.53.0



