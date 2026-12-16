Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444476;
	b=oT8bVfDvz0Hgg5/sQd62bTZN1NBNt2ePCJ3/NSZBO6ejm1LUdHeR7VyRVsGz1pWQ9Bgf
	 EyRBWSzg3RThDrA012nViE+a4SvVWnQltgQtXZ02+DXVJByX7W4GMlVEWFpFwh7Dl1sYn
	 M8gGibN52vVoTljWCBeHrCnsA8CWPIysnU0MZqPK14gDJaXYY3VLzAfALM9uMNlPfCPJm
	 EsPcSMT+qkNH+L3z/D1hot/BM0CYBtlZnk+9MOxke26dtIST4UgEIVDbb19hp07ChKsvn
	 6LuBg93zgL7cIlcEbeqQrDchQZfRYrdAPxV67sqjKJo2i7ymUwunL1wCWoGcxHsSCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BLmDvcKNkE2RX820+zINksJEFBICFKBYFM9UtWuzfiE=;
	b=bhCSMcZlr7tJZ2TfaCFJzT+uCqOod04Gf4KruZRS4nLH2TkK5wIH+KcyjOdDxFz8uNva
	 8XOVzRhu0uCuFwiBSEfOkQI84YqjsVjdadxNPIZwCtfJDw4Mrfj8BL79ATNBph3cEseRN
	 Ky16cvrhfXUZtGc0NG5r8OExa+t8OsA3UTKhbPQnuyXUhEzvw87byRZZRlEmvAKyko4zf
	 bSLdMAiPGjS5oGvsB+Lwgz2GFZGPN9CktCjqe+FtNWLGLr0XHc/MgBJBo0I/Mcp9WV3q8
	 38i6ZtTIOsJhRaLGYaN6IcNeImQ2Ge0B330eEIqClWq6HPvAkrLnNBbMpx+DcAlQrSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gp/umaYw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE89606A33D;
	Wed, 16 Dec 2026 18:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gp/umaYw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7EEC1F01562;
	Wed, 16 Dec 2026 18:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444476;
	bh=BLmDvcKNkE2RX820+zINksJEFBICFKBYFM9UtWuzfiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gp/umaYw7IElzayV5jHOEmROg4mmQPwDlb1ud++RYQEnTyhBjea49fc+CJvxO2MRl
	 7NpgDm+/1jRkoedd1d2F5dTWxtqqTCo6e0e4ZilCHVU1vA9aRO4OiDQmk0Qtl0e4dS
	 MnBNKbcFFQ4A/NM6r6L5TzbVwsPZcb/Q5Z1CIanE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 084/540] wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
Date: Wed, 16 Dec 2026 15:45:41 +0100
Message-ID: <20261216145248.408380931@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index e9443d1e8c0ef..1401797efd8ae 100644
--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -2672,7 +2672,7 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
 	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
 	struct cfg80211_internal_bss *cbss = wdev->links[link_id].client.current_bss;
 	struct cfg80211_internal_bss *new = NULL;
-	struct cfg80211_internal_bss *bss;
+	struct cfg80211_internal_bss *bss, *next;
 	struct cfg80211_bss *nontrans_bss;
 	struct cfg80211_bss *tmp;
 
@@ -2718,6 +2718,15 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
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



