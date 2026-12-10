Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910969;
	b=sKEaUx5gkIue8Q2ueFnt4WPtUixlCl9SOa12XI5JJ9ROYOQS8NPmmED2HrlY0DASAbhe
	 pieLLoNEDkx83CANGaYJMysQanuXZICYIeWtLWtt89kZ+lhXb0LIpfhw2CGx7i64fFacF
	 QBJLmWML8IC5TbZdie99TTshgweHGZ2ZB9AUgLSxbBm3YZqzEpMyOgmK0VKT6D8aVeJr7
	 v97aa4xwRANQfy+ZPuKOwPlbSYM3BDBRYs1itY2i3yJfCkFmSEV5uuCstnOH9zlrxyoNZ
	 cqYVlhnYnGRXHlar9pMkTED02nmeUkzQ5EUmtOZ85YCZ6fRp14cpsXDPsJsXfji56aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQfRE1j1moWKUdFOW8W11Ug0JuGPYJV6Vy5bdWNFuFE=;
	b=yKVzBnLK2hq/pmJVqFrH8fhv7k6GSBCisYljIYNKC7By0X9lEbPPJB187TpqS4eR5FPD
	 jPp/GWr6+SrdOKK5kZhuBHirXVKgjCmydUJFdgoK7zdAFRFJ2Qg89qB6JPv1prshEFG0m
	 PCoqwrF1EqazMiZLLf+Y3AkGn+o6x2us/7GtlrO4zAss751ohGDV2S68rQx8llpizNy6C
	 2KV8+q38GxEoNhtPugDuh4C4Vm65k0CIzkySHxeRq3xoxR3BzYi0j2097bFsvUWB/ohzr
	 pTx+YIBdi9aTtw26In0Q6hl4ZX9nwO91ktnzAtNDX8TZjpzdbGQNasrZZoSJmy9t7hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXpWK+1g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA570606A339;
	Thu, 10 Dec 2026 13:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uXpWK+1g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D160F1F00A06;
	Thu, 10 Dec 2026 13:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910969;
	bh=jQfRE1j1moWKUdFOW8W11Ug0JuGPYJV6Vy5bdWNFuFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uXpWK+1gXxyI7k3mlzLkgBw58BL8f1yBWaGUC/DChbwMGVjmwCjhA9xje1cY9FRjq
	 U2eXwUAV52QC5Vn61UOfsa4v73yuNa/DOP6c/4NN+XCD7OkYIpdp2rtS/kuE4uy4+6
	 BQ5dcQQfvtrPPTwuMUVuACcRMXLqqnaTrTUFVumE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 301/509] sctp: keep the port of a bound socket when adding an address fails
Date: Thu, 10 Dec 2026 14:37:28 +0100
Message-ID: <20261210134031.330462328@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit a0c304e6db0f8e54831369725c305808e385e91e ]

Since commit 29b99f54a8e6 ("sctp: destroy bucket if failed to bind
addr"), sctp_do_bind() releases the port when sctp_add_bind_addr()
fails. sctp_bindx_add() also calls it for each extra address of a
socket that is already bound, and possibly listening. There
sctp_get_port_local() takes no new reference, but the failure path
still calls sctp_put_port(), which unhashes the port and clears
bind_hash and inet_num while the socket keeps its other addresses and
stays listening. listen(0) then writes through the NULL bind_hash, and
accept() of a pending association oopses in sctp_clone_sock():

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:sctp_inet_listen (net/sctp/socket.c:8723)
  Call Trace:
   __sys_listen (net/socket.c:2016)
   __x64_sys_listen (net/socket.c:2021)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61)

Release the port only when this call took it, that is, when the socket
had no bind_hash before.

Fixes: 29b99f54a8e6 ("sctp: destroy bucket if failed to bind addr")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Acked-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/179560159232.2963157.3418291084812904092@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sctp/socket.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index bc68af88e2710..519063833aac8 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -420,6 +420,7 @@ static int sctp_do_bind(struct sock *sk, union sctp_addr *addr, int len)
 	struct sctp_bind_addr *bp = &ep->base.bind_addr;
 	struct sctp_af *af;
 	unsigned short snum;
+	bool bound;
 	int ret = 0;
 
 	/* Common sockaddr verification. */
@@ -467,6 +468,7 @@ static int sctp_do_bind(struct sock *sk, union sctp_addr *addr, int len)
 	 * The function sctp_get_port_local() does duplicate address
 	 * detection.
 	 */
+	bound = sp->bind_hash;
 	addr->v4.sin_port = htons(snum);
 	if (sctp_get_port_local(sk, addr))
 		return -EADDRINUSE;
@@ -484,7 +486,8 @@ static int sctp_do_bind(struct sock *sk, union sctp_addr *addr, int len)
 				 SCTP_ADDR_SRC, GFP_ATOMIC);
 
 	if (ret) {
-		sctp_put_port(sk);
+		if (!bound)
+			sctp_put_port(sk);
 		return ret;
 	}
 	/* Copy back into socket for getsockname() use. */
-- 
2.53.0



