Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436842;
	b=PrcpXabn3zZvgljIBer2+BvQ3ta++gKn6bafyEa6nKPbqDZJKEe5NJS2MG443huEkyo4
	 8nAR24J7EM/kGdFXmPwkWlMMkaZqJsYVUbXf6gHl/aM3GOgDo+6nUyNxbGoOH9ijRJpsI
	 YSn3lCYTvq4zibPHcaxipuQmqRUShGaXK2K4BElmLbkA2KhlNOi646Kw2dpEkeFLZGVBS
	 MsNrNbsRkH/yZ59+TnmJu7/xRxXXa41bPo01Ey1c0SIhGPydsaFFqf6UegwKyjnDVgESa
	 6dIdlqC1mS6yaOz8er2xdO4m7dqTmldBkkZFMcnyU493sks8SS2R6KAHs+6eIpQxOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=or9bKvkVN73CCpFrMg532EG2W1uutOfra6oPiqvxMO0=;
	b=jCa7KPDdWH2387/YxgV0fNd9QZtBcE4vlshWrUB5BuDA5de8yFF6KWs8WKUENfhNmEuo
	 ck0MJd+YBBeTY0HkjNYVUoK5OgvGNHKEZxGgwJcqs0vp2Qdi3KGPwyTp95RuTTzqo76Pj
	 JXKWpEL4QDEKAAfU02TFSlFYoIydYzT4bLPr/KuYpiRthzN5jHh82YSVv5I6NLA7waW5k
	 XkbvD1lBMmZF7Bii7/h0fK1FdH33vpKVEGm9RFBj5EH+xZ3WRYwXOKg3l6oQ5VSZ8c+Gs
	 NfXZf6wJmuTmy1MuW1QKYF3OJYG0c/QDh2DukbL3AialUaGaNDNPpqO8CnOcIbYWNsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bed/QPxF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67105606A31D;
	Wed, 16 Dec 2026 16:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bed/QPxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB09A1F01565;
	Wed, 16 Dec 2026 16:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436842;
	bh=or9bKvkVN73CCpFrMg532EG2W1uutOfra6oPiqvxMO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bed/QPxFwDGH3Wui/uRwiBCSdftIVEeNES6LTLOt3cRb7IQETcDKqgwJlu1B3lYVl
	 OYwlNJCx9LW6bXEb5107Ts6hV/gpNpR+JEURRxem90lCOtjGhQAhGMT4Z69hG3nJsB
	 fr3fQPFwmBmgJ5z+a4KZJr63SlttCvsALshra3ZA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 060/986] wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
Date: Wed, 16 Dec 2026 15:38:39 +0100
Message-ID: <20261216145331.042402068@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit a0f515842cdc5fd690b6251ac3a7adf5f79f335a ]

When the associated BSS moves to a new channel,
cfg80211_update_assoc_bss_entry() gives the IEs of a matching entry on
that channel (new) to the associated BSS and unlinks new. If new is the
beacon entry of a hidden SSID group, __cfg80211_unlink_bss() refuses
while the group has probe response entries, so the WARN_ON() fires and
new stays on the list. The probe response entries keep sharing the
beacon IEs that now belong to the associated BSS, and read them after
that BSS is freed:

  BUG: KASAN: slab-use-after-free in nl80211_send_bss.constprop.0 (net/wireless/nl80211.c:12959)
  Read of size 1 at addr ff1100001428e61c by task test/115
  Call Trace:
   nl80211_send_bss.constprop.0 (net/wireless/nl80211.c:12959)
   nl80211_dump_scan (net/wireless/nl80211.c:13105)
   genl_dumpit (net/netlink/genetlink.c:1026)
   netlink_dump (net/netlink/af_netlink.c:2360)

Unlink the probe response entries of new before new itself, and clear
their beacon IEs, which they no longer share with any entry.

Fixes: 0afd425b1b64 ("cfg80211: fix duplicated scan entries after channel switch")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/179538424838.2896923.3237950934209281172@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/wireless/scan.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/wireless/scan.c b/net/wireless/scan.c
index 9aaa9808004ad..8c70592151281 100644
--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -3474,7 +3474,7 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
 	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
 	struct cfg80211_internal_bss *cbss = wdev->links[link_id].client.current_bss;
 	struct cfg80211_internal_bss *new = NULL;
-	struct cfg80211_internal_bss *bss;
+	struct cfg80211_internal_bss *bss, *next;
 	struct cfg80211_bss *nontrans_bss;
 	struct cfg80211_bss *tmp;
 
@@ -3517,6 +3517,15 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
 				rdev->bss_generation++;
 		}
 
+		if (!new->pub.hidden_beacon_bss) {
+			list_for_each_entry_safe(bss, next, &new->hidden_list,
+						 hidden_list) {
+				RCU_INIT_POINTER(bss->pub.beacon_ies, NULL);
+				if (__cfg80211_unlink_bss(rdev, bss))
+					rdev->bss_generation++;
+			}
+		}
+
 		WARN_ON(atomic_read(&new->hold));
 		if (!WARN_ON(!__cfg80211_unlink_bss(rdev, new)))
 			rdev->bss_generation++;
-- 
2.53.0



