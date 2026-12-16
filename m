Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440516;
	b=M3PN+Jbjt0suyS4hXWqWLClWh0pcbMOK9eRr3OprmXoq0lsdwwxHAg7REKWsxJjjB0PH
	 o3KXFvGH0A9+k5A9LcoVIjh5xJTvQLDb3gaRrMU9NtDg+rkzbwv6PDn+aXGYOJzGdMRdv
	 JtPNpLiys3pElwSlrYVaaYk2R7ohXz1V19boBPkEqrz9h1Eq1SXJq/V+E1fN2M42YwnYH
	 6vUe3FtQcIRiPER2fO+atPRtPMEzk4xCJKYtl6Fn883wJESwZTX6+CVh86MoSDW0L7aKF
	 Lt+M/NR498G37u8NTgxg56lhC1XDDQ6sicrbN4l52DCcK+ERJt4cLqMDnWmcJV/RgPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xMEBXVI4T7ywwjMzk0X2g9dHpZodCf4vmPqvjB7jMkE=;
	b=WVG8ZiqAdSsSCFdN89gU8Pz7ZArzMVlUMosKYBwLExhgvDDkhnOqrEHlplh/iTk+yfww
	 7QgG5iXK0AqXB6NuNSXBS8LQsQSMvhrU45BaQ12++JU0ep5a3grDu80uWrTZe5iqKDnt5
	 8KswgM850K7VWfGWnMsrojJGI8t7a5az3xXahiDsU+o/abxaBjpFMnoAhW2QLnRcpCdq7
	 W19Numguy6ggF4rbf1QHi7K3KVSU0cSTZXA0BdJVzn7sqSkaBPBSfYuqlIMoqBjd1Lsnz
	 shN9sNBcfgKlnafN1Atu88u9BtUfsKOaor5a7mQ+OCg/K4mRjmqHWW8fUe+Rw7Q0tJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iz7bZRkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0251606A31D;
	Wed, 16 Dec 2026 17:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iz7bZRkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 503C61F01565;
	Wed, 16 Dec 2026 17:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440515;
	bh=xMEBXVI4T7ywwjMzk0X2g9dHpZodCf4vmPqvjB7jMkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iz7bZRkHiPMd575yzg8rrEui3fXjuWulZOmsgQJEOeV+Sjc3bd3Hc5vUeppTL0mPY
	 h4W1KAKf/wovwUyCUQ0GiQirGZMPGywHnf56DX5ckZs+9mrHJnSEwgKmSHbAhW6FIm
	 PnyqL6dqxJNUMIwmEFfEs6SEjY6/a9KgI/DUiT+s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 094/747] wifi: mac80211: Handle AP_VLAN in station link changes
Date: Wed, 16 Dec 2026 15:42:44 +0100
Message-ID: <20261216145308.212608784@linuxfoundation.org>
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

From: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>

[ Upstream commit c5c2e33710b5925e1a5a0019e7b575c229c223b6 ]

When removing a link of a WDS MLO station associated through an AP_VLAN
interface, drv_change_sta_links() receives the AP_VLAN sdata.

AP_VLAN interfaces are virtual interfaces and are not added to
the driver. Therefore, IEEE80211_SDATA_IN_DRIVER is not set for
the AP_VLAN sdata, triggering the following warning:

WARNING: net/mac80211/driver-ops.c:597 at drv_change_sta_links+0x121/0x235,
Failed check-sdata-in-driver check, flags: 0x0
Call Trace:
drv_change_sta_links
ieee80211_sta_remove_link
ieee80211_del_link_station
nl80211_remove_link_station

This prevents proper link removal for WDS stations associated through
an AP_VLAN interface.

Use get_bss_sdata() to resolve the parent AP interface before checking
the driver state and invoking the driver's change_sta_links() callback.

Fixes: 90233b0ad215 ("wifi: mac80211: Create separate links for VLAN interfaces")
Signed-off-by: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
Link: https://patch.msgid.link/20261119-handle-ap_vlan-in-station-link-changes-v1-1-35f1396f5a4e@oss.qualcomm.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/driver-ops.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mac80211/driver-ops.c b/net/mac80211/driver-ops.c
index 4243f8ee5ab6b..a8ce809805d5a 100644
--- a/net/mac80211/driver-ops.c
+++ b/net/mac80211/driver-ops.c
@@ -584,6 +584,7 @@ int drv_change_sta_links(struct ieee80211_local *local,
 	might_sleep();
 	lockdep_assert_wiphy(local->hw.wiphy);
 
+	sdata = get_bss_sdata(sdata);
 	if (!check_sdata_in_driver(sdata))
 		return -EIO;
 
-- 
2.53.0



