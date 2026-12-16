Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436185;
	b=uDP4MO8mWoWEsbpurAlH8HP/og4pzims00KttAuuJ9r3Vg2Myvekem+XKK8wz0g/pjzZ
	 HxM6C1dLAGZh5eUJPv1YxwENgydQePG1vr+oPk/TTy0ozIORZfLQIbR1TPCyYzsQjneU8
	 z/ipsTUkR71SnyraNOutT0WZUSEYYCAsq/AmNQiWroPTU10WLA8pZaI57C1NQrxZOWy8Z
	 aaI3vy2lKuXX3i1HaeZMCYAT0KYS+nBSiqa81nwmoaxygN0kXnaOYxtRIyvtbSLx0M0cx
	 qsG1DCC7ig0TiWYGo3i3hTAS6xV/EEt5cm0IyUgef2/nSjuGBpAcDCpqkxzH0qoDoSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436185;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EEoZ6wcsGEtUgv5+c23Oq43aG6I+ul1T/zFhcEFu6M0=;
	b=XW86jflzUj0+eobyUJ3mYGS1Fy5T3dKqOgOg0T+VXhsHGizY0kMrs5O3KYHD8uCpCl9T
	 hJbi3uJqkggW0CtuSnxE7ifGjYrAFQYfACpGVD14DQgpksuTvrMcZidlnjaJ++gDKvjPY
	 VyXfuONBwO3y1gYIzQ0DohN+o+sfaOXrq+jNlLDc+BTGPP5o4kwvhOqvFVIOZfqZNLzqc
	 1tIQKq+qJrghU/Z1MdbzmI5c/d5H3sX99OyJKY8DgW9VUYmz7KssgdvgVezZajuEEW9yE
	 ZM9uvP/T9AUg/NFaFB3dgHE7LYVHjABrS1J/HEGXtNWOrc+Z/jhCkdAM0kZJrA6IvxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u6kOGdiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041BC606A321;
	Wed, 16 Dec 2026 15:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u6kOGdiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58E711F01562;
	Wed, 16 Dec 2026 15:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436184;
	bh=EEoZ6wcsGEtUgv5+c23Oq43aG6I+ul1T/zFhcEFu6M0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u6kOGdiWFuOaa0xzLHRL/qg3estcI6m88C4WE2PBbt20FlXb0t61w8I7TI8RwzVyH
	 nelL63WDUTpaaAYf3JY9oPx3QmNY3ZFFfvzVCDv7Kk9Dv7oU/c3mW2BfYScRyTIrai
	 7kOkQ2+phryTwAqlWJyKPcCcfX7ivAagHwR7VYMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+3d9e2c65bdd43a254924@syzkaller.appspotmail.com,
	co+0b5d5f4d3472df53@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 7.3 0965/1124] wifi: cfg80211: dont parse the SNAP header of a too-short A-MSDU subframe
Date: Wed, 16 Dec 2026 15:51:46 +0100
Message-ID: <20261216145406.983417685@linuxfoundation.org>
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

commit 1ae7fe607a117e3c3c6e30e485b8c0c026519458 upstream.

ieee80211_amsdu_to_8023s() bounds a subframe only from above
(subframe_len > remaining), so an associated peer can declare a payload
Length of 0..7, yet ieee80211_get_8023_tunnel_proto() always reads 8
bytes from frame->data. With Length = 6 and payload aa aa 03 00 00 00,
the rfc1042_header match succeeds on the peer's own bytes, and the two
bytes past the frame are copied into h_proto and delivered up the stack.
The frame length sets where they sit in the skb head, so the read is
aimable and repeatable. Injected over mac80211_hwsim (init_on_alloc=0),
the delivered EtherType is stale heap content instead of the declared
0x0006:

  aimed at object offset 410 -> leaked 7372
  aimed at object offset 410 -> leaked 3d31
  aimed at object offset 414 -> leaked 225f
  aimed at object offset 418 -> leaked 7573

With this patch the same frames deliver 0006. syzbot reported the same
read as a KMSAN uninit-value.

Only parse the header when the subframe holds those 8 bytes; a shorter
one keeps the 802.3 length semantics it already gets on a SNAP mismatch.

Cc: stable@vger.kernel.org
Fixes: eaf85ca7fecb ("wireless: add ieee80211_amsdu_to_8023s")
Reported-by: syzbot+3d9e2c65bdd43a254924@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3d9e2c65bdd43a254924
Reported-by: co+0b5d5f4d3472df53@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
Link: https://patch.msgid.link/20261124083327.2037092-1-xmei5@asu.edu
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/wireless/util.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/net/wireless/util.c
+++ b/net/wireless/util.c
@@ -993,7 +993,9 @@ void ieee80211_amsdu_to_8023s(struct sk_
 		frame->priority = skb->priority;
 
 		if (likely(iftype != NL80211_IFTYPE_MESH_POINT &&
-			   ieee80211_get_8023_tunnel_proto(frame->data, &hdr.eth.h_proto)))
+			   pskb_may_pull(frame, ETH_ALEN + 2) &&
+			   ieee80211_get_8023_tunnel_proto(frame->data,
+							   &hdr.eth.h_proto)))
 			skb_pull(frame, ETH_ALEN + 2);
 
 		memcpy(skb_push(frame, sizeof(hdr.eth)), &hdr.eth, sizeof(hdr.eth));


