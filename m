Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442265;
	b=O7+j6tiWSBhEBSH/mmEL5Ik0RlDS8SJUr0K/m7rz/SYIRyHX53Hj1PjrdST345IPZEi0
	 4vPgYvtJMRYsApzublonoihm/41ruXNXRTrxlFl9WlZnSybmT98wwdMiFKOz/ReEhxAZS
	 A3TKFYGX1RPx/QJgxJL7Y2hhouD7UzktnJUJCUjUDl3iSmMMbgnUINd+6A6n7+pvO2Qsp
	 7KAxz37fp472YJ4LYnwu4bzf4PA2eZOFu+YbxdEgkhLT8YUoBHtbRNyOuPduzAnb8UcRa
	 yhBvUCTu+K8YcFjLZZW+CWHrOGBK54xUM4HqDTrSBZhss0CMFShV7nUxdPc5vHwEasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=44iQo3FasvK0M21GkpKzYl46Dug9ATgyiYF8TyaVnVI=;
	b=EJwAe5XN8u4ekGOQUQqShfHtHSgv290lHGuHFdD0cVdz/ruJi1H8wwvpqPP9MPjvYKkF
	 JpxasqPhTeRaOuti9WgC/w60nc29zdvJnwVTE9idcNLy9iydIuCHmJASgfU1PeCLicQh6
	 G2+XrDUTlSmOnr+JR8+Yghgt8M8m1Lr+D8ax6EYlCukaAiaYU2mmwq7mrDf2nOuhZCbEQ
	 hDIFa2mL/koyEAT/kQD45utB7BW+LywytqFQiBstxCe4i5SSA3QliPuTuZO2dlZicQCpr
	 OyexRxTJzlhe7E4gYzyBFsOyNAx2HXZMrxvBdx7PGR81CtYvYvcqYRIpo9eiKjhvMpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U1M+4MDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AFAF606A321;
	Wed, 16 Dec 2026 17:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U1M+4MDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910461F00936;
	Wed, 16 Dec 2026 17:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442265;
	bh=44iQo3FasvK0M21GkpKzYl46Dug9ATgyiYF8TyaVnVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U1M+4MDME55ZeG54BkSDieu/vNkIyX4kMcnY8mFjLpmI+MKgB7pvGWEo7hHeDtyv6
	 wqNTVPxdf5OQwBhOxpDJbCXnq9HGyNkBSqLVVz3+UdE3tZf2x9Uysl7frlE/LfwLPp
	 woV48aV5/XY0tNbxulYbb+SdY6QsQuDc6mV2ir2k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+1bf8a8f813116ec5@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.12 712/747] wifi: nl80211: reject ADD_LINK for an already valid link ID
Date: Wed, 16 Dec 2026 15:53:02 +0100
Message-ID: <20261216145324.430797966@linuxfoundation.org>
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
@@ -16303,6 +16303,9 @@ static int nl80211_add_link(struct sk_bu
 		return -EINVAL;
 	}
 
+	if (wdev->valid_links & BIT(link_id))
+		return -EALREADY;
+
 	if (!info->attrs[NL80211_ATTR_MAC] ||
 	    !is_valid_ether_addr(nla_data(info->attrs[NL80211_ATTR_MAC])))
 		return -EINVAL;


