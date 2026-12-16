Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439406;
	b=KtYYMeu2mo8xbSx3YvbmHFs/jNsfer23ESFB3y5ldxrT1H2X7FFqpotYTeQu3T4fmgCn
	 yLXQYpsQR58iubOtl47R/XGJsg/cmgefgxv9NDee0WJPj1sTJJmsqSsmIjnch95roUpQl
	 hW1NsxfdwsDJzUTMl0kGx2LWbATmJuxSUl1ByBrOme2ByEXSchsmoqwZ5OS4Jf7gIoLuW
	 t6w8Jw8vsOwuPUmVZ6ietjPCE7+HOgoXRDnpUheMrufaixjg4cNWRJttVIlwxGFHLEDqd
	 +pXCU1twrms0AJBQSm8oBQ7u199rCkqr4kZKXqn15cJkxLZL6We8yOzUNYicob65fDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJP0WXtXoH9SzDe6VGLxyohGlJMnX1+n/ZX7f0YJjnY=;
	b=RVvW/rNQEuVuHOFhRYnlMWaAgacy4Cg2ZbLrgJW5r9OB8xvXUPcgmAj0/RHEWroO7gQM
	 0CvuSNwNEyoGLltrTSJPGq9Pgv/ICFJniiF2KZGZkgokCr3a7ApwaACP50t0Ujbi2qsHH
	 89ydQukz1UeUOAkM38/xhXgntzzsn0Tyly41rz1nFMX1TQyrgvhBWNH0yyMiH4sSyxgJN
	 aygBaTXNsk4zXbaIo4qFK2qcHy5HTpu/6qmWnyTK3k0AxI1aF04AF3eR65Mtl9k69KyB5
	 7fxFGAfb9PNAq7UAZ4EkYPNTYXPrkrBtGOjkuzFDvg6AlYYcrCGNb03djfYxAIpHu9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fa0B49KN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F11606A321;
	Wed, 16 Dec 2026 16:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fa0B49KN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12B4D1F01562;
	Wed, 16 Dec 2026 16:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439406;
	bh=RJP0WXtXoH9SzDe6VGLxyohGlJMnX1+n/ZX7f0YJjnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fa0B49KNFFSlASkGvPDcVoW2hm3EfBq3GOEbndIajvA0ZOvfD+exe8qC6zKY5FJk+
	 mO9NElXGhtcsEyxeiDzmWxQT3Sn/MWtXPkk1t/U7GazJClcGkSsXhwbBpYVppC2dKW
	 jrkzUjqlYSLwTRNjQcftmpanQsqHxlEQI7vJ9zQM=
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
Subject: [PATCH 6.18 687/986] seg6: check segments_left in the pulled SRH to fix an out-of-bounds read
Date: Wed, 16 Dec 2026 15:49:06 +0100
Message-ID: <20261216145345.374483724@linuxfoundation.org>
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


