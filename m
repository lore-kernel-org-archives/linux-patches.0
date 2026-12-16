Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436785;
	b=EPKDxr8KtRI8GTYZmrZNg+drJA3KTjF9tnvsMACsnf0f5cmaNAvGuO/J6vpbfezZQtme
	 6c/7Aq+wb/wwjN13lPTceUMmzDC+jhk+TCAg1RBUqQoqN7oAdTiG6VawT6EGzLKl+53qA
	 JkdbFgt3lSoneOCbfe5Es1Ol9t2GT5gtU0yYxOgBaDetCOx61ymtChfSJ+RuuOly11TJq
	 k6oaKRoHy+dR6225kTmLD5mHm/gellhRvLp8S8MynK5uOe3VIiM1dYODyN6K1qBrP0/22
	 M6XmXwH5krCWa980SHUUIl7BqhAyGv7Xcrn0Egv6LY/8WowNatEQaTG9+Cu9lXg+zfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wgH9fZYuZxi72wm53XFGCmZAFZeSdVoXrtx/epMcX5g=;
	b=273kOu0ljSw5YqgCZac561s9MfOdW/4BnDHRtfkuDpBQXzEbqBL179kmuhk1BrsnpfDG
	 8+6xbYyUnEuFiGgKaZvAZio6wqCpLO3GvOUh7oWMrV2Rexkmqbs59RYHb4cw64faBkNXH
	 cLTs/WIgsPLIT039sEuc+QEQzmQ0IZ5cEd2qXjMXEcAtg9EC/mIH1CRHdxjQhRuFl8vpS
	 7iUXErc+wtwbvssAlltwsWOal58EF6y0pHAD2uPcoO9lWyDIbHdSrFoo6rZ2jiP84WWDL
	 zsjvJlNXK3PUIwT0e86HzwWIWskArUptq0s4oSRknt0VMVPeMufEdOwcRL49NJJfp9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PryxCvxh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C65D606A31D;
	Wed, 16 Dec 2026 15:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PryxCvxh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84D721F00936;
	Wed, 16 Dec 2026 15:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436785;
	bh=wgH9fZYuZxi72wm53XFGCmZAFZeSdVoXrtx/epMcX5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PryxCvxhWYHRiBgEQceCkjO5UBCzoSQ5C8kq5fdjcEMEW7J9nl3YukT7gGA/apGHV
	 OCVF7U0B1YbgIceZlmJ96dLGroBnAKM0XtH2yFuljEIhY8np1LEsa8+Wn1I4HnAbWc
	 /Llh7n5tCQJdnFCte2u2luf9kmVXvEBwpBhcJKb0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 056/986] wifi: mac80211: remove real monitors from the driver on suspend
Date: Wed, 16 Dec 2026 15:38:35 +0100
Message-ID: <20261216145330.935886907@linuxfoundation.org>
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

From: Felix Fietkau <nbd@nbd.name>

[ Upstream commit cdfd08165b88dc633303c575c088034d5a959381 ]

With NO_VIRTUAL_MONITOR, ieee80211_reconfig() adds running monitors to
the driver on resume, but __ieee80211_suspend() does not remove them.
Each resume without WoWLAN thus adds an interface that the driver
already has.

Remove these monitors on suspend, like all other interfaces that
ieee80211_reconfig() adds.

Fixes: 9d40f7e32774 ("wifi: mac80211: add flag to opt out of virtual monitor support")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
Tested-by: Devin Wittmayer <lucid_duck@justthetip.ca>
Link: https://patch.msgid.link/20261110185436.2015505-3-nbd@nbd.name
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/pm.c b/net/mac80211/pm.c
index de0d7b093520f..24989ded28308 100644
--- a/net/mac80211/pm.c
+++ b/net/mac80211/pm.c
@@ -154,7 +154,9 @@ int __ieee80211_suspend(struct ieee80211_hw *hw, struct cfg80211_wowlan *wowlan,
 			continue;
 		case NL80211_IFTYPE_MONITOR:
 			ieee80211_link_release_channel(&sdata->deflink);
-			continue;
+			if (!ieee80211_hw_check(hw, NO_VIRTUAL_MONITOR))
+				continue;
+			break;
 		case NL80211_IFTYPE_STATION:
 			ieee80211_mgd_quiesce(sdata);
 			break;
-- 
2.53.0



