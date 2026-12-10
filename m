Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915850;
	b=1OnM6xFeEdpp/jrPpb0ivNEJF6g23HVO18ZBDweV3z3eE9GUrX1JDQhjDCPx2j432PXC
	 HR5T4kwmIjbVJARc2uvUurundOGgDaAp1Vq/ac7j2k8hSbPY4CMZE/aqT//Qs9aWoWr8E
	 5gw5hWhT076V6vhuJJdyigTA7Zgz/BR8gbUL3riYnXq+9HhcHgvsu2thHszSzF5AkV8MQ
	 9WqMQfWR7dSm9y/bFkaLwz+jJ9SQTTdx2mO/fGaZdN+XCau+FTF8UkSQ507IX+XLwOGSx
	 0tttSdgTsTuSuDMWQxHIC/axwjV/tQIzD+TqZDcEdKrB1nXyXlLqhqi+7DA8ZvRQ0qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UBlh4OeWId2dV8h3qcKWa1FnAUV9Qlh/c0frTJtpqK8=;
	b=D+37A8kWSS2Vkxve7kVLHEyfhcEVW0XAJ6EhENk4wsnGDrzksQd0mw4MDioG3M2f/rZJ
	 pNXaSoKX/CTLYJ/2y4ovX4jX9aa4WegAGttyNlLEV6GKw3SfMQDUZpBEacz/ZcDneIqPf
	 cSVI2tvndE0Q14IfTy4l/tllZVTSR0nREdCQf2gv28zIcymKivxL448lwnqDykTtEYXm3
	 LasAEMq2sn+WkBh6n7zcPxjT82mdoRI4D0Q40zcsF/okqog2Z/Vgnd6IezDpSpUnFSHLA
	 +fpmSHZKESORkGHnOkp4LxsxNVDrNghUZAVdovs0PXHfY7cI9aCZ0L8WFV7TZa2TB5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KLKSE7Fm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7301606A68D;
	Thu, 10 Dec 2026 15:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KLKSE7Fm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45FE1F0092B;
	Thu, 10 Dec 2026 15:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915850;
	bh=UBlh4OeWId2dV8h3qcKWa1FnAUV9Qlh/c0frTJtpqK8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KLKSE7FmkjovoYntqVh6lgW6yg+nS7RRoK0Jh86M2qN92wA148LG69/MN6kTVVc2O
	 44RIRz6XO7LW+cLja6qVnQWjLOCUixtplwiCjfBz218q2EMrirXo+W4sKgUhmle06B
	 A4PVdGSRNXNXFKl+mYUAYOkS1j2KxpISfWEWtMio=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+19cbce4cc656ecd4febc@syzkaller.appspotmail.com,
	Aryan Arora <aryanarora.w1@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 175/502] mac802154: Cancel scan work synchronously during hardware teardown
Date: Thu, 10 Dec 2026 14:35:23 +0100
Message-ID: <20261210134027.841671091@linuxfoundation.org>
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
index 357ceb5f9ccd0..6fb2fd4d3aea6 100644
--- a/net/mac802154/main.c
+++ b/net/mac802154/main.c
@@ -282,6 +282,8 @@ void ieee802154_unregister_hw(struct ieee802154_hw *hw)
 
 	rtnl_unlock();
 
+	cancel_delayed_work_sync(&local->scan_work);
+
 	destroy_workqueue(local->mac_wq);
 	destroy_workqueue(local->workqueue);
 	wpan_phy_unregister(local->phy);
-- 
2.53.0



