Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443795;
	b=NC9uHGd3D0iTchlTMd67kefqv+TlbubEey/JPAwremNquCIXTeqEFlFst3xsKVtUUS0u
	 6qUetlpY9QTkUR9J9ZN9Zmu65hGLsXhfKV5h8T/7p8+CMKAc0wy0c/OVrr9ebJUv1UdTh
	 qZvLMvON71hog8fuMVdmv60U9ulHAtvuf0U7X47Km/OLM/EHn9n64KgGH0GGeiD31NV61
	 vti+72wsZzIxEXe0YL+pwTyikeDcX39txH/QuuB5uTSDrVjSqIdsD6A73L5yDgkEFvJ0C
	 uWsjqrUeJh05H0/ZEOOcn6zPrh8VIReEFFOgmvHY+NtedpWT9PaSVTHGO8exHsb2ecA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8DMzjwSQ9z9S1NtklQ8b25YXnHSQZv7s6u1hUloSV3I=;
	b=jIORrXB8ODDxZfLsUfQOyhZdA44w8mkyJniZ6O4yKN4ZhB5bPuevMSy3/yFi28SXs2XS
	 TQi8qlH76U/+YN14S9PNIMUT6FSqANKpHzc9UgO5gAhx4zPHpp7vAZXZTr9Jri1zU1rLE
	 uPExWUdtXX/irq2u9yb7g5knIGHAAlnLDYM1+kxiD2GfBXrQDQJEPjgy3QKgFKUzdoQal
	 vgEXu6l28OxjIHAJeSb0gsnuCap/KetnhK+9io/E9o6JHGw1Wn+q1CgZkEkHrTT80iUoE
	 pleROdqxtlSU9j171UbGDF3NJI6x99w9LX4w54Baw/IU/y1sRbAiS2oc6wSMKxQj53w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KkPFuFuv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFB3606A31D;
	Wed, 16 Dec 2026 17:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KkPFuFuv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07B41F01562;
	Wed, 16 Dec 2026 17:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443795;
	bh=8DMzjwSQ9z9S1NtklQ8b25YXnHSQZv7s6u1hUloSV3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KkPFuFuvEbI+d9LwMX3LIximn/ohUFVPAQLVX7mw/fawh3Hv9N6s+GOcMNM4vELFq
	 ikwsUXxhA9nWXHpRFs+CH7S78yM+v0RaNG4Zakl2flVO03lb1uyRuNKB7qaWKAGht6
	 ojeEIK55zDzO/tugBQad/XtCHsJyE5+0m13FWJxM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Paul Moses <p@1g4.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 513/631] tcp: Skip congestion control updates for the same instance
Date: Wed, 16 Dec 2026 15:51:29 +0100
Message-ID: <20261216145307.833025145@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -151,6 +151,9 @@ int tcp_update_congestion_control(struct
 	if (ret)
 		return ret;
 
+	if (ca == old_ca)
+		return 0;
+
 	ca->key = jhash(ca->name, sizeof(ca->name), strlen(ca->name));
 
 	spin_lock(&tcp_cong_list_lock);


