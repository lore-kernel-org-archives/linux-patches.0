Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914554;
	b=UP3j/aAqgxKOpXtddadKNPSmHafRnJP+6xzgXRrRB6VCHj+3mp5spmOi7E7QJG2eLIP7
	 foKVhewYzsRz1syzpRJCyL55JnG5KkFLECbjlFCsGr8y10rOdYOy+APj4nQPNNfg09lGA
	 oQe3L0dOCKm06hK5QqbqRmcFDMb+fuxdgR0gogwpZ/rdKDhJqXX6uAYBx4MdzOFtJz7TM
	 cwjeO1jt8GF3x3vO0ersXHV/7jqh/oONVbNlEJJP2krUB6t5M8BWKY0XvAo85JGTLY4Pp
	 xBar9VDOvvbDR2LFNTqybqbOjCKkOKKYlqM8ATWOOzfaau/y6batXxeT9sVmzPyj0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q1RF5+kVREfaQGeCHy/I2tgFnGHn+mm2mPjuDVwd9Ng=;
	b=CANueHZCCmrZmshSXXeSdZ/mQEzvUKFR/bBWqMzCpwGDzwZelsJpYRg2KCUlqchV61nw
	 tonyTsrA6fgm1x/S42P1ZG2jsrAsZuWb/JQ6ynZC1hkpKzcnEAiaog7G4goXmPh5nqy8U
	 cjR/6ubMdXaTbb3dxf0XCYdlk9QWa/U7wVtUdtAMvBjN5rqY0+PXAr+s7n4rRm8IhDoO/
	 xRSy8FojaszMXYacmfblWdGCkhbvnXFMTZdH9pzh6iis9YS7pKwcyhboOuDWRnEk2y7lt
	 cEAJJ/tLht0ggJX61kUJHH0o79xTzmWTwMtx/kO3uB78ni6SRYVSUYvUXr0henKDESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQmU1IGC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29F3606A330;
	Thu, 10 Dec 2026 14:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQmU1IGC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149311F0092B;
	Thu, 10 Dec 2026 14:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914554;
	bh=Q1RF5+kVREfaQGeCHy/I2tgFnGHn+mm2mPjuDVwd9Ng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rQmU1IGCauf7XpmsO1w9cVOBxEnEMmkgQzt4iNanE6vmJRyPktZnSlDfL4x30SY9B
	 MBf3CzAXNQGfpQOlgtYmpFVJR3gcQhBIsP7PWhAYmIcD17xCUMzGIKN0GDdGm1sRZc
	 l6DAvDGbr62zkew+CZNVuvRDWmVDeX/5ZHBhsMBs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 270/592] sctp: keep the port of a bound socket when adding an address fails
Date: Thu, 10 Dec 2026 14:35:41 +0100
Message-ID: <20261210134039.325882431@linuxfoundation.org>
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
index 82612c1983da4..20e9b478ab598 100644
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



