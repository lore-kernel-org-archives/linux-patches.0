Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445666;
	b=JH7ttsY90zF+rUk3g9mda3Xmy93Yc74vwOwdZU+dJwE1oxuRr7wojFNFY5xArzCVItBy
	 zPozgSR+T+p3AdUZCfUkyxN65r7/tPbaPhWOZQMAGg0gnn/MRzL/0f6bOcicQYQ/SAz0v
	 NojlcbLZBHgaGqywBTZCcseRISyAdRbiKXJ+eSF3AtzW0xRXJJ1L6UBrKpj0vDnOrpruJ
	 0SMmsEt+Jn5kCfEjaV2FfoJuAcodJUJ+EfSfH/pXzI3gjxJCMhD3D/hTzGNuQEvXkzh5h
	 8HTfd3LAgOVwjsBy+xGZWk6J6llU0aXOWNyIcZKYuxyfK3+JFI+yrzhLRh8lz0URLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QBjMeV820HQjl08H1mRUUTOSaOYKF/aUdAZmwGnuX1g=;
	b=pljYbWOZDVEwyYQndjnTPiobQSeNhtrjOOHZfUuZfSwIh4uFA5KaSeVx6wv08J92GpY7
	 h3ElCbszP9ihQZXY1vyG+umElSrtgeQb0w+Qphjz1Jsyz5hoGTAskBo/JYRmorRs/Il91
	 045fjvw5I6rF+9Lk4D4x+DlKDnWeUbfmQz/Qc5i4E4IE+7foc7esxfZj6BvTNg9jSDsYx
	 mD3647ip3aKGmXDw8FzVGt2BLwjLjxGrYtDDQ8WWubHX3gPcigC9a/pUJP5oeDwDvc0FP
	 IVRJmg1Wu+ZHuqW15v1rSxMTMxRGM1LF6a0/dnU5NyyoZ3AekAyddNbFB0DjApqAFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iZYKELJ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A5A606A31D;
	Wed, 16 Dec 2026 18:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iZYKELJ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FB301F00936;
	Wed, 16 Dec 2026 18:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445665;
	bh=QBjMeV820HQjl08H1mRUUTOSaOYKF/aUdAZmwGnuX1g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZYKELJ35fwnk9d0c8z3rkHKKji+At1R7CCxlezZIXKXY/S69sFXHLfBpZNZqHZ37
	 DnJF35aURCIO11ruDHx8XB8imeH0ck1dT1d9gGrFV5Sn8cciHtPr8Ig+ze4itsjimD
	 MzxtsRkVZjnDZOntNN/QDMgWIenZiB6Ujw+crsrk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petr Vaganov <petrvaganoff@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.1 534/540] selinux: fix uninit-value in selinux_socket_connect_helper()
Date: Wed, 16 Dec 2026 15:53:11 +0100
Message-ID: <20261216145300.922106305@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -4844,11 +4844,21 @@ static int selinux_socket_connect_helper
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
 	 * If a TCP, DCCP or SCTP socket, check name_connect permission
@@ -4872,14 +4882,10 @@ static int selinux_socket_connect_helper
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


