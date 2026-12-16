Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432947;
	b=kRyOS3/vQr0xZseYddDC/T6LxzwO4+htlmaL+Q9ZPvhpbwWtHfGXj0ksjgPl5gfF4RkJ
	 fIEKt13IFalFuC72MDn/LqBKbPj4MxoTi7iIziF2ckVo9L0hIS9lZ9ZujRdLbOxcIOT9R
	 61W6wMzch6yWE5K8+smwsYEOZqNQvvkGTV7LlRL1j2VQA27srFFizcmEe+uBX1xlWUWto
	 LD1fwwn8ssaes+IhLjmxiS0/lIVl4U8F346jg0CvHWNQeBHMz4v8lkq8bSUv1xdGJLqG1
	 DKvGC3vzrnuAvSZKvyPcddhcqPM9sfDg2IA50fI8f1qec83IPL3Kdrc5hsrc/KmkLYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hbzpj5YfyRcDtg77TNTpSjddTbxDJxNe6xN0tiRr430=;
	b=awFV50UfSSn/uGvC7cNOISDbFTKVA55FsbjuOjE/dz/UM7LdwvHmc/RjyXhrcitbO0X6
	 DlFrw05leL6dVg+W+RkgHy4TPabGmPorT394jPVzrDufL1HJf1o2TzEOI6lcj/o1SNJnS
	 PiWKab47Gaj7g22URE1zJkvfp3g+1pZrTYvG44KrOkv7/kVYmUC4pxupRLJM+smPejffy
	 P2ALccQOomoJLUKCZIfbrp4Z0G3KMDgCfFLKA8vABADo5XLr+ty7eOJwYVUDred3Kpc8h
	 JhYdMWoUBXwIG/JTQ3t+cHTzl3qHuPgsm/vgbUhpwmaGDIacTe4wTeyaoGrEBLl7zdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ko2LUSSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BEC606A31D;
	Wed, 16 Dec 2026 14:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ko2LUSSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983421F00936;
	Wed, 16 Dec 2026 14:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432947;
	bh=Hbzpj5YfyRcDtg77TNTpSjddTbxDJxNe6xN0tiRr430=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ko2LUSSR58I2xg+yUFgo3aHYSObXKYqcGC9N3AYlnyKQSpkS7neaoFZKVS8yPL74Y
	 80vwmKqww+yCYbihz6AnbR4M1D1AgZ65Qcd2Y4FQ+Ande3PSCy5NS3NsmYnnDWml84
	 LsgY9qqYI3554OBGEn8BrjMtlw+OMjdA2FLB2kyI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0030/1124] wifi: mac80211: keep the monitor chanreq empty without a channel
Date: Wed, 16 Dec 2026 15:36:11 +0100
Message-ID: <20261216145343.454433514@linuxfoundation.org>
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

[ Upstream commit 6d8a03e39262e80426e8cb7097ecc028365edf17 ]

ieee80211_do_stop() releases the channel of a monitor, but leaves its
chanreq filled. When the monitor comes back up it has no channel, yet
the RX path still filters on the old chanreq and drops all frames
received on other frequencies.

Only keep the chanreq filled while a channel is set on the monitor.

Fixes: f92e0cf19ae0 ("wifi: mac80211: filter on monitor interfaces based on configured channel")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
Tested-by: Devin Wittmayer <lucid_duck@justthetip.ca>
Link: https://patch.msgid.link/20261110185436.2015505-1-nbd@nbd.name
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/cfg.c   | 5 ++++-
 net/mac80211/iface.c | 2 ++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 7cbd3a3c2ebdf..0444f5c735e37 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -1091,8 +1091,11 @@ static int ieee80211_set_monitor_channel(struct wiphy *wiphy,
 	ieee80211_link_release_channel(&sdata->deflink);
 	ret = ieee80211_link_use_channel(&sdata->deflink, &chanreq,
 					 IEEE80211_CHANCTX_SHARED);
-	if (ret)
+	if (ret) {
+		memset(&sdata->vif.bss_conf.chanreq, 0,
+		       sizeof(sdata->vif.bss_conf.chanreq));
 		return ret;
+	}
 done:
 	local->monitor_chanreq = chanreq;
 	return 0;
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 5f0c482bd4a5a..0946458b41b8a 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -757,6 +757,8 @@ static void ieee80211_do_stop(struct ieee80211_sub_if_data *sdata, bool going_do
 			break;
 
 		ieee80211_link_release_channel(&sdata->deflink);
+		memset(&sdata->vif.bss_conf.chanreq, 0,
+		       sizeof(sdata->vif.bss_conf.chanreq));
 		fallthrough;
 	default:
 		if (!going_down)
-- 
2.53.0



