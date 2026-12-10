Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917279;
	b=2wS01mUttF40Khu06gT0TpbSwrXe85Epb3VcmKgOzOuxQPd0AiatI77aHC7NSEfkhdnt
	 B/K1DoaqfuYJXxM0NR4w8WwGKp7NTk77K8zOWD8EjjY/C/hrc/5gPgV4BXVt6sx2KP4bu
	 Y9PwfPJlSHQuuqjJsUQdjSZRmu3X0/W29Dp9SChzbG2VQLRpMjzMB5Pl3Dqu78J2qRk+g
	 B7wYhlC8tki16mChEB/mgAupLr3mY3eAt4Uo1iVKYKM2SNxFhOEZi3heDnJVSmxrM3moC
	 KSz8lWMR/AiLRPhxz+KfSd/QmeCyf2YIaQi6KGUNT4mVCbopaXhuTJtsyvDW+oNOI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t+aF6Q3wmM/BoQsKBBeMVm9CAIBXZoJs6Zkz5MoWq7c=;
	b=vJvhvXkjhQWS/sQysKkb1pwPeWyNJz2tn9hS0yDD85pJfBe4GNwAaLRGdCKk4+seK9/H
	 O4fHZlREk29UIhXjHtm4BJ/bb1+06E45KP2m+rQE0j9evLwF7k1KzrOnqhs6WcLQQ2bNr
	 huF1Uw7ttXNAk2qC9c2QfSrm1rMkn8t1pHvnOCTP204KjzcJN9YJmBoVOsDAGwSHfNwad
	 H4jWmlhSK2X7aEd1Ph1gIF7UarUek/+aNahkQIHyx4YYA8fcBmBbERNHhPvr14iyXjOk7
	 aK6TszKzW8WOZAwpzZwvrWJAcEmNIYkcBqpkDiHL34mGbxxbi8n2Nij9TIL/BUn6/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BrOmrCyW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE84A606A693;
	Thu, 10 Dec 2026 15:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BrOmrCyW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03D981F0092B;
	Thu, 10 Dec 2026 15:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917278;
	bh=t+aF6Q3wmM/BoQsKBBeMVm9CAIBXZoJs6Zkz5MoWq7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BrOmrCyW2bI7AhLIZlDAlzbR+PQ1OypE02EjuvpxX0/nU6LJ5GcB+wCD+nc+7yr45
	 NYnWFSyhpwxqK4nRQJChVyQbzr/GDtvD/2rjnLmXhs5hqvjSgfPJPoT7xjykt3B7xd
	 7kyJ9kYfvizoUkEl4iesUhlFrwYSSxxn0gLSqTHI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 172/443] sctp: keep the port of a bound socket when adding an address fails
Date: Thu, 10 Dec 2026 14:36:15 +0100
Message-ID: <20261210134024.645839698@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index f6ed2b2e86d3c..97ae4dd2f0757 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -418,6 +418,7 @@ static int sctp_do_bind(struct sock *sk, union sctp_addr *addr, int len)
 	struct sctp_bind_addr *bp = &ep->base.bind_addr;
 	struct sctp_af *af;
 	unsigned short snum;
+	bool bound;
 	int ret = 0;
 
 	/* Common sockaddr verification. */
@@ -465,6 +466,7 @@ static int sctp_do_bind(struct sock *sk, union sctp_addr *addr, int len)
 	 * The function sctp_get_port_local() does duplicate address
 	 * detection.
 	 */
+	bound = sp->bind_hash;
 	addr->v4.sin_port = htons(snum);
 	if (sctp_get_port_local(sk, addr))
 		return -EADDRINUSE;
@@ -482,7 +484,8 @@ static int sctp_do_bind(struct sock *sk, union sctp_addr *addr, int len)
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



