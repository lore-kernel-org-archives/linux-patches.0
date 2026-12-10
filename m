Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915894;
	b=Y8qsEukX/1iRO/xaNUXFgfDsYsI9C2yv/3SP4MHi08w3/PIZp1ql/HXGDNcLUKYtLXKX
	 7wR86ifX2kIumCPOWToc6IZMBxQ8rhfpVu3Wwi74l/K3p4D1GsmjzQkPr7Zd6rgs42fnm
	 dRTGfX8Fmnngh/vn9tE0nqmmmFuHmQNtY+DBmhXe7OhqypeLoX53mOJTVo2EA6iATcV1N
	 jCUKmVsHGR0EV8V6ULCiwUsxRiHZjY1jQUfYCp3/7/NWP8QI0zPKWTM4NMQi6J0o7c65l
	 7XB9LLHHVzrJ1Y6+HkYgbf1qAy6w4ETJhz+QCidZawtZ/9eD0qX89wUlU349PQuMl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CNzwJcexS458CZtPgMovGj7QG8ESMz6cevoO3iE1iUc=;
	b=VDXs/M9WA4z+W6XJnlMy2lIGQuAhodz7MMOvnHA1I4KQNRO0bjci1sO3R9P9ltUDGZ6t
	 CwpscQf6cJdf/eLZR0dqQacgT7upepDOVjAaPNUB5zB3CkT+v7oEcivtpZv/QzjnXx67H
	 m4cYpq4pGmpIHG4rpBCTRuHLzPKWsMeIduZJ+hfHpJylPZAPKlx7stTBAdAFnMdH4K0R+
	 qshBn8/3DWuyL13Mpf7Yd/aSli/ssbDLutM50AFM1YGvfWGNZiNpJGhihSc/3t+9C17Xr
	 0+yJ5hLq0FGABsMaj4P9QF4eIx9tgCMC1vQoZsvncWJYpPwjqPc606BcCz8jsE+9noQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rhvTFHDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC103606A31A;
	Thu, 10 Dec 2026 15:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rhvTFHDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F272E1F00936;
	Thu, 10 Dec 2026 15:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915894;
	bh=CNzwJcexS458CZtPgMovGj7QG8ESMz6cevoO3iE1iUc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rhvTFHDn23BLQFi+G9WoAsVi2ZeTS98TxNMiH4odaoE13Z2/bKcsNZ0WAALPWa+5F
	 0BF4TzaIrWgH8cmC5a4fSw1xXM2/tfQmWlpLJN4igv/btVyjD7FfdXy0aOEsLg72ri
	 8q3IaOEUsCSOIkK9n47bzdAe1cFVJqgMnKyFq2VQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 184/502] ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
Date: Thu, 10 Dec 2026 14:35:32 +0100
Message-ID: <20261210134028.080279353@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit fad0d57b12f6979bc0127f0a4f704c6d7177ca78 ]

When __ip6_append_data() starts a new skb for a fragment that is not
the last one, it adds the dst's trailer_len to datalen. On the paged
path pagedlen was computed before that, so with an xfrm dst

	copy = datalen - transhdrlen - fraggap - pagedlen;

is trailer_len instead of 0. getfrag() copies those bytes from the
message iterator, but the MSG_SPLICE_PAGES branch right after it also
runs when getfrag() succeeds and resets copy to 0, so length is not
reduced by the bytes just copied. On the next pass the splice branch
finds copy larger than what is left in the iterator, warns and returns
-EIO, so sendfile() of a UDPv6 datagram that needs fragmentation over
an xfrm tunnel fails:

  WARNING: net/ipv6/ip6_output.c:1796 at __ip6_append_data+0x17ed/0x4b70
  RIP: 0010:__ip6_append_data (net/ipv6/ip6_output.c:1796)
  Call Trace:
   <TASK>
   ip6_make_skb (net/ipv6/ip6_output.c:2097)
   udpv6_sendmsg (net/ipv6/udp.c:1717)
   sock_sendmsg (net/socket.c:841)
   splice_to_socket (fs/splice.c:811)
   direct_splice_actor (fs/splice.c:863 fs/splice.c:1114)
   splice_direct_to_actor (fs/splice.c:1023)
   do_splice_direct (fs/splice.c:1157 fs/splice.c:1183)
   do_sendfile (fs/read_write.c:1351)

IPv4 is not affected: __ip_append_data() does not add trailer_len to
datalen.

The branch was added by commit ce650a166335 ("udp6: Fix
__ip6_append_data()'s handling of MSG_SPLICE_PAGES"), when copy could
be negative on this path. Since commit 736b380e28d0 ("ipv6: account for
fraggap on the paged allocation path") a negative copy returns -EINVAL
before this point, so remove the branch.

Fixes: ce650a166335 ("udp6: Fix __ip6_append_data()'s handling of MSG_SPLICE_PAGES")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/179534083350.2499182.16621119046570934510@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_output.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index f00a40580309c..4b05b714bd84f 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1713,8 +1713,6 @@ static int __ip6_append_data(struct sock *sk,
 				err = -EFAULT;
 				kfree_skb(skb);
 				goto error;
-			} else if (flags & MSG_SPLICE_PAGES) {
-				copy = 0;
 			}
 
 			offset += copy;
-- 
2.53.0



