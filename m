Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914198;
	b=cZVZ6EzN33Vu0hV8UsN4R/byS6uYHZGaxKevOO++BiuEYnLYjm1d2KjekGazaQDIlAFw
	 Ta/sqqdbPj5QiaVWXws8DyPKOs5lXCdTqkndaTFvuGKtzJ3xKlms2JH80LxYfpDKUy27G
	 6ocMvwOWv+oBR5czYdcbS0MspBbHzvH2MIGg2yAyvjll/JVXbbmm1rNLatK9mnocLgKVe
	 tA9XqNQmKM0SOyP99Iu/drcd8UXZ/exppvIj+ofDNIo3RHcORED7DGZxljM7sVIVH0M0V
	 +aeQx20py1zQTcIE1LTG9S/zVgViusRtYDAeqVi/w/HqwokHBlghMCb49K4YdTe9LhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I+HTItqmP+Z6MkaoFMYY1HAe1vNZpiDovksquCozFbE=;
	b=zk41hTIe/xSU4hNfvIwOmZp8NDrtzUbSKWcbakhMIaauvFI+85WFgXNAJlM3UqdTsZRk
	 NvCQBBZHSwbmTE4H6S0JCRSMiVu+gU3G8ThFb9S3FaT945gKNKsyGMy+g+gbfIGeGt+gx
	 vXs028bMOxkwxkhZWpR3U5PIXWUqGY8yQTL1R3fmj4qii7FxWY/gUm9lQDKXbJSLQmjzd
	 RdoKv8nI7LruvQE+aC8ik3Qjylf8zgQwR/cM0Urapl9a4kx/AwxBZCXgkhvR6Gws4coLz
	 837ebtqKfQDCRybVS1LUdjjJuES9JA4en4UdurwtwGvxsnQQpuzEXxwP95eMDO5dJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=01Ggpuet;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA90606A31D;
	Thu, 10 Dec 2026 14:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=01Ggpuet
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDEC1F00936;
	Thu, 10 Dec 2026 14:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914198;
	bh=I+HTItqmP+Z6MkaoFMYY1HAe1vNZpiDovksquCozFbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=01GgpuetQFxGMosGOdlSo5+F1fECcHgl2stvdG5k/HGtNVOQXPJ5ch+lToQV70u4Z
	 TZw7MTUElicl7PhdMCYbUr2WHD7OQsM5C/10PucVajVUdQO/9rEGiOAgakisBvNrby
	 HdLQtlwlm8Zi1YxisThpBH9tORahhhxXbyDNgiFM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Martin Schiller <ms@dev.tdt.de>,
	Paul Moore <paul@paul-moore.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 144/592] net/x25: inherit the listening sockets security label on accept
Date: Thu, 10 Dec 2026 14:33:35 +0100
Message-ID: <20261210134036.111897030@linuxfoundation.org>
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


