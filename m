Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917058;
	b=MYFcTMY3YYOHyf0Ab+/dpIxIHu2K5xbLiPGQDx6PKMUFBsosth0Ziv9dMzB+07uxE/Xu
	 rotiXJs/VvWGkTVYgqXF6PeFrMGGLtnaN9HpJzHhGyylbBD++HoSljsvUwAo9ql1702yN
	 Zm9jUlfI1Il4uQb5GXkCbn1E45qeY2rLTT2fl+boGmvFxzuqS51vVqSsOdTLj/MFXGDl2
	 tLV4CxjGQTk2SILY8/663ZJ1OzPRwGTpLl7ab5LZBwTHyHsgCnf0pdb7sQckV53Zb3Co6
	 OIy/FdXcdby+MnefYFD1f3AnKR2TdLyFiXmw+XA/H24jifpA5KDVJUd/xS7xGghD2Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hBGbsKXX8UgciRLQb6m3GlpLTFNnARbbpWDokTciZJY=;
	b=D8CBebeyPuJK6k/cY7KchXyfgc6l3iD4L+Uls3YdjHeREna+hELgZWZQhq6eZwJ7A/Bm
	 DzzMzr1+uUH+o3mOTT/eM4LZresGMiBezs4d+IntjtKilYVwD4C9bZ+3VRuQinS1YvQo4
	 rRvFoZ3DqK20f6BEtyfBI4hQDd6Si47CcrkqUYpnBlGBrI3HG6pEDN/nQe+7wn7OmHans
	 zVpWeCxaFzBhxKyDzZ6NghmFq+Z3Pc5SdrbgU95WaVq7TU/8GNlfStOnjgjDE+48hpbXc
	 paWCcLxZHiy2jtjC08X5oxFhqD8PtYkXnh58CxhfMfp42l3030mZO1varWrRl1n3mbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ono2HnQB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28642606A32E;
	Thu, 10 Dec 2026 15:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ono2HnQB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C1E31F0092B;
	Thu, 10 Dec 2026 15:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917058;
	bh=hBGbsKXX8UgciRLQb6m3GlpLTFNnARbbpWDokTciZJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ono2HnQBBqqe4mFfKs5UfZ/LGATC+NILWQg7Fi3YnVt17lZWPElAxQNxV6UhhEpvS
	 QMpm0CTEErAse4NVnkpAVsph4u+QMGSr40yiHCcffwDzETG9RqRFbaa8wxuDqqk7Vd
	 GIvqkvuqTbgniqrP0dDsP8IWLHdqF+bbtX3E65kc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Martin Schiller <ms@dev.tdt.de>,
	Paul Moore <paul@paul-moore.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 094/443] net/x25: inherit the listening sockets security label on accept
Date: Thu, 10 Dec 2026 14:34:57 +0100
Message-ID: <20261210134022.473115725@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

commit c972b41fe1a548842a262f6ea2bc5efcf413c0a3 upstream.

x25_make_new() creates the socket that accept() returns by copying
fields from the listening socket, but it never clones the listening
socket's LSM security state -- there is no security_sk_clone(osk, sk).
The accepted socket therefore keeps the security state that was newly
allocated for it in x25_alloc_socket(), instead of inheriting the
listening socket's security state.

Other accept paths (bluetooth, tipc, vsock, iucv) call
security_sk_clone() for this. Do the same for X.25.

Found with a static analysis tool and checked by hand.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Acked-by: Martin Schiller <ms@dev.tdt.de>
Reviewed-by: Paul Moore <paul@paul-moore.com>
Link: https://patch.msgid.link/20261123-x25-v1-1-4432d3892f8b@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/x25/af_x25.c |    1 +
 1 file changed, 1 insertion(+)

--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -605,6 +605,7 @@ static struct sock *x25_make_new(struct
 	sk->sk_state       = TCP_ESTABLISHED;
 	sk->sk_backlog_rcv = osk->sk_backlog_rcv;
 	sock_copy_flags(sk, osk);
+	security_sk_clone(osk, sk);
 
 	ox25 = x25_sk(osk);
 	x25->t21        = ox25->t21;


