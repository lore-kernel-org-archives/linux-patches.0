Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910327;
	b=421R6MxH50+chN19zWun6GIY9nimBGAQqOfgetFOheHngvA4e+19mCzTjSNy8vJuCHYL
	 glksbl5ZbmLDBmZiEds+Z8VQ9FwvrI3yB+jIKGKobs1o7uh0gJgCSwNsKj/1hfkpjaiOE
	 FlCrg2niGd3Sjuyh/bPtu/vUiehnp2KOCHjaWbbjB8cTALIsb8z3J4Xuf1qLlvQrG6f4O
	 g7L3+uHhTvXh0XYhe5oFr97OIg7FK7EKWsVPNIkUDAx9tv6KQ8FhPilAfXMrgVd9sCv4a
	 cTHrHzahtw0zHEsWC2ojRoG8BL2UGJiKOeKWdXWa9qmiPBHc4jmreZeHApr82UdsaXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ioG9o15v9EsXYqU4czhNug39+cGHrk6COLsKLcXFnKY=;
	b=kKVHT0YLKupcM0A5B6KaxosstAk53lOqWOFD6jLdtlFv4YqjXJmf58pqdOuoKaWcosSx
	 e7Dw4MNBHPwLqnkJFh+BU+F1m564HY3jrs4nyBhMaF8p9hHfl6SC6bdLeId3MOBFW8P+p
	 EZsbHB8s/TsRmwbYlJPsyQ9NAQvXExElSyMpioWGiKzqEoxcpl4Y0POrkPfMrJ4gSfxRX
	 CRi+T2JSEP/l+TtghRmps4JfoHmi7s3rKVRIwkwfYGrxMjHXCpQyyO+yMsBARwJRPeaWO
	 7UsYu0NIrPOU7b2ZdXDWhkyDnXCA3nRj48xH6p5EL+Ze9DYGlWIWSGlq+hhnh1x1qyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pG0U6kcP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946A1606A325;
	Thu, 10 Dec 2026 13:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pG0U6kcP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62091F0092B;
	Thu, 10 Dec 2026 13:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910327;
	bh=ioG9o15v9EsXYqU4czhNug39+cGHrk6COLsKLcXFnKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pG0U6kcPQU5TM88bhrRUD4VRazsetZcxkDX5jVPx23OcoWcmD9xV8IcFKoRivJiPw
	 zPLsWN+v1dbY1IgtHWUL8Nw2uvUTHu2gLkHhxQIKeUN1RBAfnmD4Ji4s78blEwcYB9
	 xbHVm8W/3b6G0J5b429DwkrWsweu/5bNiaXR3TdA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Martin Schiller <ms@dev.tdt.de>,
	Paul Moore <paul@paul-moore.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 071/509] net/x25: inherit the listening sockets security label on accept
Date: Thu, 10 Dec 2026 14:33:38 +0100
Message-ID: <20261210134025.225182329@linuxfoundation.org>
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
@@ -601,6 +601,7 @@ static struct sock *x25_make_new(struct
 	sk->sk_state       = TCP_ESTABLISHED;
 	sk->sk_backlog_rcv = osk->sk_backlog_rcv;
 	sock_copy_flags(sk, osk);
+	security_sk_clone(osk, sk);
 
 	ox25 = x25_sk(osk);
 	x25->t21        = ox25->t21;


