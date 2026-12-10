Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914435;
	b=JLwuFP58ZYk1H7HFWsVCC+UE4Ny+kw0N6h8eiCaNflGg1Vge+o0gGAG2hL3yxmnOwrva
	 RWK1PSGeEyN7aflAfRWbVfGqNldnYT7q5MxNd1QMvZRQ23EYCP6AV4/c5PXkdAlIHORMO
	 n64HrLROi0Ck0Jn18eTYb+sKNXAUQKTU19qcCUtcTBCFaUTQaXuufX7pYKW1YU4Pezqvq
	 puR3CPjFIt0Fzsy0+IRZnW4tQcka+deuknaC0dBK36woTZIG1qur0x/V+Bn9kIaMcbg+s
	 N+VDhdqALmIwGi6cxlEyIF73oqpxDItoRFwLevsO9wwL05zWv3sBHDmgdyA6lrdJ70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=duDLNUP9u7CxLBgUxfmnuJco6y6lafV1X5NO5uWpsm4=;
	b=W8arN6UxJFd9lNU7TNEj2QAwoJCGMJIfH/DzoD4Tvwb6VjsXiau/O0+A0FbJSm7CSanO
	 07/nyZIip0yOd9mtSZMgUfEXMWIVK1wSS6M7CB9ej64Yknf5qEQZTmwttxz5qWTlHA0Pc
	 Lz8spJ+qWRfWcBJ4UReD5C7PBf7ifRPLht44JBeAVWtyyTQHiO3ukjh6HDDJq7s0mnnVp
	 AvHh1TolNQmosBh6LkH6cdyaxIK8aEUZk3awfIKNZJB+67eFoqi0qJBptrJnjrw5r3luw
	 k6aD/d8msFApjqjI4A8yHoZ16ZLu0j5u+YiEiKJpS5Bx8q7QAiyizi9KuM3H0ll7bag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="R/wRrcZU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C22606A31D;
	Thu, 10 Dec 2026 14:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R/wRrcZU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08E3A1F00936;
	Thu, 10 Dec 2026 14:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914435;
	bh=duDLNUP9u7CxLBgUxfmnuJco6y6lafV1X5NO5uWpsm4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R/wRrcZUj0a/o5THjp+FGUZH9quYKkMNFG8fuNoOrrctFwzBMYn+Kk0eBTzIRNZX3
	 1Ls57RLSrnvCVyvGV8XlurnOdBRJvyVGfbrCtD8teGFQtLs1rq43BWgigVvW8s039x
	 0GsdhsznU8wDje9XogkSpaRwZ3GPTwezN51weAh8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 228/592] ipv6: fix MSG_SPLICE_PAGES with a dst trailer in __ip6_append_data()
Date: Thu, 10 Dec 2026 14:34:59 +0100
Message-ID: <20261210134038.253822058@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 65a5f7c295298..855696ba0caa5 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -1712,8 +1712,6 @@ static int __ip6_append_data(struct sock *sk,
 				err = -EFAULT;
 				kfree_skb(skb);
 				goto error;
-			} else if (flags & MSG_SPLICE_PAGES) {
-				copy = 0;
 			}
 
 			offset += copy;
-- 
2.53.0



