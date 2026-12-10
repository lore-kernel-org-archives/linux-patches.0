Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911900;
	b=aTS0csEuHzwgvtCZgQAOdPOm/kGjwqb6mwi5nJX9btAqaTkCnsHMvx+oidIzYOCIHtXE
	 xPP7pNtlbH/tAdAwFtbBEhk7YS0UJdt2DK6NysKNExE+RoK0tx/DyM79DibBUU9gFcVkn
	 Cpr2f1QsNqlumx8cBEViLh8jWmWk9VkWiq/WbNstJJl6l/cWxW4/2iyen2lg9FRDX2XoB
	 0K+5/5xPMsd5CfRZ7IUMxXxwk6ObzMEOFoH+Ay7eM4hBT601wOT/iCiDvwwO823ibzS/S
	 cf0Q0VzN1knMFFAJGc7R3/FHxB7XaJUgh/r7FvQXcqa6fsUDM0QE/x6kYnFuN2UrQlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911900;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=po7563awzd8JXHAM3Iiy5XNc9B6u5GacIvRzB3AwIJA=;
	b=ZFDMEQBSTqIvgQZuBCeuTawj954AyfqvtNMO3dpIbAvRg75o7WRhQPQIRvNyvR+uc8pK
	 KBDbl1uW1t0wdQEmd1zISD7kkMxyr9AehznK/WnrnqtgDSavzJIrkgeZeHWo6heHVReF9
	 Kz1ijNT9GDPgFbJ7Qv5xibZFeyBx2We23rqxeAMOz1cBg36nLIUGscpus0QnAXteGSK4/
	 LqdHHSl4MT7phrsr+a68YcWmcozyTPwYFd2Ec10jgyCiv3WgzS/F0qy1aLVKIuYp3zufa
	 nSKUkjwfXBIHQtHKbXL+pr3hBi86w6XYNAmufafIW6xdE5hTW7eLZj6vaU12zuTbPXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rHI9UFsr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EB0606A325;
	Thu, 10 Dec 2026 14:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rHI9UFsr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04DC1F0092B;
	Thu, 10 Dec 2026 14:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911900;
	bh=po7563awzd8JXHAM3Iiy5XNc9B6u5GacIvRzB3AwIJA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rHI9UFsrr58tlP0SkHPcB/mgdMN4hWzPiCF95UAW+xK2tpkbDGmF0BclZkMuNSFPW
	 XASIG31vXVOWrNrDadXgqDwVMfq758K5bE8U55zOrKMA9EzoibZE9ZbMBfJ0g+54iQ
	 lvn5SOy1xEFK1mI2UtCkHJ2/SqO8QdHmbHHx19UY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dominik Maier <dmnk@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 123/588] inet: release newly acquired port on inet_csk_listen_start() hash error
Date: Thu, 10 Dec 2026 14:33:15 +0100
Message-ID: <20261210134035.222593630@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -1378,6 +1378,7 @@ int inet_csk_listen_start(struct sock *s
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 	struct inet_sock *inet = inet_sk(sk);
+	bool bound;
 	int err;
 
 	err = inet_ulp_can_listen(sk);
@@ -1394,6 +1395,7 @@ int inet_csk_listen_start(struct sock *s
 	 * It is OK, because this socket enters to hash table only
 	 * after validation is complete.
 	 */
+	bound = !!icsk->icsk_bind_hash;
 	inet_sk_state_store(sk, TCP_LISTEN);
 	err = sk->sk_prot->get_port(sk, inet->inet_num);
 	if (!err) {
@@ -1404,6 +1406,11 @@ int inet_csk_listen_start(struct sock *s
 
 		if (likely(!err))
 			return 0;
+
+		if (!bound) {
+			inet_put_port(sk);
+			inet->inet_sport = 0;
+		}
 	}
 
 	inet_sk_set_state(sk, TCP_CLOSE);


