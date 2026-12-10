Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912324;
	b=QzxMwJZNXzQOWcStr48dysV2OSWn8tNLz+nUV1p7XykcubaNPNVkaFMqMKpWUtlovxS9
	 NlZ0H3uaadlrraWOc1mx0KOODxzG2GBv12GEUMkINww+k3Q6taUEYX9TYYvCMvBUtPomU
	 3ej9PDQPLjPlC2zf6EyAOL7T81XUNuTHKq1ZAhaoSkOIMhPsBczJYHTSOz7+MrPJLik5X
	 n7J5hCbmQwDZtauSWqgEmtM80IyUY3A78mp3nebOBCZ179TUWllWaWhP0AvayLEOoIgkV
	 RVXEAnJrUXGeWlV6/p+MrI8XzAiTvuoyRhJBVdhByBg1FmMy2YpRI4RHjS7WCDTMojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=911VhKi0bmalc+8sWz3uoAbrmhVEG8PJDKc4y36BCos=;
	b=PtRs6CdODawyiFMN//QDfrQrvu7x1efH3aqpIfcsWj69Jpq8c07u8GaBSHKztE/xSvqt
	 Q8CytqJ5O+oicLTIqHjZ5HN0Qx+wzs1c8brfBiSDyLWCUMSeLkNTRETqTqP9yte1KH7RO
	 uuP15mpNkyhvcRS+c73PFcGKvIUlEwOA1EQiru9vGBXP6ST68ChUb8fBUpRZeFbDp+6t/
	 0qPGWGGmTM81CYvbA9Uw4PECDoHp/sEswUJTHwxH9INbIubgtumUOAVmgEtOLkczE96bw
	 CpPlyIePiebEtMBc9HDdY2hLSUhCPJqrhWHZZwIPTgnQhIQuGVE+ecF6f6DaFuSpUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lt4omM0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF74606A31A;
	Thu, 10 Dec 2026 14:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lt4omM0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 436A41F00A04;
	Thu, 10 Dec 2026 14:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912323;
	bh=911VhKi0bmalc+8sWz3uoAbrmhVEG8PJDKc4y36BCos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lt4omM0J5QLtz0JZMGOoTIibJoknMrKjtRULXB2/27dqaoJtSA+DugHLFgIhvc8H2
	 gu+TO28Z28PDxiJ/1T3vqREjJsdfO+eS/yKA6SsviNAbQfCqY5wCU0mdGGqrvijN6a
	 2d+0AAFM2/eOqyr83XYo96ugj/kla8osTckFa/Gs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 267/588] sctp: keep the port of a bound socket when adding an address fails
Date: Thu, 10 Dec 2026 14:35:39 +0100
Message-ID: <20261210134038.964616429@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index f943fe0924c30..b261b96ad1118 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -419,6 +419,7 @@ static int sctp_do_bind(struct sock *sk, union sctp_addr *addr, int len)
 	struct sctp_bind_addr *bp = &ep->base.bind_addr;
 	struct sctp_af *af;
 	unsigned short snum;
+	bool bound;
 	int ret = 0;
 
 	/* Common sockaddr verification. */
@@ -466,6 +467,7 @@ static int sctp_do_bind(struct sock *sk, union sctp_addr *addr, int len)
 	 * The function sctp_get_port_local() does duplicate address
 	 * detection.
 	 */
+	bound = sp->bind_hash;
 	addr->v4.sin_port = htons(snum);
 	if (sctp_get_port_local(sk, addr))
 		return -EADDRINUSE;
@@ -483,7 +485,8 @@ static int sctp_do_bind(struct sock *sk, union sctp_addr *addr, int len)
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



