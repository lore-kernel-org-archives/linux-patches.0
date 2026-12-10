Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912200;
	b=C9C58plOZkKiOy7Hb/HhBGz+Stzpi8hWTwbYE4yJo/snByTkM1S4wH+D3WgbJz+ozNSi
	 rM9OVegT4rPquwP+5q4/SSmg5AFDnxMazDCifAuQXkKVouGeQw+5QMyQFaTfOUmNP5Jh3
	 fxslqwnUhl9vxqeFbLeSknPOUVGZkUn+JEQa1mkRmd871AuPuz8iIjpuUfh7sxgeIWZJ2
	 ZA88rYJoUvTBcuJzosZjqjjJDqFJW8U367i4BPrgpGXPAZcogJ0vKkKcxmlEdDKB3ix45
	 MMTMxhcmguew7zdldAUpxlH1si1Pyoof7ytP/QcZnS5jMMZ/+tdporbsbjtKTnk1tOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2YekNsNu2B2fBosDtxzN9kbdl1HtX9K3j6E9uVjZOI4=;
	b=F4kBfJm5Vj5V92LxGu2la8U2itEarGi/uHi3l8HNRZwWwY4/G0Tao2xyJL9ZwfaDD9xv
	 kuBG65wWfKUHHXmj7Tze4ynyhMxgxPSe5w+OXV4hXZDNgo8pdbHISRNZ0jqpimdpdFyB6
	 7D+z5nuZ3ecu/HNkipqjTD6HLvKlyLwO1b+6l4thJMhY6UfCekZdBhpLtv6R+X7LvsuNX
	 upp59NzVN76evn1juofT5wZVIkngWQIMs7Z7jNyiwn/m4EJj411M4+y85KcLuHJ2oiIEO
	 YYwJhpjPhwCtwpMSrDPr1C1u668OKwMmvgkP+jleAdSc402YmqWSTD4bhWmb1z5wB/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GdrFLCdy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1384606A31D;
	Thu, 10 Dec 2026 14:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GdrFLCdy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DE71F00936;
	Thu, 10 Dec 2026 14:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912200;
	bh=2YekNsNu2B2fBosDtxzN9kbdl1HtX9K3j6E9uVjZOI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GdrFLCdydsZ0/iK0iSRtzYm7gqrhxur0rA9YEiP+ndR9ZO2+Au8Wr52Juq78jsct1
	 RFmt8xLGAegq8EMCZEp0bcAOGKHOtdEuwTYHTN3LAFy7hNs4w/FaCUFTpbYvBfHfQK
	 vU1vBSycth2lEZmCHDZDulgolqvR/AVfgPvLphIk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+19cbce4cc656ecd4febc@syzkaller.appspotmail.com,
	Aryan Arora <aryanarora.w1@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 191/588] mac802154: Cancel scan work synchronously during hardware teardown
Date: Thu, 10 Dec 2026 14:34:23 +0100
Message-ID: <20261210134037.032036749@linuxfoundation.org>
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



