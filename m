Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432944;
	b=j6aTVXQiAVpNxgqGmUQscqPah00q97pCUg7HNEfSGgj+VNkFodtUKSvsGWfheIxzRwnY
	 IJ4NexCFgPebxZpIiVvwXrneVJ0idibLGFIvduah8pt7UOZdIQZr7woyTQbXoy0GK6+KP
	 RTXlL2wKomVhH7A75WstfVTTiDyJOu51KIg4aE7ZxWSCw3S1NM894eCkku89CBIM6NWUx
	 bYOY1wO+rarg/SD30mj5j81XUBlE5SXWdXNt/D6oZDKuI8nSIm14ECHgXj0JMxbAzFf2E
	 QCqErIrUE1Em6IKdhtZhGElWB5dUbfznRaxc3JvGqhEKfvD8BW6L5LgS0SaeVZi245w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432944;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=amIeySelfaK8AygqlFGhkKRPf2JSelfhjVq73j4ozZ0=;
	b=LG8JUKWUXtX0RFXqBc/6hBLYNnbmU2ELg7V4/T8clItX9ykQd5cjpJ7g5JSdjLaLs4V9
	 ufB/gDL7pMoBpwQuCNJQCEIX7w+g5p7empusQkI5SwaBSMVOVDBzZgl9ukjeBmptwq8Kq
	 dDl9SgN8oLrMCYwQKiDtclkiY2VptnRnR4ALW6dw1U2pAfU7CRwcss2ABZA/SulNIYFSn
	 ePzHzzg5PMoOH4B869tKBZ84m/koPxm2xez1YKKkImyhye0dzPfMg9pogjTPrNw6nhfUQ
	 C7RhkoIdHGbrH4MI1MUk2i1jbD4Q/GLbswC9G2RL7u/a2Bm+GZ/wCE5Abbf3OJDh61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pqp556It;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80292606A31D;
	Wed, 16 Dec 2026 14:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pqp556It
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D023A1F00936;
	Wed, 16 Dec 2026 14:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432944;
	bh=amIeySelfaK8AygqlFGhkKRPf2JSelfhjVq73j4ozZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pqp556ItUhVx5Lr3HBfjfl0d0R6mWPtlOAgKVY+PFptzZmTzXmNACcsd9ASuCejyz
	 TSsKwkPyAnOhZ3gBCD/7wlWVjivaN9KY8MXDPzxY3KXfxcdoO9g6pMHawJt8G+bxIv
	 RuG0hL2I0YFjB/bU4UZ/8jwTWJ1MSJNzON9Om7sA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+c38f93f387ac25eabf68@syzkaller.appspotmail.com,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0029/1124] wifi: mac80211: use owner vif for AP VLAN station TXQs
Date: Wed, 16 Dec 2026 15:36:10 +0100
Message-ID: <20261216145343.430823765@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Eduard Zateev <hackerowskiy@gmail.com>

[ Upstream commit 6acf038efc458eb1e70c5e9c00b71326b4ca52aa ]

AP VLAN interfaces are not added to the driver, so their station TXQs
must wake the queue through the owning AP interface.  Keep the AP VLAN
interface in skb control data for key selection, but associate its
station TXQ with the driver-facing AP vif.

This avoids calling drv_wake_tx_queue() with an AP VLAN vif that has no
IEEE80211_SDATA_IN_DRIVER flag.

Fixes: e937b8da5a59 ("mac80211: Add TXQ scheduling API")
Reported-by: syzbot+c38f93f387ac25eabf68@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=c38f93f387ac25eabf68
Signed-off-by: Eduard Zateev <hackerowskiy@gmail.com>
Link: https://patch.msgid.link/20261026095414.149334-1-hackerowskiy@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/tx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 3b4e6e1bed172..5854979be1958 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1573,6 +1573,13 @@ void ieee80211_txq_init(struct ieee80211_sub_if_data *sdata,
 	INIT_LIST_HEAD(&txqi->schedule_order);
 
 	txqi->txq.vif = &sdata->vif;
+	if (sta && sdata->vif.type == NL80211_IFTYPE_AP_VLAN) {
+		struct ieee80211_sub_if_data *ap;
+
+		ap = container_of(sdata->bss,
+				  struct ieee80211_sub_if_data, u.ap);
+		txqi->txq.vif = &ap->vif;
+	}
 
 	if (!sta) {
 		txqi->txq.tid = tid;
-- 
2.53.0



