Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869498;
	b=b8lR7IeBqy2qznAl7DqmhIa8KpmHUC/wasiuvNJ4+ppNcJT9uPcLZPVsBW7qMMAFS//K
	 gC7Vv9RE7sD2G+nXVZGRfqPawMPOFjpM6XBbBBzbMMNHxoQmxjVwIwamykBX5yi5OVsNf
	 wIn9qF05j/v5pyYtKKwDoi/IuJhBMzfxS9mwOnXtraqDnqPjuTqkp8Ok7arf+2btb2sE1
	 eyr36/mZFTYKRsAw9U4HOEsDOnF+0/7Zd3OgWkkD7w602gasBb56gjW9AurBmmQPVitX1
	 O1nKqn6V6j4aBHElUvx5gWpj0MgfruqchR9thO7H2VseYS1GgNUTB99fnmQuFpBSHcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cvaCcalYdPpBYmqbfTIU9GYOFCZZ5YF8g6ufLxyKEt0=;
	b=1fmWf+VgD/S1NfeMPy8uX20pDFh5JipgDOstXEneSUT3mCJyi1xYUyHL8ceL/S3xYLqD
	 Kn1UAfmW8p3QURSq4w8AP36Yw/e57uZOOmU14rpA2D4+Y0Vz7hI4WCKxsDpnV/n3VMCt1
	 KO3qrKAtH6nw5uwbQze3OBbjxfjIfEZTcwjC2FTS7KoGlTA4dRWHjL5Sg5qrzF5OeUQFl
	 0X+eO9wsBXUrbF5GShF0XMt+//Ow2zocoZcTZ6XzGKsndvd8979Fy546jenuznNi8j6Zi
	 3KQg9Gh9TmBo6uJAWc8GDAhrOBLYYzHu0MFRroHKu2wup8dCZlHsL+QkVj/VYOzz2DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xMiGYeiC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E23606A31A;
	Mon, 21 Dec 2026 16:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xMiGYeiC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5BB41F000D9;
	Mon, 21 Dec 2026 16:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869498;
	bh=cvaCcalYdPpBYmqbfTIU9GYOFCZZ5YF8g6ufLxyKEt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xMiGYeiCjmQWk8EmbP3vjj9I0NuCuYdc2y+kIH/yy2R2+HUwvaRQ54sryk3JYRkxc
	 puCvFEZc2S5wHARnGk7U0GCcrMkEUWYjPHlZEQslL3AXSTg43FHYHGYyzZ1e5OhLo0
	 zQ5l9Q2euBpN2YFgFUOqU9BT8JwkScBxLPusLKnM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Paul Moses <p@1g4.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 059/336] tcp: reset congestion-control state when the route selects a new CA
Date: Mon, 21 Dec 2026 16:50:00 +0100
Message-ID: <20261221155104.696824442@linuxfoundation.org>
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
@@ -4033,9 +4033,15 @@ static void tcp_ca_dst_init(struct sock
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


