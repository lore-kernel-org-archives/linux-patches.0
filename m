Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444050;
	b=ShUdnV0cUFH+QjUQQcYiD46wHd4pwCdcNLwgtm8F2mU8e/Omp5lviCE7KS5RF1+sYA7h
	 CCG0nC3XsmOIew6GdM/gjphEHv8Dj5AnT+gN0KAypPsv6fghL2bh29M4EMxz2se0ojWM5
	 EeqTT+2hF09pS4BxX1rSE/lyvbnxXf36iTvJvExDFfrgMWop5B9DAr/Y6tVBft622bhPp
	 iRzKAAjgdw0S5qu+kxcK31Exg3pTsA/XB+fVDHCVE8/mj4+XVgoSRjp0F0hshNI0Xlvft
	 9cZM/j5bDwiS5Ef2JT61OP4q+MYCViHXaeaIs2bQZwlVslI+kIyVTFF3SGHp8zUsc5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZMTqdm87RYcXU7Ok3pdYkANaTDEF71yUl5Kxa8dqp5E=;
	b=orSa8O/mjGr6FU3fQUVvdAHyn39q8hSVXkQsGJA0Og2oGaHzTDFoufN/NY5rNu3cz1WC
	 fS3i5jKyssaq/dXNv0YuuL7BDEupWXybMxwpA/YJMWNRjMOeEs8v0JyvhkHYmBYNGGu/I
	 ZoKe5ppapUXH+lGcCoj/P0SCXRvkHTUvO5KO3yO0JtwK+O5dilEt0wKTblAebXnbBaCCb
	 D6ynvfCVtspjpI1ieppiH/Y38cTyCVTvhJwQMweBLObRqJnlW0oYx9+xSuc8pMU0QDar4
	 aIHMaXKXbYiuYPbBh0lcqbBxq3RmSZ9CPgQi7vGFH8YnichAcrLSVwJVW5MZ04wsYtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KxOerZD9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15F3606A336;
	Wed, 16 Dec 2026 18:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KxOerZD9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311B11F00936;
	Wed, 16 Dec 2026 18:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444050;
	bh=ZMTqdm87RYcXU7Ok3pdYkANaTDEF71yUl5Kxa8dqp5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KxOerZD9s1G/Ue/BkbnuA8HRaABqwxP66Cbb2x+aHZhozqyYaLo7mOCNJyalozySC
	 xosbkK0L6YPPpupZz6Y7/3OE9ckyz73ZaOT5Yc8sCrYRMpmx7RRlkYHqZezqlUsgp4
	 ytBf9ajCLEf+MbJy+zi2MixNkl3AsZVRG2r5oksQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+3d9e2c65bdd43a254924@syzkaller.appspotmail.com,
	co+0b5d5f4d3472df53@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.6 603/631] wifi: cfg80211: dont parse the SNAP header of a too-short A-MSDU subframe
Date: Wed, 16 Dec 2026 15:52:59 +0100
Message-ID: <20261216145310.273342321@linuxfoundation.org>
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
@@ -949,7 +949,9 @@ void ieee80211_amsdu_to_8023s(struct sk_
 		frame->priority = skb->priority;
 
 		if (likely(iftype != NL80211_IFTYPE_MESH_POINT &&
-			   ieee80211_get_8023_tunnel_proto(frame->data, &hdr.eth.h_proto)))
+			   pskb_may_pull(frame, ETH_ALEN + 2) &&
+			   ieee80211_get_8023_tunnel_proto(frame->data,
+							   &hdr.eth.h_proto)))
 			skb_pull(frame, ETH_ALEN + 2);
 
 		memcpy(skb_push(frame, sizeof(hdr.eth)), &hdr.eth, sizeof(hdr.eth));


