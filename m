Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441923;
	b=x6ojzfrBl0zyHsDI3CmEyYu+jKQ5Xq7KRUParoD6A8oqx4aw3/L2QuJnCQvlm3lNIuMI
	 YlKCKBppxffyWcn/vErJfb748AvZsMPboj6tIiePg19h33MPW8w4fLyplT2PeIxPiIwba
	 KQCuJwlw5pVjUuTd9sfGPuOyOXAx2sBrAUZNxC+gw25mX312a88ufU7Un1PstzpvAqBa8
	 iY4SFRck4iMbg1Ar9yFK4gFCocJuMjG5TJJqtuQxNgXNdBNv2j8YjUY8zYh+eLswBi3hh
	 6Cg2vMdqh4DE2Vn8GEYrzi4lm2MIlGulUAEKWw5ROUzwg0T5PlQmMiySq1Gd07Rr5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xPPbk0jvGdlrCq7MkIa0BfjPDaT0eIEqevbsudwrV5w=;
	b=nDSmoWtXp/YAH986nQPQJbUyiaFJ06d6/23HxA56GAm+zL6YBZz4NjRZedcSmEWasWE+
	 dKsD9Aw9+tM7pQLJ5LhgM2Wc+BwAXnPrwK3fvP+WGXmYpI99MzuXzlF2V33EAaZxp/db7
	 yc4WgxPF0WlSTA/ZRu1VjpQt8vOj19DcqSXxJqQ9woTuwL2kLOeV2YAtbR1VnHY/Iru0U
	 9RXne3w8xzpV/18vmN0Yo1SiRODcKy7ogJQ2yN65HQa9GlivcNW+t1q5D83V3Y08oVgkM
	 XbJzAU0kMl81Y9oHWq3Kj8a3Bzbutj/BTGXgZys8k8g2a6K5cG/twEtd+cm45QLSxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oR7ZTiWB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46FC606A31D;
	Wed, 16 Dec 2026 17:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oR7ZTiWB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7241F01565;
	Wed, 16 Dec 2026 17:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441923;
	bh=xPPbk0jvGdlrCq7MkIa0BfjPDaT0eIEqevbsudwrV5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oR7ZTiWBkyaqmc4x4stdmfrqIcGzPWBJzj/WX300DYUmZAhkBiHIwKf5AqBH4jJE9
	 pw3vgJRfkCex4c2YukhoIUwbJBd7X0EkiwAVL+FDJZHG6dOkMDrOtSHCzMffFYSIb4
	 Q3qQGor3dPAvZY8+X9jOV1pQMDHcn/1MCfG9p0oo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Paul Moses <p@1g4.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 598/747] tcp: Skip congestion control updates for the same instance
Date: Wed, 16 Dec 2026 15:51:08 +0100
Message-ID: <20261216145321.749401981@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Paul Moses <p@1g4.org>

commit 39920e20d7e3adea0ae70955bd7984d7f54c9c16 upstream.

bpf_struct_ops_map_link_update() invokes the subsystem update callback
even when the link already uses the new map. For TCP congestion control,
tcp_update_congestion_control() then adds and removes the same list
entry, which can corrupt tcp_cong_list.

Return success without changing the list when the old and new
congestion control ops are identical.

Fixes: 8fb1a76a0f35 ("net: Update an existing TCP congestion control algorithm.")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
Acked-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261204064347.1236840-1-p@1g4.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/tcp_cong.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -147,6 +147,9 @@ int tcp_update_congestion_control(struct
 	struct tcp_congestion_ops *existing;
 	int ret = 0;
 
+	if (ca == old_ca)
+		return 0;
+
 	ca->key = jhash(ca->name, sizeof(ca->name), strlen(ca->name));
 
 	spin_lock(&tcp_cong_list_lock);


