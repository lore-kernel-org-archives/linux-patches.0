Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385024;
	b=fdpaPJ+muF1VnccPSBeJzU5ZR1RUmEQLwgZjIDXOa1MYl04bz/LdoChE3+/2E12WbwKk
	 1lNgdJxIxhiQANcceyrZKpNlqfzRshtV5ZcTrwy7Imz86S+ltJ8yZ6d9OxYwHQkGskqxw
	 p8RPHsJdMWv2WeUK7pBRyYbfwaRIZfkASJsP2dXWdwKVTqkIVuoLLgagmtRfSEsQF+cjF
	 xiu1PMJ2953dNa0jkzrECHiQMtuOXA8BY9jukd3KMpd0ef0pE4LePjugOMpwC7o1cX0T6
	 y2zH4bI+6Hi3SdVVBXZGGKRRM+h+07TQYzlNMS/ldayvBB0YsWXvQA7LhGUjs2CRbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bIYi+evx0qsziBf7wV8FCk6HKprsFqhnbuEp3B7QhOw=;
	b=aqrJO7BOJLq/VTalCNfn6+UpMoTTTT/uaPWzRE+APWHRZwj/vuxYq/Rrt/mcF6SDI0tc
	 La9WXJjLquZQylxJhI5LKXfc1zBcTcLGW8CRoCDdwg3nz/d1SAh+yqpNl9Q1OaHKBIjZ5
	 gbwkOHCaF03M6291iGQHvr6cl/KVXxnNaSsDfbzhzg169m61s+9PJeGMuQf+y5xnMpWAJ
	 VvWRFrSPsrYisozpDGYIPWk69i1s4N4bMUIuPl6svjwu9ujP7tOYe8VvZRr3ty7R5WjRe
	 pucXRqrS+P+w7Xh+exjoMnefVcS5Imy5ZM874a9yJ5HqkmAXubQTMNtWhYzFkUJgdwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F7iAYsQb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69B9606A32C;
	Fri,  4 Dec 2026 11:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F7iAYsQb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8761F00931;
	Fri,  4 Dec 2026 11:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385024;
	bh=bIYi+evx0qsziBf7wV8FCk6HKprsFqhnbuEp3B7QhOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F7iAYsQbxgIZ47YHW4zV20RkqN7eT8vl6v+vBXez1pr2O10Fz1nXMsYy1WuhfX/hY
	 HPv353DzgM4jkeIyVO9UbPJ+p8sKv8EyBMK4e13o6aEQNphBruqhGIwMpP+NaBALho
	 3i5l9WbJ5DECAJf2wThAgphVO2S1F2VJDIpaS8bY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0388/1167] wifi: nl80211: reject zero RNR/MBSSID elements
Date: Fri,  4 Dec 2026 18:56:55 +0900
Message-ID: <20261204100712.131519554@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit c767e1173aeab7825a8dfb197041d3996db84e39 ]

That's a nonsensical configuration, and we get errors
reported further down in mac80211 for it; hostapd has
code that only adds the nested element if it'll not be
an empty list.

Remove an unnecessary NULL check while at it.

Fixes: dbbb27e183b1 ("cfg80211: support RNR for EMA AP")
Assisted-by: LLM
Link: https://patch.msgid.link/20261005224950.97db49d9d104.I5765a3310528b3d1cb1673dc90ad5ab5fc3ea571@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[ sashal: adjusted context to keep the older kzalloc(struct_size(...), GFP_KERNEL) allocation instead of kzalloc_flex(), placing the zero-element checks before it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/wireless/nl80211.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 08d321ce1a64a..b895c14a8700f 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -5482,6 +5482,9 @@ nl80211_parse_mbssid_elems(struct wiphy *wiphy, struct nlattr *attrs,
 		num_elems++;
 	}
 
+	if (!num_elems)
+		return ERR_PTR(-EINVAL);
+
 	elems = kzalloc(struct_size(elems, elem, num_elems), GFP_KERNEL);
 	if (!elems)
 		return ERR_PTR(-ENOMEM);
@@ -5517,6 +5520,9 @@ nl80211_parse_rnr_elems(struct wiphy *wiphy, struct nlattr *attrs,
 		num_elems++;
 	}
 
+	if (!num_elems)
+		return ERR_PTR(-EINVAL);
+
 	elems = kzalloc(struct_size(elems, elem, num_elems), GFP_KERNEL);
 	if (!elems)
 		return ERR_PTR(-ENOMEM);
@@ -5665,7 +5671,8 @@ static int nl80211_parse_beacon(struct cfg80211_registered_device *rdev,
 			if (IS_ERR(rnr))
 				return PTR_ERR(rnr);
 
-			if (rnr && rnr->cnt < bcn->mbssid_ies->cnt) {
+			/* RNR elements are only used with MBSSID elements */
+			if (rnr->cnt < bcn->mbssid_ies->cnt) {
 				kfree(rnr);
 				return -EINVAL;
 			}
-- 
2.53.0



