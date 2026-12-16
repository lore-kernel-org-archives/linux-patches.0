Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439793;
	b=IYSC7LV7wde3ALDiRkzbkvn8Mxcl/C9kjQbZ63OP1L6LKxb6kjAmh2+cJca4W+NwTQ9s
	 FMU9Lf2DDrCklqxYQTSedjq6i2bsryvqhLhogQlajGqvxNB3GHYXT170IGPLItiG0U/0C
	 tj2lZCj4f0QQa/yFo0utS71egDHCBvuB8eIgzPD+02hLbM9nIJj9DLZuDcCAwoZTxlXWC
	 /6RpFZzuminYutuwlGrGZUARvnqG8uwQZVMCJic0ZoiDcXzbwwkZXjUHrOW+9eailCdrR
	 tdU0P1bcPas7VZrIV/4JP3NSJZ891XUzSY17aAb4nAQtrOCDGPrU/1b79SU/GAd5ANg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bZm5ZSpeh+dwLT5t10pypV5EkGZXtF2st+hFlSJ/sy4=;
	b=wfOjTquL9v7VxonFYe+3jxfIS+3862s0V05UEnWtHqNdMRMj2A9PWOT4hWtV45Vpt8hc
	 5GZDpKgU8W77Bfr7ANWeQN7NjIogXUh+x1mbPVYkvfRQyRroVPnbeVS0QcPWZT3Dimnlj
	 er1NiMwJIqx0tuDLc2TRK8r3CTu4ETpoBplxHgCfpPy5FSwHikxGc1BSmNvUQk55e1hoD
	 1fY35ufjO3YSRVBKC/m1GJZwbPpDv+HP8PSRjeof3JQxtsfm4OGQFl3/t4HW0jCrzInuZ
	 D3xvwwLEYoSc5Wb+0Q0NUPQLRGhKGuUDFXmIdi6JcryMuS8E542pHsSD1BBYZmwOEaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zZ4dViSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1229606A31D;
	Wed, 16 Dec 2026 16:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zZ4dViSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307C81F00936;
	Wed, 16 Dec 2026 16:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439793;
	bh=bZm5ZSpeh+dwLT5t10pypV5EkGZXtF2st+hFlSJ/sy4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zZ4dViSR5WdCKyZ1HbTE02STcUPPHChD1nMQJz2qbDZM9oJmt8Q9s3+uvGwDJREDh
	 J6g3lMS21YRHfmdB4KZTm/y8hGs6vdqNheJJD/TpNp6OMhwIgHgaZJBI+CI5OjQfJl
	 +DngHOfgiiIYUB6hc4kFzeyMlOxRygA2eHnURNa8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+1bf8a8f813116ec5@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.18 823/986] wifi: nl80211: reject ADD_LINK for an already valid link ID
Date: Wed, 16 Dec 2026 15:51:22 +0100
Message-ID: <20261216145348.646849687@linuxfoundation.org>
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
@@ -17930,6 +17930,9 @@ static int nl80211_add_link(struct sk_bu
 		return -EINVAL;
 	}
 
+	if (wdev->valid_links & BIT(link_id))
+		return -EALREADY;
+
 	if (!info->attrs[NL80211_ATTR_MAC] ||
 	    !is_valid_ether_addr(nla_data(info->attrs[NL80211_ATTR_MAC])))
 		return -EINVAL;


