Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440510;
	b=5ECPNGrS2IBArnxH6BZjqZeI3JpXzb2rC0/nqV/uVdLAP3lz8vQTpYEOCumdy61L7WAi
	 8j3ULhvRbWEgvEK5hww8Jfgs5dTNsOMWW47wAfC2xMSTSEpX7TS+FZohZFH3pVr+GuyGF
	 neaZPlVFAi85oxzgTjC6an4uRuRkzyGzX2CLKvU/NQXhhvxR3I6kZSAmR+/+uBqxCD+If
	 PkPZ3+n+6XTfjxVOT4+BoQWogWJmfXNBFJR5yg1IIYLVill7uJvpgKjqUYzjrA4YgQCgT
	 EbI4rHrcPlNV9H5VfvnhudEHeALrfR/lTsiljt5kcKYeNfTNZKFAPicuNhddLGk5b6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AWexVLeT8wzweWlIm5B/ipfxOAxl6sSAWaDlPRF5oks=;
	b=kvEcFAdx9VQm+uDprNdnvUh0cwJdZqCzJ/Q7A3wc0L/CVISLdEBXeuEj+uQAPe3RhLwZ
	 /jPNvkeQHlb8+8RB32XyXO7DkbQCCbQ8rKPi74PJKcfyZdc/TX40VRF//Cjx93678ilHc
	 DEPT/EOaH202gR3OvhlkOk2podIVSCH9BDqcYdOwCJRotJ7w23LOzabFn9QjBfZ7/62Rv
	 ZB27WsDtgf8yvWZA79nWm0gaUpnClP/1jc4wwelPlyuFLj5z7Ub9K9hb19n3KzHhS1VLr
	 qcBlK2cPjdN8khzE3eITVytrYuXlMiTR3oyqPfJgEzVdj2QBHBG+X3DunbVo9YwTQQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zusasxXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C712606A326;
	Wed, 16 Dec 2026 17:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zusasxXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D20C61F01566;
	Wed, 16 Dec 2026 17:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440510;
	bh=AWexVLeT8wzweWlIm5B/ipfxOAxl6sSAWaDlPRF5oks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zusasxXaQvVn8JZs4QyZbYV58v4zxEEPW3dKYdyDO0zJ8zswXT96n4XyHVn1HOyxZ
	 eXcwU+TYYwWY3l8ZgKC/DCIjx4xXd71XsIcM8+LnUroEZwFr2OuL7TDhKSzBY4eJ6C
	 KnbGIRpuNlygxvh1aZbi26f6WvGAPfO96A3ijVXo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+c38f93f387ac25eabf68@syzkaller.appspotmail.com,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 093/747] wifi: mac80211: use owner vif for AP VLAN station TXQs
Date: Wed, 16 Dec 2026 15:42:43 +0100
Message-ID: <20261216145308.186932100@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 9570738898ff0..8d9f9927c815b 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1557,6 +1557,13 @@ void ieee80211_txq_init(struct ieee80211_sub_if_data *sdata,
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
 		sdata->vif.txq = &txqi->txq;
-- 
2.53.0



