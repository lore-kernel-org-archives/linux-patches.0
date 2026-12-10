Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911903;
	b=tRr+jxfyHgVSTUzBDpDYLGj9ETYQeoYwttsbqB/CI4PSxLFBBI1zbvxfGH4vQeZplk1v
	 iT1qs7dUNzWRbWszBaIZ0x3jWi+/pIJeO4INenQGZcnhaJJqXgxqshk8eH4tNjaJc7zH1
	 jQ/aiX8fv9x/iyw41mM/70Dxm+6mDOCwBigNF9vhC1bmarNt1iJAxoYFSteav0831l1f8
	 Rw3L6xG/zlKugU+SMU+oPps9bCyNDVb5ZghlLYgtFK6nGl7vLFUa5n1u2tNkOVnhzLS4a
	 4Cz+mWoEn8PtDBS13JD/vesZxy+OD4cdPbjKzYR7vk8cREGiXLyJoMZlepoQph7bIxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tr9EMtrenMIpahaS6yrnF/LfJs8L8EaLJi9S7/s+2uw=;
	b=CV990ZRONgVSdPEsBYrhMIVJrCt1EssIX/Ceg4b9MhAnkF3kfMuDmIwuPxVzaYiAM/fa
	 y186YQOXag3gtfoK+ltYPE5347b6Ejnyg3mFhB6P0e3YHuUjev72nGrobHK61tWcNYZ87
	 3jWxMVuB7fcIc4W7dHN6/GbQkQ0hPNoNVM6IUqCtNi+GFp+H3z/UupLf/8QrAenvZ3ncV
	 UUS85H39g6XYEoTX4C/13OlTQhLCINN5QbEs23UhV/rCNS27+gjszWbnr644DjnsWk0Lm
	 hYUaZ0xxG23PhMnNaBVrjoGN6YgEO0QrQJKcTd6I1V960HpbqrgfeN+MQTzRlecirVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zKrBNQ4W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC5B606A31D;
	Thu, 10 Dec 2026 14:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zKrBNQ4W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8333B1F0092B;
	Thu, 10 Dec 2026 14:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911903;
	bh=tr9EMtrenMIpahaS6yrnF/LfJs8L8EaLJi9S7/s+2uw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zKrBNQ4WPZOT2ZvfDMClxBWrO0TKKKoc04gQSGWAlAI/jMVMXUBAtt40uP7Yfy64L
	 FsqMgITFw3Okp46AiD3RUWti4wkyIQn/mJg3YOVyorigz94RVWCyMahswCVSEaveSx
	 /yAqg1SBFPUhmhZIIWOzVxphT312tafWVoZ5I5BU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 124/588] kcm: reject TLS on attached TCP sockets
Date: Thu, 10 Dec 2026 14:33:16 +0100
Message-ID: <20261210134035.256953223@linuxfoundation.org>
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

From: Rishikesh Jethwani <rjethwani@purestorage.com>

commit 746dbdc5fa60f29bab06c08f2126f3ae7ee92506 upstream.

Neither kcm_attach() nor tls_init() rejects the other, so KCM and kTLS RX
can be stacked on the same TCP socket in either order. This breaks in
several ways:

- KCM calls read_sock() from its receive callback in atomic context.
  With kTLS RX this reaches tls_sw_read_sock(), which can sleep.
- Before tls_sw_read_sock() existed, read_sock was tcp_read_sock(), so
  KCM consumed raw ciphertext from the receive queue that TLS parses.
- Both install socket callbacks. kcm_unattach() restores the pre-KCM
  sk_data_ready over tls_data_ready, so TLS RX stops getting notified.

The sleep in atomic context was reproduced on an unmodified kernel with
CONFIG_DEBUG_ATOMIC_SLEEP.

Reject sockets with a ULP in kcm_attach(), and make tls_init() fail while
KCM is attached. A tcp_sock boolean, present when CONFIG_AF_KCM is
enabled, tracks attachment. It is set and cleared under the transport
socket lock.

Also switch the transport check to sk_is_tcp(). The family and protocol
checks alone also accept raw IPPROTO_TCP sockets, which have no tcp_sock.

Validated with KASAN and lockdep: connected IPv4/IPv6 raw sockets, both
attach orders, detach, and concurrent installation.

Backports without commit 8cc3aef0cb198 ("tcp: Do not allow buggy
transitions between ehash and lhash2.") must also prevent attached
sockets from becoming listeners after disconnect.

Fixes: c46234ebb4d1 ("tls: RX path for ktls")
Cc: <stable@vger.kernel.org> # needs 8cc3aef0cb198 or equivalent, see above
Link: https://lore.kernel.org/netdev/3108e934-ec00-458b-8720-450554b35b55@linux.dev/
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
Link: https://patch.msgid.link/20261116190111.3317976-1-rjethwani@purestorage.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/networking/kcm.rst |    3 +++
 include/linux/tcp.h              |    3 +++
 include/net/tcp.h                |    9 +++++++++
 net/kcm/kcmsock.c                |   16 +++++++++++++---
 net/tls/tls_main.c               |    3 +++
 5 files changed, 31 insertions(+), 3 deletions(-)

--- a/Documentation/networking/kcm.rst
+++ b/Documentation/networking/kcm.rst
@@ -167,6 +167,9 @@ The kcm_attach structure contains:
   - fd: file descriptor for TCP socket being attached
   - bpf_prog_fd: file descriptor for compiled BPF program downloaded
 
+The transport socket must be a TCP stream socket with no TCP ULP installed.
+TLS cannot be enabled on a transport socket while it is attached to KCM.
+
 Unattach transport sockets
 --------------------------
 
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -505,6 +505,9 @@ struct tcp_sock {
 #if IS_ENABLED(CONFIG_MPTCP)
 	bool	is_mptcp;
 #endif
+#if IS_ENABLED(CONFIG_AF_KCM)
+	bool	kcm_attached;
+#endif
 #if IS_ENABLED(CONFIG_SMC)
 	bool	syn_smc;	/* SYN includes SMC */
 	bool	(*smc_hs_congested)(const struct sock *sk);
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -2787,6 +2787,15 @@ void tcp_cleanup_ulp(struct sock *sk);
 void tcp_update_ulp(struct sock *sk, struct proto *p,
 		    void (*write_space)(struct sock *sk));
 
+static inline bool tcp_kcm_attached(const struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_AF_KCM)
+	return tcp_sk(sk)->kcm_attached;
+#else
+	return false;
+#endif
+}
+
 #define MODULE_ALIAS_TCP_ULP(name)				\
 	MODULE_INFO(alias, name);		\
 	MODULE_INFO(alias, "tcp-ulp-" name)
--- a/net/kcm/kcmsock.c
+++ b/net/kcm/kcmsock.c
@@ -29,6 +29,7 @@
 #include <net/kcm.h>
 #include <net/netns/generic.h>
 #include <net/sock.h>
+#include <net/tcp.h>
 #include <uapi/linux/kcm.h>
 #include <trace/events/sock.h>
 
@@ -1261,9 +1262,10 @@ static int kcm_attach(struct socket *soc
 
 	lock_sock(csk);
 
-	/* Only allow TCP sockets to be attached for now */
-	if ((csk->sk_family != AF_INET && csk->sk_family != AF_INET6) ||
-	    csk->sk_protocol != IPPROTO_TCP) {
+	/* Only allow TCP sockets to be attached for now. A raw socket
+	 * created with IPPROTO_TCP has that sk_protocol but no icsk.
+	 */
+	if (!sk_is_tcp(csk)) {
 		err = -EOPNOTSUPP;
 		goto out;
 	}
@@ -1274,6 +1276,12 @@ static int kcm_attach(struct socket *soc
 		goto out;
 	}
 
+	/* KCM and ULPs cannot share the receive path and socket callbacks. */
+	if (inet_csk_has_ulp(csk)) {
+		err = -EOPNOTSUPP;
+		goto out;
+	}
+
 	psock = kmem_cache_zalloc(kcm_psockp, GFP_KERNEL);
 	if (!psock) {
 		err = -ENOMEM;
@@ -1307,6 +1315,7 @@ static int kcm_attach(struct socket *soc
 	psock->save_write_space = csk->sk_write_space;
 	psock->save_state_change = csk->sk_state_change;
 	csk->sk_user_data = psock;
+	tcp_sk(csk)->kcm_attached = true;
 	WRITE_ONCE(csk->sk_data_ready, psock_data_ready);
 	WRITE_ONCE(csk->sk_write_space, psock_write_space);
 	csk->sk_state_change = psock_state_change;
@@ -1388,6 +1397,7 @@ static void kcm_unattach(struct kcm_psoc
 	WRITE_ONCE(csk->sk_write_space, psock->save_write_space);
 	csk->sk_state_change = psock->save_state_change;
 	strp_stop(&psock->strp);
+	tcp_sk(csk)->kcm_attached = false;
 
 	if (WARN_ON(psock->rx_kcm)) {
 		write_unlock_bh(&csk->sk_callback_lock);
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -1020,6 +1020,9 @@ static int tls_init(struct sock *sk)
 	if (sk->sk_state != TCP_ESTABLISHED)
 		return -ENOTCONN;
 
+	if (tcp_kcm_attached(sk))
+		return -EBUSY;
+
 	/* allocate tls context */
 	write_lock_bh(&sk->sk_callback_lock);
 	ctx = tls_ctx_create(sk);


