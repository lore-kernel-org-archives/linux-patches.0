Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915966;
	b=nirW8JYEwutSkniVf38XQIGRcfUxxZFey381/ZdYpvsS3THJxKjTfvWJ8PWVzRv9FlD7
	 HDv7TgXRf6g88omdErVF+FeDHSxtVdWjCJVlWA0RmZX0fZM+FLzoMI/ifCOqrMzkJD8Jc
	 XMCjK2JqDTGp5D6/0zljSC+TJz/Y4R48R2N137qoT0zci1Ng9TKkVxZca6otXTqAumtos
	 KaCi3xCgpzKe4oCsc4BTVJtoY12r6W1xfyeP4pKL/xHQSIS9rMsoppsWR+D+L2K7njAQf
	 3FfXFlywLWPg+mIGuWykBGl8KLQ13wYiEPyBLqWwOLOgqmRYXsC91gR7lX6gAxXNm+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xbgTiLsZLnn0/6OEHdweWBubrCw+qyWLlDrCYoOf8Ts=;
	b=3AO0Q6EIP2FrGZpfMUIg/pJcpepl0tM+PHcYq1rm8jLoMzt0TbKneMIrCjO4FhGsnM0P
	 MjrSX/utNheAvKHxhdvEjSY8mVFhQwj4c/KAzAyXhgL6pzJMvSzn7J6lVjcjUFlNxgmUi
	 H45Q/31zKbvIzFyOLAHuakrOvY1bFRpBr/ye219DPiZ0Svc6zhM+kVIvVddRiGsbjVGO9
	 fqE637ctlW/Mrw/kozhtjmc/GpaRDSYsA0adWnE0QgSeR/hhk2Fbu7E95fe9rq+UEGcQx
	 kNKFfnPTBWByNWJa/kY0VCqyqHVLskSeQMGTg+cvpJeNf/zIRyTkKg86iV7w1dhJrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Q6hoNWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D662606A31A;
	Thu, 10 Dec 2026 15:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Q6hoNWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EDCC1F00936;
	Thu, 10 Dec 2026 15:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915965;
	bh=xbgTiLsZLnn0/6OEHdweWBubrCw+qyWLlDrCYoOf8Ts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1Q6hoNWPgbcT6CIoM1Vhnl6geLSfjwBqNOrFQYTBsRsYPnHYA3ohczuVVfxao7W5D
	 DlTsGahXHbvydTr4lTk/lhfJto4s/KaLLbrZ65aFFHpInChJQDjyPye9yIRvYCev7A
	 5njnr6AOntL90l7BCOyeDz9UROmah0hyQrh4pxHI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 214/502] sctp: keep the port of a bound socket when adding an address fails
Date: Thu, 10 Dec 2026 14:36:02 +0100
Message-ID: <20261210134028.890575538@linuxfoundation.org>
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
index 6abc3e473eea0..bb06c82ca037b 100644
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



