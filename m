Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436196;
	b=s9L3DNtaKQWzwjag+PmFv2CoDlHuzs6t344qIuPqs/3NVy7EIeuGxZlULhTSiYy0+nE1
	 FHB+l3kcE5sp1PWuItPZqIZCY+IEoAE0vhpIejEPruH6B/NSzUc64GdBiUbIeZq4Xc2IJ
	 kKwfI/7nsJh+4Nm+elfleRRsLUmoBCtZs1PQPCRpUgIlmZx3DWp+jo5Br8Xp1flq9CGXv
	 ZzDbj2Zioq5fUW/CbxCZg4Kygki2wuvXsnXZZiX3bsF55id4+h8vmsd+GjS92P0wzb6fA
	 ZgP2NY9sYMYOu6DH4Bgx+PU/e9f/PJyUFTpl1GbFyctymNWccotumPpIrwZ1FtlZ7+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/QAMDiMrDvuFGW76Ao3OMOmg/SkklFEGVNCfo+AEWlk=;
	b=Nx/J/B+S4E82zTffZxPNL1ZZNoZJZlqTT3HBQCyixMQaXyzFGNKCG3lsc4oXGCCGEzfg
	 T8zWlvZAdC5HzKDXg2VmeMyBLvxtvJaJcEvr9+nkYqE1BzaCDC1es2F9gyKGNGdcADZsf
	 yJLkF3wboVeuoXWDHKwCcbFaF0cY5TFyBfpPR2w8dHFZcdqgiYMXoqyxZ0TrYbLFgpUF1
	 1xKkUDvVpNULrp00yGHipTw/q5qRRlfuTL1V6bzWLoEcYETXLKxyysdFKiWcvVTz75wrb
	 700af8W/10OK9Ur52NcpcyslwPrLkh3J9x3R5bic5b2cQyQj2aSrTfUUKb1yqaMx0SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H86gjRAs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B76D606A31D;
	Wed, 16 Dec 2026 15:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H86gjRAs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7A01F00936;
	Wed, 16 Dec 2026 15:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436195;
	bh=/QAMDiMrDvuFGW76Ao3OMOmg/SkklFEGVNCfo+AEWlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H86gjRAscHMK4HoSPJGLjzQuia7X40pzkdWmyxVolGBOt8BbXNgrW8opmBxRH11Ke
	 4z0LbomnrPnDHnjOI0UqIsNO3fpaJte01iM4dnXVzFbOdjRyek3ISY+MhUTmefngo/
	 N/7pAO4HYqXD3mp92kq6ledPQZr1jiEVbW0qvkCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+1bf8a8f813116ec5@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 7.3 0969/1124] wifi: nl80211: reject ADD_LINK for an already valid link ID
Date: Wed, 16 Dec 2026 15:51:50 +0100
Message-ID: <20261216145407.075601815@linuxfoundation.org>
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

From: Xiang Mei <xmei5@asu.edu>

commit c534437362a4e744ab1e79d91c024996ecfec381 upstream.

nl80211_add_link() does not check whether the link ID is already in
wdev->valid_links.  Re-adding a live link overwrites its address behind
mac80211's back, leaving two links with the same address.  An AP_VLAN
on that AP then fails to set up its links, and
ieee80211_update_apvlan_links() dereferences the missing VLAN link:

  Oops: general protection fault, probably for non-canonical address ...
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:ieee80211_link_vlan_copy_chanctx (net/mac80211/chan.c:2530)
  Call Trace:
   ieee80211_vif_update_links (net/mac80211/link.c:54 ...)
   ieee80211_vif_set_links (net/mac80211/link.c:473)
   nl80211_add_link (net/wireless/nl80211.c:19681)
   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)
   genl_rcv_msg (net/netlink/genetlink.c:1194 net/netlink/genetlink.c:1209)
   netlink_rcv_skb (net/netlink/af_netlink.c:2585)
   genl_rcv (net/netlink/genetlink.c:1218)
   netlink_unicast (net/netlink/af_netlink.c:1362)
   netlink_sendmsg (net/netlink/af_netlink.c:1921)
   __sock_sendmsg (net/socket.c:800 net/socket.c:818)
   __sys_sendto (net/socket.c:2283)
   __x64_sys_sendto (net/socket.c:2290 net/socket.c:2286)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Reject adding a link that already exists.

Cc: stable@vger.kernel.org
Fixes: 7b0a0e3c3a88 ("wifi: cfg80211: do some rework towards MLO link APIs")
Reported-by: co+1bf8a8f813116ec5@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
Link: https://patch.msgid.link/20261124020559.1701707-1-xmei5@asu.edu
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/wireless/nl80211.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -19141,6 +19141,9 @@ static int nl80211_add_link(struct sk_bu
 		return -EINVAL;
 	}
 
+	if (wdev->valid_links & BIT(link_id))
+		return -EALREADY;
+
 	if (!info->attrs[NL80211_ATTR_MAC] ||
 	    !is_valid_ether_addr(nla_data(info->attrs[NL80211_ATTR_MAC])))
 		return -EINVAL;


