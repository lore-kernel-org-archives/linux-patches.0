Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436791;
	b=T4AjdDCo+r8GUI7poK0CJJLQSOPl/w9nXOHSATcsOLk0VTD8gvuE/3TQfGCN+R/eZeqR
	 MZs4nokVRwsrzAnuYiJKMyX7uoKleZ3nHVzhjth1qx+33hZNa123buAHxRVkGO7R7wdQc
	 6I6GxqDKRfS9v2u56x8A514gSfvvYGpiL33oDGvLOt8BYMN/M4u9OAEggD1HPVa/AznuS
	 GlyLY4IQ80mZkS5g4w8v6D8QYycrGjAxA3HRtgNIKtHQ/cZgqoX9JRnUCAxUnIITn1XQy
	 OvaDXZHpP7tAvAm5snXyFy2lHxAKoKctAglC0oy9/ZRZqb819l9hjLzJd+F/irdO4wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iSh+Z4X7zoqY1JdwrxAmePFLDC6y9HsWhacJC2PooUA=;
	b=IwqUqdPE+2Dalen6xlucc+HhF9xnm60UphC5sxS7LzsmLdmueahXTnjqfdLKD8hvrpj4
	 1p6qOZHCHXeXUuG+BuqrF/PZnFmZvvCqSQmitzBFx1eKNgHyETVIXs+GrepSG6YSDK3hN
	 5o/jfNOcC6gdvV8DsbklqNeSmVqGTWUPasf6cBXTb3jr2y9IV7NU2HAHJyS2AO/Hxw1gn
	 f1ZSQ3ITOCGsfdVbXSKpw5x9RtQNb9WOG9S1Xi9QOI1a5S/pWpRVrABbX2Bi71mY8gNIP
	 ef/+Sbr96DYu1xKZiJxw6UL/2jvzwRqB8yEIKtceFuEoX016XLKXpt/48yjc2oIATTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hCEqSWDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D44606A32C;
	Wed, 16 Dec 2026 15:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hCEqSWDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FBB21F0156F;
	Wed, 16 Dec 2026 15:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436790;
	bh=iSh+Z4X7zoqY1JdwrxAmePFLDC6y9HsWhacJC2PooUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hCEqSWDC7+j0ah+Sm8p3qRgrmULmmlSkVhlvzhJzpkRD62JmZhc+9oA0Em5sUgJ5p
	 LNbvfJp20ZUYuKQpQWCR0u2FWYBRl+tgOb5G5cWXLQ0aBGB1brFWv6xyxB13zNQr4m
	 lEby+sWfDbCIH4+6S4XIzkj9vBem17Jcf1BF9CUc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 057/986] wifi: mac80211: reject a monitor channel without a running interface
Date: Wed, 16 Dec 2026 15:38:36 +0100
Message-ID: <20261216145330.962671532@linuxfoundation.org>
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

[ Upstream commit df1506479c60da2b6ea247f69258053449ae4f90 ]

With NO_VIRTUAL_MONITOR, ieee80211_set_monitor_channel() applies the
channel to the interface of the request. While a monitor is running,
nl80211_set_wiphy() can send a request without an interface, and sdata
is then invalid. A request for another monitor that is down triggers
the warning in check_sdata_in_driver().

Reject both requests, since the channel can only be applied to a
running monitor.

Fixes: 9d40f7e32774 ("wifi: mac80211: add flag to opt out of virtual monitor support")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
Tested-by: Devin Wittmayer <lucid_duck@justthetip.ca>
Link: https://patch.msgid.link/20261110185436.2015505-4-nbd@nbd.name
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/cfg.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index bb28774fba4f6..232909de3a2c5 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -1076,6 +1076,10 @@ static int ieee80211_set_monitor_channel(struct wiphy *wiphy,
 		sdata = wiphy_dereference(wiphy, local->monitor_sdata);
 		if (!sdata)
 			goto done;
+	} else if (!dev) {
+		return -EOPNOTSUPP;
+	} else if (!ieee80211_sdata_running(sdata)) {
+		return -ENETDOWN;
 	}
 
 	if (rcu_access_pointer(sdata->deflink.conf->chanctx_conf) &&
-- 
2.53.0



