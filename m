Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868706;
	b=4+xj7hF58JYlPwSuczRDCwJ7swNbvBMyIbMHz3KXP36j1DJzDSA+lF0+xawHsqlUgYo2
	 olMxQDTHIJ6oYGgOy8CQxSl1/NurHGLHBc0zRypc57WQ9d23JwEURdnkGmibWoOTAPGqh
	 wcSMjO/HyOfY61j/8bI1x/RSh54O9iRywVTB+VBTBLl1m/5E4ZPERRrNpfxofZJzg61XT
	 1lGQhIJKJsGFLvpXimNfS9N2D0p7wCeXzCg3SGshz7Pv1t9XsLJzssdSeo1LkIpMiYYqD
	 QkuUGULWmymcdlRuWHGDKoxy8CPIuV6yYN1B3jD7Seao/16x7RBTYVpdnaPgPzemvbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868706;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=drUAXefaV9eO5K7b8GzIfg2N/SsAg9qvjOQD3e02UqU=;
	b=RGY9XMpDvh54+tw2vgkDMKy9t1H+2LYoH4xVKqDK/UqLtXVV6oMUwtI++ncYtD5LoM9t
	 A9cF4Yt6rAoSo3jkWWhRytVR3ZZfye6YwV677fSDou3PRYTsPA3lZIZ5GLsg4eKUvmZvA
	 aCfyx1tjiyd7Ug6QPGkx/i4P+KxCONXG2ENgsyBBl4NJhKqO+JljccqaycOAp3V8gYcba
	 2XSk2fLRfuUMdm7d9bVwh7eosX+IVDxRpIMV+0VnKm0f0rcApEXpqCLjYq+SOF3ABoWTy
	 2PLIXMjC6gmdVqRYJVcD0J8AHEzPRril1yJ0Vv7l8QEYgeu4tODjcBASHyJcm69aeGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N2SOXW21;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C04606A333;
	Mon, 21 Dec 2026 15:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N2SOXW21
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C363C1F000DC;
	Mon, 21 Dec 2026 15:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868706;
	bh=drUAXefaV9eO5K7b8GzIfg2N/SsAg9qvjOQD3e02UqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N2SOXW21bXGhhjHT1CRYolTBMyOP+I9qe9gEQOpqxl5WqTWw8KN59+vh//Z2yrmY3
	 KO+G1DD2yUAJIZ3Y9P6RsRJqSAr+kAfXcW+PliHvpuid0EeAPPZfknNHHlLEgUXghI
	 JD8xOXI57pL2FgI3k1z6A0qnMzsqETQbTFAYXI/Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Paul Moses <p@1g4.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 077/359] tcp: clear inherited congestion-control state for a cloned child
Date: Mon, 21 Dec 2026 16:49:37 +0100
Message-ID: <20261221155107.831338702@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Paul Moses <p@1g4.org>

commit fb4241541b310b2f08c207a705e8aa6bc24b6194 upstream.

tcp_create_openreq_child() copies icsk_ca_priv and icsk_ca_initialized
from the listener. tcp_ca_openreq_child() can select a different CA
for the child without clearing either field. If the child uses CDG,
tcp_cdg_init() allocates a new gradients array but leaves the copied
tail index in place. That index can be outside the new array.

Reset icsk_ca_initialized on the child. When the route or listener
supplies the CA, clear icsk_ca_priv before tcp_set_ca_state().
tcp_assign_congestion_control() already clears it on the default path.

Fixes: 81164413ad09 ("net: tcp: add per route congestion control")
Reported-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/netdev/DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
Link: https://patch.msgid.link/049c3f562da4c96fc919ce3d738927a260222402.1796812457.git.p@1g4.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/tcp_minisocks.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -500,6 +500,8 @@ void tcp_ca_openreq_child(struct sock *s
 	u32 ca_key = dst_metric(dst, RTAX_CC_ALGO);
 	bool ca_got_dst = false;
 
+	icsk->icsk_ca_initialized = 0;
+
 	if (ca_key != TCP_CA_UNSPEC) {
 		const struct tcp_congestion_ops *ca;
 
@@ -518,6 +520,8 @@ void tcp_ca_openreq_child(struct sock *s
 	    (!icsk->icsk_ca_setsockopt ||
 	     !bpf_try_module_get(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner)))
 		tcp_assign_congestion_control(sk);
+	else
+		memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
 
 	tcp_set_ca_state(sk, TCP_CA_Open);
 }


