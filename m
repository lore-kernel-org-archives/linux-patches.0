Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435743;
	b=Gz5LeEcy9seLun+BCedqEjZYXjOvGxIvUpN6ND8KaONIp0hRXv3wSjhUc5+SAidBsUiP
	 R8XWd19ybccrQtaNns53xmH9RX6rFiV8GwweB1Od0L0kRGWkKQOEzpFJHoO0OOWU4LFR3
	 uCvhbnGjDC0Dosyc82MW8aq61HOWqUTXDsTJwmZoRBnraYZHfRmPzfZ9YuvtMSZ9hh3kc
	 TyW6XXDbfPIe+P0GEggBKB1PL3yrHy9psGEXZP41poqYFGqD9WnRzIX/YR2HcrlFhphi1
	 fypNPsi3GUyyJfulsLfvnDkWFrHkAttdh/Be43ivXUAr0GjJqlIeIjo+9IH318wMotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KvLRym1oeplkA6+u4UJFlnXUbfJtLGQHm7Djjr2gokY=;
	b=keorVzCLKVPZqUO4+hRKnTQ94uGZ8Wy2RdW3tiFUXd4XMc8bY9BYfN8lr/2715l2KjQr
	 gy+/V+qm+4ji6f5VIlxj5DswyQAkSR71b/DKdi2wI/KrSEtvNp6DEF9+b2cBwFZueZNqo
	 XGfgYJcBioUbeF/wBt/K4rFZldPGTz3inX8jHa+9CrIdvoFzY/Nb7Yi6JOHoFItLmuuIO
	 FotvjOwxjSJErfq4ME2OSJRxeo2XdQPszDzafHCHmiNo7ETyIiNrbui1pb3J3+aSr8LcY
	 0ZGW1Ra13gR3OVdeAPQarUZJ6yRUAdFVLxcDUVsxzW4zm/AnITHTkik/kirqkimVHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EuqytyYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473D7606A31D;
	Wed, 16 Dec 2026 15:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EuqytyYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947EC1F01562;
	Wed, 16 Dec 2026 15:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435743;
	bh=KvLRym1oeplkA6+u4UJFlnXUbfJtLGQHm7Djjr2gokY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EuqytyYeHq00hKL4IWd3GL79nccavRCizYp9TXMEMF+Hx0FJTD3FgacOQrsf3/2U0
	 9p84Cg6nt/hx5q0Qpw1RyPCzJ0fNm0GPQBQB8o5ep8xcNWQMXTlTuuUmrxXWlCiewC
	 Bh7sO+lGSIskwHrcMEZVJckrUUS9Zzz88+hLxD5M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Paul Moses <p@1g4.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0807/1124] tcp: Skip congestion control updates for the same instance
Date: Wed, 16 Dec 2026 15:49:08 +0100
Message-ID: <20261216145403.043150288@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -148,6 +148,9 @@ int tcp_update_congestion_control(struct
 	struct tcp_congestion_ops *existing;
 	int ret = 0;
 
+	if (ca == old_ca)
+		return 0;
+
 	ca->key = jhash(ca->name, sizeof(ca->name), strlen(ca->name));
 
 	spin_lock(&tcp_cong_list_lock);


