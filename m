Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385986;
	b=fzQzX5v4zSyEAJvBh/IY+e83nYflvQw5NUbLYCYAG40Y5qLdrkpgqP5OgKyC1PagkXb1
	 ToKhONfrxkNte0DhhoybjLDtZOGpe5J7V1Rg3CpemJVSyMHl8GeufZXdJizcsQTyc7Re8
	 NOiXQjMyTvm6xGb77LMUURQUEUEU1ZquSqS4TXMnzSN7WuqYsL3MWnXVZ8mig9OcyFmXP
	 hdbns41idbaEm9uzwBCJ1lBn0k+Rf5fO4fYaFS7Q3cJKixr2h/FwNsCQETWM2YuuNyemF
	 CsJFTq9lpPN5ucWF9WVEk7BLptHSpgqvQw9KdvzRTAONhYzpNnctnEOiWz+84nN1b2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wsrlZ2v5LIu8L8GZH1O/+MfJ/GQC/AFvW+H7vB4UVT4=;
	b=rTS/H3iDJXVEOCEP/U4cCJ4mSqTwoYd0m1xu0/p4fbjH/QJAffpbswNONCV8vYNVicRU
	 jwG1Fwt4DvBk/FNbif0v819v+KtLBwd6c/R4yP/ZEex40KOXdvsCWRwz6LYFUL3I0kLZt
	 ur4bwNcCDxXq6+6UYrSHseghYJItSfYBfLbR+UGdMIekRIFR+z5ldvCx18rxCPHmJztN8
	 +d2he3wVKFDE68JyLpyTGR4jPO9hXiP0/QT5LoWBD5wnETmiauBMaXfSU+bdoEuyzYKIj
	 puqtJXk2RDGVfCgAtW3WLlrm5I6oh3ZuckfEeTcEYg/Yo9AV6awHldjSAULc8zUQhrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uj0+OsLO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAECB606A32F;
	Fri,  4 Dec 2026 12:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uj0+OsLO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6921F000C2;
	Fri,  4 Dec 2026 12:06:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385986;
	bh=wsrlZ2v5LIu8L8GZH1O/+MfJ/GQC/AFvW+H7vB4UVT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uj0+OsLOoullL78wQzKlL7cNzXwtD49ZI8H7ov8qWIu0ycIf4HmXGLM35KoaV936S
	 D2r64cfNrAMu1swGNGi5cUizPiyBbp9nnrn2GVjyTWMa1KGHBFeWC5Uj057FjTMvss
	 HPL+pm+WYSGYlX9iif7scrCUhGv/1pSRaBkp5xF4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0778/1167] wifi: mac80211_hwsim: ignore non-generic netlink releases
Date: Fri,  4 Dec 2026 19:03:25 +0900
Message-ID: <20261204100722.381412325@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

[ Upstream commit 989f47c56e48d442d79497a25ed946d029c4dc53 ]

Closing an unrelated netlink socket can remove mac80211_hwsim radios or
clear the active wmediumd registration when its port ID matches a generic
netlink socket.

mac80211_hwsim_netlink_notify() handles every NETLINK_URELEASE event,
but netlink port IDs are scoped by protocol. The notifier therefore treats
a release from another protocol as a MAC80211_HWSIM socket release.

Ignore release notifications unless they come from NETLINK_GENERIC.

LLM assistance was used to find the bug and review.

Fixes: 7882513bacb1 ("mac80211_hwsim driver support userspace frame tx/rx")
Fixes: e9ed49bf4c2c ("mac80211-hwsim: Add support for HWSIM_ATTR_DESTROY_RADIO_ON_CLOSE")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261028141751.6728-2-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/virtual/mac80211_hwsim.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim.c b/drivers/net/wireless/virtual/mac80211_hwsim.c
index 6731f0a3de1b3..1531c04ddfd51 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim.c
@@ -6232,7 +6232,7 @@ static int mac80211_hwsim_netlink_notify(struct notifier_block *nb,
 {
 	struct netlink_notify *notify = _notify;
 
-	if (state != NETLINK_URELEASE)
+	if (state != NETLINK_URELEASE || notify->protocol != NETLINK_GENERIC)
 		return NOTIFY_DONE;
 
 	remove_user_radios(notify->portid, hwsim_net_get_netgroup(notify->net));
-- 
2.53.0



