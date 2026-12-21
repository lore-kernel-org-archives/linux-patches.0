Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869495;
	b=vgrG7N/FO+SsHLk+1hZLU1zjGNR0PFLtXdnNAIpb0mtjdKKmCbfsMkbQ5/XzaYjy0wRu
	 CCNBdHHnuPP4uDxGVpW7Pc2nsNj5uvoebzuUcaNTw2ZedGH3iO0ZiR7l8R8vKTHmBeb79
	 wE0lunZlXsEeUkRA1fmznLBGE/tVV2miNBQ3BwPKSCy7GIJWMFNCAgR7iTTaobVfJcaah
	 Bsad9I+jdJaO+PUv/getcyJXMN9Qj8PVVEy77R8ihvmm2AATYcMpJae0O4qz8dwhwoAwf
	 9L0dl8XbXOUCry12j3Ysmq+x0h85yCdgLb1VVurNafVhFK0Wx/NoeEjzTDfC7TJiaNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IfL05R2NhLQhqREA++rvCgTxZYqTB30P3IH2hK7/nVE=;
	b=gN5+F6yrMbSmUyBBS5CL7DRm6S1ZKaNnywfnDFs5YeHrOkVuJOeUwj5CQ7cGDEEuyN48
	 BoIrLSeXd0FIDAis+2BLKg5lnMQDZdD9NGXhDq13n6hzmeZmChHKISGSpFp2zT/6Ga9z1
	 UeI1zwWEuLDum8UTTPc2z8tErKa7TmTbGIJ62dGkmkAQlxMiNoWLvPMWE1ltpnLDIfwrw
	 tfvKEyIhALiXnEbxyzQSoaWWPoBVbgpGdOmf3crQv9pACEBeTxfth3a9dgM5Mf/vZZGJ0
	 GljEAsLxM/G/33rfguPBLEEtZRrsOA3468GPNzZcZCVho11odzNyY/A5NjQ1+XuWcdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cIv4DoJo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD50606A31A;
	Mon, 21 Dec 2026 16:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cIv4DoJo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7291F000D9;
	Mon, 21 Dec 2026 16:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869495;
	bh=IfL05R2NhLQhqREA++rvCgTxZYqTB30P3IH2hK7/nVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cIv4DoJoWT3F+MnFOs+qVxP+9UL4wEXUKA2djHdoYstUOGPhJl2nz28U7IJtf4lox
	 x2f+qXrk0sUD6xshUmRckK6M62MY6JY9vfqwfLBYRrF0kvfaD2TdQWlhhD6LIc2pLQ
	 HvHo/+D/6/KDQq4FIC4WJF4TS73ZcANlT8PlFJdo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Paul Moses <p@1g4.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 058/336] tcp: clear inherited congestion-control state for a cloned child
Date: Mon, 21 Dec 2026 16:49:59 +0100
Message-ID: <20261221155104.673899402@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
@@ -505,6 +505,8 @@ void tcp_ca_openreq_child(struct sock *s
 	u32 ca_key = dst_metric(dst, RTAX_CC_ALGO);
 	bool ca_got_dst = false;
 
+	icsk->icsk_ca_initialized = 0;
+
 	if (ca_key != TCP_CA_UNSPEC) {
 		const struct tcp_congestion_ops *ca;
 
@@ -523,6 +525,8 @@ void tcp_ca_openreq_child(struct sock *s
 	    (!icsk->icsk_ca_setsockopt ||
 	     !bpf_try_module_get(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner)))
 		tcp_assign_congestion_control(sk);
+	else
+		memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
 
 	tcp_set_ca_state(sk, TCP_CA_Open);
 }


