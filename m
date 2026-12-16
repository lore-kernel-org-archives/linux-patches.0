Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440535;
	b=bRdOWcc7ma00yqrtcIIs/UM4uUydHQi5gBx1N+BE8o5pza/pds4Y5g0SMT24EbXgDDoN
	 nS1XlHJyAyUt4BCKnyOvOE9+8obTiNIFJC+xOfY+VD3UifjZvF4Z/xvillJsirOVDWANl
	 8HLQD4kwmiqBVGjzcqd31c+/p7Q0DR+zQkZHtSdb9EO9Ap2F7ijkd6sJ/Q9rwNixWKWWF
	 pCHoMfWNVcmHTvs1SIIDuryhwWxZognJ9/7X4qX4XR8m4e3Gm6+ygfwgfiCSciqu0TBN6
	 kpBFxugknJhGhdmIvlhBpRhXpMNtrp2ehqa7StmKK0C0gXWrfjmvhlNnE4epqVjTc3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m3WR/4PhXfUPjsOCapZnZXxELC/XHpPTjKWMehwFoyQ=;
	b=DCSGJZmJZgzr/ChWsBE8TujejU3lXrNLYhSaJCW1qU4ebD9QrDOdOk3wwmyU0fLDggp7
	 +fgIjRyA/kHxVja0GMaDA3Xn6DNKrrFE3uPppjJzE3yv8zt9gpN/qIuKfDg4/eZYEmdYI
	 aYJSzrQBbgELtZ2kvnoN5GgH5cHE8G3mmxeZ971/UMLa/i/fBZbhisLPHafAXXmHzXXz+
	 CKKAqNsxkGc8c6n+K4qO27d/Pb4bsdSVDXS1ZyPc31M+8MLmuMe7lOZ8CY5YHcIwegmtX
	 SSjJu1bt5TaW9yVtY++BuhCkDINcatkEAOVabno7FZYC0UOUhP+gWu4Lx8YMYbwgspg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hD6CkBe9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3470606A337;
	Wed, 16 Dec 2026 17:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hD6CkBe9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00BFB1F01562;
	Wed, 16 Dec 2026 17:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440535;
	bh=m3WR/4PhXfUPjsOCapZnZXxELC/XHpPTjKWMehwFoyQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hD6CkBe9D7B4cxf0ENxndg/wqwPqFq2ZWlxwSQe99Io42f962ZIUqu99mW3dUFXnu
	 wEMPaKXOpT19b0fIiu911OHHUlr2KRlVqOTzcWrvnpaVmepQwoPrxgS9UdUozLsQFH
	 XXDvME+9mXnyBlgMyrqXp815DbiQdSs1SlxuxMT8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 096/747] wifi: cfg80211: unlink hidden SSID members of the merged BSS on CSA
Date: Wed, 16 Dec 2026 15:42:46 +0100
Message-ID: <20261216145308.265833938@linuxfoundation.org>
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
index 36bc1ae69c7e5..ab084752cdd0e 100644
--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -3389,7 +3389,7 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
 	struct cfg80211_registered_device *rdev = wiphy_to_rdev(wiphy);
 	struct cfg80211_internal_bss *cbss = wdev->links[link_id].client.current_bss;
 	struct cfg80211_internal_bss *new = NULL;
-	struct cfg80211_internal_bss *bss;
+	struct cfg80211_internal_bss *bss, *next;
 	struct cfg80211_bss *nontrans_bss;
 	struct cfg80211_bss *tmp;
 
@@ -3432,6 +3432,15 @@ void cfg80211_update_assoc_bss_entry(struct wireless_dev *wdev,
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



