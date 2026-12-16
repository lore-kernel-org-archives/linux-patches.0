Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443812;
	b=dHZ0kwO+pCXFZe+yWfmKHgkkjQ5LS299hf05EKCe+awTTctvq/gUbqcKB3kC6jpZsT8V
	 fTaz2SWhsd56oMO9Zi6vv96h+IoUu0dZdTD5AT9k1b7tduop6mZTQ9kKQgd8jC9D9RaCA
	 DG5HmASue34uRxX1sWsFcApAAyWfFFJx1kYPO67QsSwXx2oz7L2mbusK0ctur/wc59HYA
	 QxdmX82bj+EL6IwVeOoRJChLtJilWWWD4sUDO+RpbDn2wxG/kVyIt7L1j8RQFoaAAAQiV
	 vc592GpqehWIEpa7IvwI6M+6mIZSSqv90beY2qPfceabB3hXHAKJNek+jkwc/uO52Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNV4Smvqpaaj/H4wnOIGMFJmrjxqxQuL8pWk3zBt6z8=;
	b=w2a+J/apYGYwcGuhw7aOPY7nhrFDDuAFVdeASRmjKIR6jy7zogUVzlZmBSFXht7y17//
	 EYeDmgRBqHzvnQ/KPQtul9DURkx6YKdBWwej3EIUX0y5/fb+eDVRFVqtYJ2Q442wYSsbV
	 8/fk1x6DRd+PryxCqhVC/NzjuE5ZxtT+pfAZs4yKiyDjiyDH/ScqDu0Hd4GMdYm0FCn7r
	 dHGXxSO9NsQ+PfKr37/S7SZK+fBBBFmE8DhLdkaf/YXG4C5Oqbo0UBsM6Ky8XiF0WlsVq
	 K00jHDRT+E93XFlmS0n7JgyUxxZ/J8HUWt8+OryaaHGnuZ4eOQ24h+HTdv77m4BiZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=likQJI5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6D1606A31D;
	Wed, 16 Dec 2026 17:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=likQJI5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895411F00936;
	Wed, 16 Dec 2026 17:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443812;
	bh=NNV4Smvqpaaj/H4wnOIGMFJmrjxqxQuL8pWk3zBt6z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=likQJI5G4eWt5ED2lgwxoabTx1xsiy0QCyCTNeZbZutjN5b+puwefNDUUZdChCuD4
	 ZcKnFjd9He+xsb2hZNKK5Feikhj6vx0CMNJb2NGdWCenF2xATuQjF7+6BBSHbQBctv
	 asYWA0SpUU37WIE7JawT3dwy56I2bSZqFuSrDV1M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gabriel Goller <g.goller@proxmox.com>,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Justin Iurman <justin.iurman@gmail.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 518/631] seg6: check segments_left in the pulled SRH to fix an out-of-bounds read
Date: Wed, 16 Dec 2026 15:51:34 +0100
Message-ID: <20261216145307.961216501@linuxfoundation.org>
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

From: Juan Agustin Niccolini <juanagusnicco@gmail.com>

commit 229a3df3965f65d673a40b89433518812091eee5 upstream.

get_and_validate_srh() relies on ipv6_find_hdr() and IP6_FH_F_SKIP_RH
to ignore a routing header whose segments_left is 0. ipv6_find_hdr()
reads the field where the packet data is, which can be a page
fragment. seg6_get_srh() then pulls the header into the linear area,
and nothing checks the field in that copy.

A sender that can still write to the fragment, as with an AF_PACKET TX
ring, can change the field from 1 to 0 between the two reads.
advance_nextseg() then decrements it to 255 and copies
srh->segments[255] into the IPv6 destination address, an out-of-bounds
read 4088 bytes past the start of the SRH:

  BUG: KASAN: slab-out-of-bounds in advance_nextseg+0x2a7/0x2b0
  Read of size 16 at addr ff110000128e9030 by task seg6_sl_race/289

An unprivileged user can trigger this from a user and network
namespace, with a seg6local End route and a TX ring on loopback. The
16 bytes are returned in the ICMPv6 error sent for the new destination
address: a kernel heap memory disclosure.

get_and_validate_srh() used to check the pulled header. Commit
fbbc5bc2ab8c ("seg6: ignore routing header with segments left equal to
0") replaced that check with the lookup flag.

Fix this by checking segments_left in the pulled header again. The
other SRH fields are already validated there, by seg6_validate_srh().
A header that the lookup skips is still skipped, so a packet with a
second SRH is handled as before.

Fixes: fbbc5bc2ab8c ("seg6: ignore routing header with segments left equal to 0")
Cc: stable@vger.kernel.org
Reviewed-by: Gabriel Goller <g.goller@proxmox.com>
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Link: https://patch.msgid.link/20261202063404.6809-1-juanagusnicco@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/seg6_local.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -235,6 +235,13 @@ static struct ipv6_sr_hdr *get_and_valid
 	if (!srh)
 		return NULL;
 
+	/* IP6_FH_F_SKIP_RH makes ipv6_find_hdr() check segments_left in place,
+	 * possibly in a page fragment that the sender can still write to.
+	 * Check it again now that the SRH is in the linear area.
+	 */
+	if (srh->segments_left == 0)
+		return NULL;
+
 #ifdef CONFIG_IPV6_SEG6_HMAC
 	if (!seg6_hmac_validate_skb(skb, srh))
 		return NULL;


