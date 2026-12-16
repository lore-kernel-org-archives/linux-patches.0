Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442671;
	b=s0SN8f39388pX68VUDGglFP61RZTb77Y1Al4J+XqJ8JEOpnQUOOcs8dyQNiHkOmS1bJn
	 D4fddN4UUIJtrV1rPiEZufVUpMikv1AZCpZXhEifK1C0dtftb1klj3GAtMuZV9n+Uje6w
	 IsoIOQUD2kF6uuDIe/4MpUbI9Cv4ZWAqrTThgOzUZTOWHSC16sJDqlD6J1JFrqmXHMN2q
	 ei9rnI7ixc31OqW2a2SUOaGYcGuKp4g5uXblLK0tNw4D0Htih2BBlYXUuR3N8OWTQ1lYs
	 rUKo8jcLwqwmMcKNElbayRdiw9gZ5jl5YmkM81A3NFOab6uNSUJchsd/PcPy4wfcK4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HieA69Yyv8bilu46Gfbbrq08ckPb/d+49sM6t9fVA0Q=;
	b=Im9S60XOnWY1FBfatgcQ0Pf+uaJMnlY2C1IiOm23vobXday+GtDDesuqlTrzaIb9vHbf
	 dHenNcn2YzjZn2uWOFGvHPBH1wwna4UKNTO9OS6Iz1mUDvGYSMFwAc4cTuSCjnnZrWVGZ
	 XLJ57H02EI1Ark5QtpX0VI3tdL13C0o4lhsc2Wzc00klapn4Ip4hEqtEjDrFZZkdYN3Tb
	 QlNGGl4RbFkZdizaG7hewqK55gDANLwoMW2zvlOyz0Ar97nKqgzxOL6p9epBeIB1hWV1O
	 GnDRtoGZKJmgtPU2jM9dLqQbQXbuBMj706fx/QXYipPqhlDChrlxp86cbO+h+V4lhKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XYo5PX3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82101606A31D;
	Wed, 16 Dec 2026 17:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XYo5PX3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8315B1F00936;
	Wed, 16 Dec 2026 17:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442671;
	bh=HieA69Yyv8bilu46Gfbbrq08ckPb/d+49sM6t9fVA0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XYo5PX3t7/HjckfVRwD4Tp+lrx1yovzgOxTGDEZixi0FjXLiHSnSmh8j0FcFbyH8x
	 8xNc2H5SS2DVyqZicjaFWb1dKJ7AiKee97P9zWuNRXIpYIudp6QwdqhM/3xrKbRMMM
	 Uu9qZ0zJ5ur8if5VvFx1W/144Q6aLINX82M78Pb4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 081/631] wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
Date: Wed, 16 Dec 2026 15:44:17 +0100
Message-ID: <20261216145256.209895747@linuxfoundation.org>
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
index 3f3430bf4ce1f..6f67512cd7182 100644
--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -3141,7 +3141,7 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
 	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
 	struct cfg80211_internal_bss *cbss = wdev->links[link_id].client.current_bss;
 	struct cfg80211_internal_bss *new = NULL;
-	struct cfg80211_internal_bss *bss;
+	struct cfg80211_internal_bss *bss, *next;
 	struct cfg80211_bss *nontrans_bss;
 	struct cfg80211_bss *tmp;
 
@@ -3184,6 +3184,15 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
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



