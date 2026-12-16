Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433077;
	b=WiVi/j6y06DZH1rOLO31oDa7Uf32I+lD9KoV7Ttl7GImeUFXPO/ssjKDHvdXQC9NWzWC
	 nihlqaCy1B4Cko8r04UXcDGWP49Bjq0JesQUKPSFEv6ILWEu0D9lQn4Ri/Sod1Ipk/cMU
	 RKuZCop3tLiy7S4jEWv+D7OD4IHF/keDpyUbbf9R5qDNRht6syo/qQPeJjjqr1wYxsOvc
	 rd5a4h92eLifPthLdf8Unw6nRD5ItQNhdRrohYp6EzajTM5bZC60HktES7uQZEVaBg61h
	 Ry2ZwloDw0FoSYx6pgTqxLn+Ej0GRG6kIT5/6v1TpHaklyX/2KFnbweXOYJfjteEWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WpTz0d5sz3BKn52kgbVXAUCwnOX2Q/HVl3nXPq9OlIM=;
	b=bmtyHkBIUVssEZi2HysbYyzjlqlnl1WUCHHGuK5iUQJ35jDgoJ/bs7Gr9eY00SjJingp
	 j3yLefFw/JSfzwNR64JD7Nlzoz1sutuClABCEtI4cYtYHLw2fJ/TKNj2d9hqZ7jMwV7F+
	 Ohi/YB7s3Qo6+BmnwY6y9Z9N/ojNlcReAt7nzR8KLyJYSnMiUMLyL0xEXQWAhcdgHnAuu
	 diO1+trHKPyQFvcbQ718uo7LXa4znXrlNrWzKu+UnjBSUEdGyxxif7A7DGrlRi+8dSBhD
	 jmY+Pz26SxEjqe1K6QLmzKPOxMqUtKoONNneGs8vVK0NsiQTWw0g4b0rInixcTLpRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W3vqNXmq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9A2606A326;
	Wed, 16 Dec 2026 14:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W3vqNXmq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46FCD1F01567;
	Wed, 16 Dec 2026 14:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433076;
	bh=WpTz0d5sz3BKn52kgbVXAUCwnOX2Q/HVl3nXPq9OlIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W3vqNXmq7uSeDojLzBN6hv8X7mOx95017reajxF7i1t2tXYetrhRWwgzkt6ZN3pXv
	 RRqsydAtPOuIu4xUOxiFrG/Jw5dsT1XGlbeZmIFmE4hBo4U4kS+JPfiax+EQhHnLvy
	 auweAGmV+YrRUtzMzokWh0+u7NQGmkjpvSxt4qRg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0037/1124] wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
Date: Wed, 16 Dec 2026 15:36:18 +0100
Message-ID: <20261216145343.624345916@linuxfoundation.org>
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
index 5f3dbf191fd1a..71119020ba4fc 100644
--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -3485,7 +3485,7 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
 	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
 	struct cfg80211_internal_bss *cbss = wdev->links[link_id].client.current_bss;
 	struct cfg80211_internal_bss *new = NULL;
-	struct cfg80211_internal_bss *bss;
+	struct cfg80211_internal_bss *bss, *next;
 	struct cfg80211_bss *nontrans_bss;
 	struct cfg80211_bss *tmp;
 
@@ -3528,6 +3528,15 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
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



