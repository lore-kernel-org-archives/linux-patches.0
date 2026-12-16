Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444056;
	b=iMEHYhmwDDy1uMKob8sf8oBZ0oreOSaUb71HllRBjy2dpvRA9qjDskWxGZO4aonLHsHm
	 6E2vw9q4w8ArwLK7hDBFxtnc0o0ksQtDaHtRybSpsV7TDCG/Z+3ZG+j3B45GN5ZwufKy4
	 DpwfCK5Za6ROo43T71EShjntCGzH83oP+pbvpAUX0iwLTMZS5PjwX1vJc0OcA6i14aFfP
	 Q2BhQMkDhPH7GtGOAxpRWqBPQKJvrh0bA52iRucY9/C/73kVPvaSM+bn7I43YjqNOE1v7
	 RhkS1z3fQwNbO/qMzmChr0MAZhTmceDQcKyW7dClBgKNLgCflwJk7YrtHZNsohUwAig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b8k+bugm8aQUoYTBp3z+GRmz/BnTayu5RlekGi/03to=;
	b=rYJ4WbvUJn1kJjBdh+w4gxAHm43Fv58KVuI4x04b0gIIuaB6DShA4Zst+MoR6MNV/5ig
	 muaOSwJEmwa0SLvX2iV3CYp8K0kzXKp0iGXSjpWlfXWor0qP9iikA7eJ2woZtZseCo6Wh
	 Xn6Wf/g85EvIunKBYhdbRnaZSARBI+NFHOq7GN0YWv5g69XIEkVXvcdqBFI80jxn4DCe0
	 3dDySboUzWdVOlrIHNIMN+zUcZdNSFQyNR3+J6p1MGuE+gEePov/9XaYdwokgugWW8z8v
	 FFjnAKg8MxIyv8iZQAX1Ei4yM7X2r+SnPv/YZuDpuTjmqe97TfT/kyUjF0S1YGYex7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ltBe3NYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59909606A33B;
	Wed, 16 Dec 2026 18:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ltBe3NYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABEA71F00936;
	Wed, 16 Dec 2026 18:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444056;
	bh=b8k+bugm8aQUoYTBp3z+GRmz/BnTayu5RlekGi/03to=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ltBe3NYB7URmycVZP+SZmmcwEmdxiulu+epsjeVT3eQhfuxL02eukjq4Oluyhu5Xa
	 ke2r+7XpZhHXxC4+XEo9AKUSQgmpPiHxtLi0t+z6lLRYVoBP+E7fH8t0KXidWV9z5w
	 NkMKxAtW3WRmbNuTz9CeAvTc2Sj9raVNX0Dyxknk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+1bf8a8f813116ec5@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.6 605/631] wifi: nl80211: reject ADD_LINK for an already valid link ID
Date: Wed, 16 Dec 2026 15:53:01 +0100
Message-ID: <20261216145310.323045757@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -16246,6 +16246,9 @@ static int nl80211_add_link(struct sk_bu
 		return -EINVAL;
 	}
 
+	if (wdev->valid_links & BIT(link_id))
+		return -EALREADY;
+
 	if (!info->attrs[NL80211_ATTR_MAC] ||
 	    !is_valid_ether_addr(nla_data(info->attrs[NL80211_ATTR_MAC])))
 		return -EINVAL;


