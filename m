Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433002;
	b=fb5XkLQaCfj5S7tVYT07sunIhCe7ulmTwzYkSj1D+OAmPVRH2X8m0QIDho3ACzzFiHaj
	 oNozp/pHt60xF/u1Y+KnHDa+U8MhiqpiQq9Dxam+wlTa7kQMePEGm+jCyWa3hIXqYNo7D
	 3cRN1oiuAFubF5HqwE8f6t8CKWxzoNOcxfc99Xj7HejlvgjfQvoTP+rZd8SPo+RaC1uPa
	 QacSCkUZJuXNR+3n9LX+i2mjO1TueL4RcHjYLV1OtH06/99gMMOSkKdJCxQXQOKOLYqB0
	 XSuTGWle3cCwbK8NWpZ9izfakf1Yk7OO9cA+Uzf0qAMDZAMd02CNtxTxhduUnxthDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433002;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=90M3GgQv5W4+VzvTDUU7xamxE/kihWaKTtVLZO8hLHY=;
	b=JLy1eASCLAkGobMKE5C3Zmk2b0Wb9H24DltCaddCpFlLEGxfbJgNXecmyJgTITBAsddA
	 x5Ao+vbZIcPlenhXnTVml4JgiWXAcNX7pbCcYujcUVwMEanMiYSqEZBzpTlVneHerd9ec
	 tw4KBSDRkT0aEZGsjzAq6sh6nV2yvdLwJvLVIfqR0c+YsrLo8xKmF9xeFal9uRzZKnY9l
	 j5xPpZt9f6lw4+cPEbE5tTW2D5Iqqbpc4I9lUm4y6ci8acE74YCetx+vEgBa6PwUVGCbk
	 oadpAd1sbW9cyT6H+d9zQHvC/xaceDWivvYFktZ3QKABL0zR9hd5HD3dd2s0Agvq3sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jITqUOZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B57606A31D;
	Wed, 16 Dec 2026 14:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jITqUOZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76491F00936;
	Wed, 16 Dec 2026 14:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433002;
	bh=90M3GgQv5W4+VzvTDUU7xamxE/kihWaKTtVLZO8hLHY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jITqUOZrWkgz/ex8NNmIDbghuIdmJz742ZsSQdABIfTQ0e4isq0CT+0j8Kpk+rZAJ
	 YE/xHuFFH7U4Eb63htLLxwcX0lPRd/sgOsTzqGnDmk8o/yY9yhVUqPzdSdAtBhWQb6
	 wdiSGnL6Q+7qjujR75qtNn7YE/gbov3MnaqO/4CA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0033/1124] wifi: mac80211: reject a monitor channel without a running interface
Date: Wed, 16 Dec 2026 15:36:14 +0100
Message-ID: <20261216145343.526076661@linuxfoundation.org>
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
index 0444f5c735e37..afad1d0217b16 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -1081,6 +1081,10 @@ static int ieee80211_set_monitor_channel(struct wiphy *wiphy,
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



