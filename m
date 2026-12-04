Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387895;
	b=eW2rOHNuL06+w6oNFvX3dO3QWgytyZtrlyOIhOItsgH7x6z7KrVSKzyGDEHTyZZdk9WX
	 PX+TWfcyc3KcBFycAuPYV9fCuHMQpZsDaYh2q3HZKfFejcTKGcYHijiOvjNWAQUqICSst
	 4oc8UMALUfVKnYfX0J51M5OWYMpeZlam7/fgt3ero/+d26Hy7g15/RlYHa8W/EAvtt4IW
	 Og6SlHHDvD9r34VkHxqm4bXR2EsswDdDsT5qHUW8R3qXFVjzkCNt7suJbg8wfwmvvNkY1
	 YaUuuc4hHX5QvBUDARD1ib93+KIl/ElVVg4775JwMj44KC7OTDHCYX/zaih18x2cSCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gez7aD3zg2GgZF11MmXyz2Kogp7bjO4LKhJiorY6miQ=;
	b=0UlUVYZ7dXWWIk4L+qJBLPvB+am5nFpDWbwMPNh4iKbmmHITkhBKD74pfty06dlXXeo2
	 fl6MK6zW+Pu+PmEAo35njTqpvnWkFREmpM+prVVoHFu0LjQhCGOq3kec1GNVFbSHCvr11
	 Iq7dfeZmgFIZj3mgw9g0EYmP6NgrJoKRBuQan50Av8i0gmiMEYJ3v0LOhV2LBMQfwQL2m
	 +6hF0qQVoBX7mmDBEKZC7He74W4TugKoDUvFvZrypiYsVD42qhKKIU/HwHQdBYtSE8R2g
	 iSK6tPvoMNqpXe/6j3KpZpRcKhiaZWViNc4Xnm3xWm+fBkckZQCEU+i9dhMTeTQ2cqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0r0NSwxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2241F606A322;
	Fri,  4 Dec 2026 12:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0r0NSwxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EE961F000C2;
	Fri,  4 Dec 2026 12:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387895;
	bh=gez7aD3zg2GgZF11MmXyz2Kogp7bjO4LKhJiorY6miQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0r0NSwxnNxpJCMKNd4km7Hupg9VJkwh3zfjniBpDlzw2BG0zQaXFoB/4R7A4mAN18
	 ltS8bATjt40sKzvwga19OwXqVI0EYA1wN8m+m5jMokeNP+ZZPDbBGQ66h5vWilLSx0
	 QhApSmowZHGYQNWUxa2sEzVu6UFYCybGySR50rHw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0365/1059] wifi: nl80211: reject zero RNR/MBSSID elements
Date: Fri,  4 Dec 2026 18:58:16 +0900
Message-ID: <20261204100653.728866715@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
[ sashal: Kept the tree's existing kzalloc(struct_size(...), GFP_KERNEL) allocation instead of kzalloc_flex() and added the new zero-count check above it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/wireless/nl80211.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 42eeb3782c1f9..458483ab21bea 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -5462,6 +5462,9 @@ nl80211_parse_mbssid_elems(struct wiphy *wiphy, struct nlattr *attrs,
 		num_elems++;
 	}
 
+	if (!num_elems)
+		return ERR_PTR(-EINVAL);
+
 	elems = kzalloc(struct_size(elems, elem, num_elems), GFP_KERNEL);
 	if (!elems)
 		return ERR_PTR(-ENOMEM);
@@ -5497,6 +5500,9 @@ nl80211_parse_rnr_elems(struct wiphy *wiphy, struct nlattr *attrs,
 		num_elems++;
 	}
 
+	if (!num_elems)
+		return ERR_PTR(-EINVAL);
+
 	elems = kzalloc(struct_size(elems, elem, num_elems), GFP_KERNEL);
 	if (!elems)
 		return ERR_PTR(-ENOMEM);
@@ -5645,7 +5651,8 @@ static int nl80211_parse_beacon(struct cfg80211_registered_device *rdev,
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



