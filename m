Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386654;
	b=0w1oCUG0mfHbOT/SwBtXbPojZ+ZX/sszy2xSChdrWRnEJkO2SY1s37mDabdKde4dUO+/
	 0eJLA3E4NPDKOSoQ3cku/3/7Jbjb9OqQs1ao7jpzjlt3VsCokfUibf8Ch8oI9QQmOC0Vm
	 cLrvu6ekO2YN7ZNUMsEVKI9k5HDuS1245g0ZpUb4rhmURm9mwe0OJXoENKM4NZWIwk429
	 TtW8r9Wi9uuVsgtXNM6r1FdEJ9/8D485jpwAAlN8anOxDe/pQhnRvbuSJwFSpSXWt70UR
	 rvZ1yXFr9J6yXAxU1bTSAqc+WMxKQYOgMh42X8FWNAbPrk6t9bKOqG9fipBeBs5EdXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OOgEtUgMCmcn9l56d2GCyWUypKEvRSu9UuNh0nwbY2g=;
	b=sLVk3Z68DXgJZeUYe240H1LohAQMT+zFs7INa66XzUlWyPubj5jBuWa6Ij82D3LwKfrn
	 tqWrU9kGiV2/5lboTGLUVP3UbfUS0qudVEd/1t4huzO14VgOgnM2qlnnzHWmBPvWrkji8
	 D9L6kUhWs0Bi7QLfdEtVLAN+gqJBRHKGbIuaEmMVyj0WSw+0FDDbGxi1iDTd0lLasBqDG
	 +UoF81CSNBkKlunNTCINdOs7eaWV5Dh+eY/Ym3AnXa8TktMGFdS4ZYeZUUDqFvgEs4l/Y
	 /qqTSRHvIK27/au8FnSS7dBC/5Wl434ott7CQUamWk0UMUb460vlkaOjK3MAMEQmPuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uQrYDL6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD388606A339;
	Fri,  4 Dec 2026 12:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uQrYDL6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565D91F000C2;
	Fri,  4 Dec 2026 12:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386654;
	bh=OOgEtUgMCmcn9l56d2GCyWUypKEvRSu9UuNh0nwbY2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uQrYDL6oHqbY30Oo/yBY45wnSk0LMUi/ba0FF5M34w3BSzGNp/Tbmu2ySmhbOgZ/n
	 XGbmV6hwNwtuDjwsiSDnfgzGHfwrQpEhL+LySlqd30w+/VHXo3CJmlechxZvH/9R8n
	 K1appfbLyjLKFMVRv3eB2H/B7wmN1C4MEko4mbYY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 1055/1167] ip6mr: prevent info-leak in ip6mr_cache_report()
Date: Fri,  4 Dec 2026 19:08:02 +0900
Message-ID: <20261204100729.676584905@linuxfoundation.org>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

commit ea538b5790eed4f042ea787ea761cb1a695f8138 upstream.

The non-WHOLEPKT branch copies the IPv6 header at offset 0 and then
appends 40 bytes with skb_put(), but the mrt6msg is written at offset 0
after skb_reset_transport_header(), so the appended 40 bytes are never
initialized.  They hold stale heap contents.

The report is queued to the mroute6 socket and copied into the
IP6MRA_CREPORT_PKT netlink attribute, disclosing the stale bytes to
user space.  The stale bytes can contain kernel heap and image
pointers, and the report is reachable from an unprivileged user
namespace (MRT6_INIT in a new netns, plus the non-root
RTNLGRP_IPV6_MROUTE_R group).

Use skb_put_zero() instead, as the IPv4 code does since
commit 4f34002e2e376 ("ipmr: prevent info-leak in pmr_cache_report()").

This issue was discovered by Tencent CodeBuddy Security.

Fixes: 7bc570c8b4f75 ("[IPV6] MROUTE: Support multicast forwarding.")
Cc: stable@vger.kernel.org
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261112042415.617221-1-bsdhenrymartin@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/ip6mr.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/ipv6/ip6mr.c
+++ b/net/ipv6/ip6mr.c
@@ -1124,7 +1124,7 @@ static int ip6mr_cache_report(const stru
 	/*
 	 *	Add our header
 	 */
-	skb_put(skb, sizeof(*msg));
+	skb_put_zero(skb, sizeof(*msg));
 	skb_reset_transport_header(skb);
 	msg = (struct mrt6msg *)skb_transport_header(skb);
 


