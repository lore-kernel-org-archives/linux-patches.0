Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910489;
	b=oiEPicrqZnnEkTF6F/A2bPzuJCCbzUMCIGgcoLhhpJfatmtGFxz2YQjw2id1f1CAp6Or
	 07jNMZvmI0GcLoxe1Qw9kITPZQJUwezeqG8CtxOobXUhkfJH+Rl5ULWAJMyC/4ftunM4z
	 u59fzO+k4I6farUJM5PSIRsjFRawy8lnX+evNMK3oSoKs6NjwDwwVxDnxsPmPpKuMqjaj
	 fFimAdVbnUYEWfApy/a7myXmFPaw1SmDLWxIInP9ll8hzZ/i3s8luWW4+8BGqfULfgb+I
	 bS/7vYXa64Dnr+LTvnCSGHFiBVlIL3jUTGMtQ1hB/sq/NuhyUcnFNps5aoP+l5ElugA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KlkmL/78pd0MJvvrUXkYWU4aI9srbfjDVr7tDS+IKBc=;
	b=aI6fY+dYKtCAuGLT4cwlg8lZuHX7UD6owVItoZ5Hziae9j63GjlRCzlaDV9fO+bsZhin
	 tLEQ6PgFb71aYN5qTyuhgo0awkNt65xLBoUsPh5rhD7cnFBcoPQJB3rfFH8SQ49920nvs
	 AqHQV78/tD8t4Fkbx/RLDJb117l+pIxMB/HO6cSJ2jYsn/CzVU6B51SVtXgc7JQWtVi0d
	 m2De4RkxJUf7+6JJ7/QuoQoimytEXcolwYltoWnu1valHYDxVOLfCWvvvcpCPbX4MJkzh
	 yzhzBfVfGinLMJP44u0aChKv2Lf6SsuYXCVjFq3+Ln3EFvx+bdOziuyvFymw8Gf0oeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLaywQ5v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D11C606A32D;
	Thu, 10 Dec 2026 13:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLaywQ5v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BA51F00936;
	Thu, 10 Dec 2026 13:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910489;
	bh=KlkmL/78pd0MJvvrUXkYWU4aI9srbfjDVr7tDS+IKBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oLaywQ5vH1zqlHWNepzoJ2EF90ce1Jl1qk14zRoINVPXX1F0vcnXY7dPfkUin1gCs
	 0P9b81PaGURC5qgQg5z/PGsiYWCFLg9hx05l5Pvz4h2EEIr/y7nowvWy26BDJUKGmD
	 SVsV2cBc2gE4bfMXmZlbEepRCOmJBQ7mkmjnhG20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dominik Maier <dmnk@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 132/509] inet: release newly acquired port on inet_csk_listen_start() hash error
Date: Thu, 10 Dec 2026 14:34:39 +0100
Message-ID: <20261210134026.864728605@linuxfoundation.org>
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

From: Dominik Maier <dmnk@google.com>

commit 7c13d5d5afb4ba2e8634fe5aa0a9f2bca235cb4b upstream.

When inet_csk_listen_start() is called on a socket that has not been
explicitly bound, sk->sk_prot->get_port() allocates an ephemeral port
and links the socket into bhash and bhash2 without setting
SOCK_BINDPORT_LOCK. If sk->sk_prot->hash() then fails (for example, when
a prior failed connect() left icsk->unhashed_state set to TCP_SYN_SENT
so inet_hash() returns -EINVAL), inet_csk_listen_start() resets sk_state
to TCP_CLOSE and returns the error without releasing the newly acquired
port.

Because inet->inet_num remains non-zero while SOCK_BINDPORT_LOCK is
unset, a subsequent Fast Open connect on a dual-stack AF_INET6 socket
can update sk_v6_rcv_saddr via tcp_v4_connect() without rehashing the
bhash2 entry. Disconnecting with AF_UNSPEC then invokes
__inet_put_port(), which locks the new address's bhash2 bucket while
unlinking and freeing tb2 from the original bhash2 bucket without
holding its spinlock.

Record whether icsk->icsk_bind_hash was already populated before
get_port(). If sk->sk_prot->hash() fails on a newly bound socket, call
inet_put_port(sk) and clear inet->inet_sport before transitioning back
to TCP_CLOSE. Explicitly bound sockets retain their port.

Fixes: 28044fc1d495 ("net: Add a bhash2 table hashed by port and address")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261124180600.71138-1-dmnk@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/inet_connection_sock.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1354,6 +1354,7 @@ int inet_csk_listen_start(struct sock *s
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 	struct inet_sock *inet = inet_sk(sk);
+	bool bound;
 	int err;
 
 	err = inet_ulp_can_listen(sk);
@@ -1370,6 +1371,7 @@ int inet_csk_listen_start(struct sock *s
 	 * It is OK, because this socket enters to hash table only
 	 * after validation is complete.
 	 */
+	bound = !!icsk->icsk_bind_hash;
 	inet_sk_state_store(sk, TCP_LISTEN);
 	err = sk->sk_prot->get_port(sk, inet->inet_num);
 	if (!err) {
@@ -1380,6 +1382,11 @@ int inet_csk_listen_start(struct sock *s
 
 		if (likely(!err))
 			return 0;
+
+		if (!bound) {
+			inet_put_port(sk);
+			inet->inet_sport = 0;
+		}
 	}
 
 	inet_sk_set_state(sk, TCP_CLOSE);


