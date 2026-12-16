Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439886;
	b=xUxSO4+xJEvf4xDnYDF/U8VGGtRw50Dxp1PbMO72iJe5w1Q/88K/LtQ94eq4ap5tLa++
	 sEhxMU9TxeXFeBzoRIOe2Ymkvyf5vnrnBuNkqgYhLKQ6tsUCpdHtQT3iZHgPWMo3JSesj
	 lrpxTgua/WFolBfo6+Zfq6QX4CRGHp47S4kdgFRDcb9U8ovdf4ehaObZhohiRkl8YHqWD
	 LpIi5t7JordQQfpZbJJW/hSHGAsPtF2yjjAp+9PjRS6eS2i8sYLUel6WOqcl5sXUTBoMS
	 jyymhX+hG+VWN1FZmAYW1SSyOjF1iKzqMahIcCn9StCqdVOrMp8UhzcILl5vAmtOvPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uWOwiZ/3xOAshE98LQxrr3s9Sk2TD6XeIMS3t5tXguE=;
	b=FJ1+ELWmkBGlVigl1ckRQcqdZEezvwkVZ8pO2OU0xY00dtQQ8vcA0EjooVjbv1q0yIiU
	 xfizPfXU3Aaqu0sxwUTUHsFDq9aQRHumjfOOpYrs7icVFFwsUrSSEYwlmjYrHhNRrjgU0
	 TKQg5Qyy1ROX7QoRa7eP0LAnOQ5bVMfz1Aip113Gr2eTbBqmP92DDPBUwxQz2bdNOb6Zn
	 c5Ae0CIQ6voKlpNj7jAFHe/u6rCWhd9xkkFjgVcBi9APjHeZKxhfEdNmUb6DzfBmDAVNe
	 fev+YQ6R6PpAHprBXk44RoCTn0zVuH+YYvR2TXkDmLo+65HLJ2yP+U1IxACSuOz6pUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ok9LyzQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B2A606A31D;
	Wed, 16 Dec 2026 16:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ok9LyzQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59A7A1F00936;
	Wed, 16 Dec 2026 16:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439885;
	bh=uWOwiZ/3xOAshE98LQxrr3s9Sk2TD6XeIMS3t5tXguE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ok9LyzQvFq2HUv5qgG1atfI3i3B9L00NXoP/+Wt9/T837YSoDsigZh/hTtyE9I+Id
	 UpWlsqG4mV0mdZ2WQnjrajAr7VGjtR2+3Y9KxuGvC0gUERucEOFkewHXUi+XHBOUtC
	 eWXKh/Ze9a1D1Haa0X8sfx3/h/rO2RDcAgKN7XAU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petr Vaganov <petrvaganoff@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.18 857/986] selinux: fix uninit-value in selinux_socket_connect_helper()
Date: Wed, 16 Dec 2026 15:51:56 +0100
Message-ID: <20261216145349.467156569@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Petr Vaganov <petrvaganoff@gmail.com>

commit 1b1cc7056350690d9408bdd7c097777b29774282 upstream.

During fuzz testing, the following issue was discovered:

BUG: KMSAN: uninit-value in netlbl_conn_setattr+0x3cc/0x5d0
 net/netlabel/netlabel_kapi.c:1144
 netlbl_conn_setattr+0x3cc/0x5d0 net/netlabel/netlabel_kapi.c:1144
 selinux_netlbl_socket_connect_helper security/selinux/netlabel.c:569
 selinux_netlbl_socket_connect_locked security/selinux/netlabel.c:597
 selinux_netlbl_socket_connect+0x23b/0x320 security/selinux/netlabel.c:615
 selinux_socket_connect+0xe8/0x140 security/selinux/hooks.c:5052
 security_socket_connect+0x83/0x130 security/security.c:4708
 __sys_connect_file net/socket.c:2049 [inline]
 __sys_connect+0x19f/0x270 net/socket.c:2066
 __x64_sys_connect+0x3e/0x50 net/socket.c:2072

Local variable address created at:
 __sys_connect+0x94/0x270 net/socket.c:2061

selinux_socket_connect_helper() does not validate addrlen against
sizeof(struct sockaddr_in) for UDP and RAW sockets, unlike TCP/SCTP.
A short connect(2) with addrlen=2 causes netlbl_conn_setattr() to read
uninitialized sin_addr from the kernel stack.

Add addrlen validation for AF_INET and AF_INET6 before the TCP/SCTP
block, folding in the existing AF_UNSPEC early return. Drop the
now-redundant checks from inside the TCP/SCTP block.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
[PM: backtrace trim due to line length, drop bogus 'Fixes:' tag]
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/hooks.c |   22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -5297,11 +5297,21 @@ static int selinux_socket_connect_helper
 	if (addrlen < offsetofend(struct sockaddr, sa_family))
 		return -EINVAL;
 
-	/* connect(AF_UNSPEC) has special handling, as it is a documented
-	 * way to disconnect the socket
-	 */
-	if (address->sa_family == AF_UNSPEC)
+	switch (address->sa_family) {
+	case AF_UNSPEC:
+		/* connect(AF_UNSPEC) has special handling, as it is a documented
+		 * way to disconnect the socket
+		 */
 		return 0;
+	case AF_INET:
+		if (addrlen < sizeof(struct sockaddr_in))
+			return -EINVAL;
+		break;
+	case AF_INET6:
+		if (addrlen < SIN6_LEN_RFC2133)
+			return -EINVAL;
+		break;
+	}
 
 	/*
 	 * If a TCP or SCTP socket, check name_connect permission
@@ -5324,14 +5334,10 @@ static int selinux_socket_connect_helper
 		switch (address->sa_family) {
 		case AF_INET:
 			addr4 = (struct sockaddr_in *)address;
-			if (addrlen < sizeof(struct sockaddr_in))
-				return -EINVAL;
 			snum = ntohs(addr4->sin_port);
 			break;
 		case AF_INET6:
 			addr6 = (struct sockaddr_in6 *)address;
-			if (addrlen < SIN6_LEN_RFC2133)
-				return -EINVAL;
 			snum = ntohs(addr6->sin6_port);
 			break;
 		default:


