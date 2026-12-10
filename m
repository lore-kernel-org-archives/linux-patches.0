Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914169;
	b=R8S1linXMSqg4Hws9b0sSsvMMV38BsgBQorCtLmWUYQcU2avspYNN7XTuDXzZKxVENAB
	 WmSp2wNS0o0DvTFyEsRPE19C1AmE4Qgvu0Gz3f1DpiZqgXy72QQPMeezFtCBPhsUopJk/
	 RaomjOyDVpzZ0+ETxwwTJb6MT8YK1I4dO2kq66GIP5I7rGd5udYjMhFJH3dQHNDmzLtRT
	 wyhnw1YzY7DuUZEzFxg2tiHWegpOhp7/Z8c6XjYFb+XWQki1xksMrC+Tdg+DvKN4iA5QY
	 kGMy/eUm/SJdIrBiBkwUG4MeRPn0diSSD/5fyu+QLwKfLIieCuVc0QgI1rSAYVRmwKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m6pt0196lFY5tT+MV+5nIkDP+MKJhBIF1/1Mv5FC95w=;
	b=TyQqEUq2zdqxuNre4ZJC2zE8qa26JGr1nOuuKyDfpya4dYuvpcchocY+vA7Ev5bRFNIX
	 BBO2VI4VzBykjNb8F5zOm8BiAExdO90AF1XGmdCQHF+5GIlPT1bfbdplCjjec4Wa0KUS1
	 16sMCchWYR+t+Wcg9j040k9EDjr0EH8X55uYKvPLcPCQs7xkF3+1MWUwBVCsMdi78Ns2M
	 a9NAYee3EApfTv5d68NHEcKzpwETn1p2f93q3u6kYnIMUj4zFqChGhIxftPCtoUX0lum+
	 B/5l2HA0E09Bt+VU9Zh3cs3SugmBMd38GBJ6Y+ObNtN0Rf4aF09sc6YDj5svNvbWnpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=thk07Avc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3C3606A329;
	Thu, 10 Dec 2026 14:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=thk07Avc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734911F00A04;
	Thu, 10 Dec 2026 14:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914169;
	bh=m6pt0196lFY5tT+MV+5nIkDP+MKJhBIF1/1Mv5FC95w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=thk07Avc0J5IKG6Lze++KKGYVaMOlSfC4/Mio/7bMvZKT2UM2UuAfY8a3juswFWVR
	 p/QoAK807Fk1zKbAdhUslj0wsF6eLrB3CBFXCANgdj6CjvvM7SIeC2x2OyNwq80kzg
	 jPY81wYgxwh6rBtS1IAKII+/fdCWk3yYlNx4C04A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dominik Maier <dmnk@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 171/592] inet: release newly acquired port on inet_csk_listen_start() hash error
Date: Thu, 10 Dec 2026 14:34:02 +0100
Message-ID: <20261210134036.822748037@linuxfoundation.org>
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
@@ -1402,6 +1402,7 @@ int inet_csk_listen_start(struct sock *s
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 	struct inet_sock *inet = inet_sk(sk);
+	bool bound;
 	int err;
 
 	err = inet_ulp_can_listen(sk);
@@ -1418,6 +1419,7 @@ int inet_csk_listen_start(struct sock *s
 	 * It is OK, because this socket enters to hash table only
 	 * after validation is complete.
 	 */
+	bound = !!icsk->icsk_bind_hash;
 	inet_sk_state_store(sk, TCP_LISTEN);
 	err = sk->sk_prot->get_port(sk, inet->inet_num);
 	if (!err) {
@@ -1428,6 +1430,11 @@ int inet_csk_listen_start(struct sock *s
 
 		if (likely(!err))
 			return 0;
+
+		if (!bound) {
+			inet_put_port(sk);
+			inet->inet_sport = 0;
+		}
 	}
 
 	inet_sk_set_state(sk, TCP_CLOSE);


