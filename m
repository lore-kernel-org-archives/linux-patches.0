Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868734;
	b=PMsHV16rQvdRA5aHaOqqu/y1aqtvyYQIGfOKmZJR6VKLPJ31HqanV4Qvxy+uN06ThWp3
	 A8CwL6Wtfgx9zVxXCu2OAD4UpDEAVD6SQ84mF+nLf4761P5rPuC8xOYqM5Xu4Imdo0nCB
	 /bVczSd/zqpybrpshc9lSVRLv06tSjP+Ne/AFERxkaJu+EKHyhp2kfrHBMpIB/1/OYFoV
	 7O8+byf4ltId/KP1tjZi80ZDx6Bo0VqPXKppxP9Gn5iFWhjBWJXe3sZEYHTqeKh8aq4VO
	 mX2/fKvAjMxS2/tKCG9ftPDX4+FihJchT+8VyE2GpWZKVYvulKZYdfyS1OgTCZk1Opw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2e9m29HQCZlD4RdHuCEbbRvGMocqqkWnw6YV5Vyqcw4=;
	b=dAaQtSQ82AcFIb0dgGgVIldx2znW/Su8coDkQZS2pFj/aaCEpi8dQL00ogaC10iVcnZp
	 r9Pk313QN7YUDMkWTZmDhwMHURKIpGbljCeVUkQrPfbeHD9tFgRRN6OKq2BcM6E96km+u
	 RXyFwRedu9JZYUpjKrsorvbF2TZprF90+wrEE5oS9JcKtXiZuv1WspCv0CskeY1sSyYaf
	 7UaQoAj/58OVxL8+L6FHFGbPdKVY6PpndvoJABkWZU4Yg7GpBibBc0ln3Q7+Y5vGVDhML
	 HDD3i7vMQQjFcuOvmGuiTeM35v3AsY0b7ZRuZ/YftrqnsGNHVbkMn23ONRHR/ZKnmRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wiHaZNg3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7084606A31A;
	Mon, 21 Dec 2026 15:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wiHaZNg3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53C8B1F000D9;
	Mon, 21 Dec 2026 15:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868733;
	bh=2e9m29HQCZlD4RdHuCEbbRvGMocqqkWnw6YV5Vyqcw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wiHaZNg3JIPQA4mvzKDVQEK1l517GK8Z6WU+eZDq4UaXctapVcLVNlI+vj4c4rdHI
	 rqFjZlNAZqghlWK366S7GFVyDwQcCynGyGoWcijGR3CpwnX0SSz8LqblNTrepIZ81e
	 9jPVDk5+sWcl1YDWh+54NZDaznmZhBR+WBDpGhH0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Paul Moses <p@1g4.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 078/359] tcp: reset congestion-control state when the route selects a new CA
Date: Mon, 21 Dec 2026 16:49:38 +0100
Message-ID: <20261221155107.854670372@linuxfoundation.org>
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

commit 3935b9d12fdc64bc09b683e6fc8a81f8f3efe717 upstream.

tcp_ca_dst_init() drops the reference to the old CA and installs the
route's CA without calling the old release callback or clearing
icsk_ca_priv. If icsk_ca_initialized is set, tcp_init_transfer()
skips initialization of the new CA. When the route selects CDG,
tcp_cdg_release() can then free a pointer CDG never allocated.

Run tcp_cleanup_congestion_control() and clear icsk_ca_priv before
installing different ops. If the route selects the current ops, drop
only the extra reference and keep the socket's state.

Fixes: 81164413ad09 ("net: tcp: add per route congestion control")
Reported-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/netdev/DNASOXUN4KAE.1IJL3LGF4E1DO@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
Link: https://patch.msgid.link/c583fcda07822f6e409c30747cda78289ac48ea0.1796812457.git.p@1g4.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/tcp_output.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -4095,9 +4095,15 @@ static void tcp_ca_dst_init(struct sock
 	rcu_read_lock();
 	ca = tcp_ca_find_key(ca_key);
 	if (likely(ca && bpf_try_module_get(ca, ca->owner))) {
-		bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
+		if (ca == icsk->icsk_ca_ops) {
+			bpf_module_put(ca, ca->owner);
+		} else {
+			tcp_cleanup_congestion_control(sk);
+			memset(icsk->icsk_ca_priv, 0,
+			       sizeof(icsk->icsk_ca_priv));
+			WRITE_ONCE(icsk->icsk_ca_ops, ca);
+		}
 		icsk->icsk_ca_dst_locked = tcp_ca_dst_locked(dst);
-		WRITE_ONCE(icsk->icsk_ca_ops, ca);
 	}
 	rcu_read_unlock();
 }


