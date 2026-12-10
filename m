Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911802;
	b=vtlLKGHEuohsuTexwaoBnVjKUYDlWhN/mNPJXU5yGFNeLyHKfiqm+GYp33dSDaJV7Z00
	 E1+s/3Trdyxgl0VbRefCnGSlaq/G9CEgDeVPsflBMXtKrX5WV4X4r+GoBFDQXwJMiBVEM
	 K4afj1LRyqcvmsh49ac5qtO9caxgusyKr1pDOcNfBGwugDWWl98rxr3WR65aJVHHAa2+K
	 zsh7KsGw8Zr4yAIn5XbectXtAQ6HPJ/tWC9V/5rCi9chQMDLohb9/NKV3N5/5aS3vz2HT
	 DY2cr8aOELtg4t4Jh7afmM2XVs7zsDR4Xm24qXLJa7jgPF+K8jbR1VejHfdOU/8Tkwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fDh/7yW+Ux/096+5YEE9Y6UWrcLOncxgOpIWjcCSWA4=;
	b=bcqvTlVP2bxXU8aV/Z/1hS8qNtzTwaMr2IiQDaJ1YWTypReT7qB8ggF2nWrF4eOSiwLs
	 cQY1AEGStjX80jzRsLODXmXOQyaHJoLywNi5NZT3vJ9jMUCO3sa5dpYdclkiPkSeAYqA9
	 y8ZwOYfEqwZda9SLB38XN5nnbDXXsHtFC0HM3gOA/ntt9s1FfreKsmgcyGnRiIU2w+9Oz
	 heqzi/2MnQxjgR/8L5+Oio6bKJUVExwz0Rt9mxDQwRa53WR38DmqQK9t9IHasJsSQzDrs
	 60+G5uMs7ludqrhufn1Llz9NPb4q/jTehl2Z5TB5FHE9witA713Pyp7FnN47yQSoFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LBqH5Gex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDDE606A32D;
	Thu, 10 Dec 2026 14:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LBqH5Gex
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B2371F00A04;
	Thu, 10 Dec 2026 14:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911802;
	bh=fDh/7yW+Ux/096+5YEE9Y6UWrcLOncxgOpIWjcCSWA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LBqH5Gex8+23dMM9b3WQCnxEnNfevrvKP5TZ4zD5DdQ/4JLHCOBg6Ygao3h25hOBx
	 yk0VQIGYyQx+A8GX86Xa04VumSKrx5IMeweP91F/YrprofJzDcxjpEntDjcupTeh1j
	 fuJh16ihmpXf60bjnqU1CENbuLPTMC4oHPappKjQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Martin Schiller <ms@dev.tdt.de>,
	Paul Moore <paul@paul-moore.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 087/588] net/x25: inherit the listening sockets security label on accept
Date: Thu, 10 Dec 2026 14:32:39 +0100
Message-ID: <20261210134034.317830192@linuxfoundation.org>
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


