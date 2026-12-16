Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433356;
	b=0lWpU2H7ic2R3veyrzxu9D6wCJRCL8RrBJSdYKw+9bE+NWyO0/H0A0gYVg5XDYPCw1fX
	 NykrXH85aXAoLkUTbEpLyai17xpIjrlancJ2hp2vKoG/0xQc1gIIKoXNvq7PMS/OMdZwO
	 qSC038dhaOd1zOCen0i/6c7BnjKrQQFBljTYM+Jf+xWCxa+K/r0L8zpOXGfOYVX/0QH2f
	 k2jIluFLnkhHZEEqT9b2TihCEZeoO1NGfsaxkhSrgKmncFecrxMx/YnL5cuFD4xAlFVsa
	 uIqmYXsQt/x+RnzsHbHzSuqeoBriALS5DarYw2th2lvtt9q979c2Mc1O5Fq30+xVzyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wdf9HUuYq8hQGJ3VB+jRO5qdVtnGuWVVywrje1X/Bws=;
	b=XD3sLmK2br0MkMnG39QJDvLwWZKvkWd3Dou70aFQx79BihXoE95L+1hOnalPHXpymzGj
	 XhvYp/Hk9sy5Nxf7PeYd4XthuRbgrAc419pooy70//4d6CaxKps2Yt5XOKRnflthDdwTc
	 Z54v615zv+3NisjhqhqmCiLAAebQUl3Tac9YLcGC9wHUnpXV/ROoYIIbF17uZyOYzsXrY
	 Y0B8dQNsm051c1cbXoFFuVS2gIteYxeIL11/OPddWCG68aCaoLixuOQDKJCflzdt/uaRC
	 OnyyXiWCPGisXRbHCnvKqCmNzONnsf3TIJrk8KtRpRGUcK2RULvVxUBrVcwoLqR6xvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iem7Czwm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFD1606A321;
	Wed, 16 Dec 2026 15:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iem7Czwm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C339A1F00936;
	Wed, 16 Dec 2026 15:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433356;
	bh=wdf9HUuYq8hQGJ3VB+jRO5qdVtnGuWVVywrje1X/Bws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iem7CzwmFQepRXGh798KI6VC2JullXxwsP3Sp/dTKmYhip0JVgteSIeY1VffXfQM+
	 rx7aL6zHkKTtbBoo+qGefsWHR5jI89I/Xtb8QBM9ZZyUMZhv+/wV4mSPEgMYG/XND1
	 b4qhvMpbf/57wAcKJKbQjtKW1p6tzocFsInxMoC0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0158/1124] tipc: reject implicit connection using service-range sent from connection-oriented socket
Date: Wed, 16 Dec 2026 15:38:19 +0100
Message-ID: <20261216145346.534371090@linuxfoundation.org>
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

From: Tung Nguyen <tung.quang.nguyen@est.tech>

[ Upstream commit c6a428a9770d6f8a0c66760452fc207d1788b82f ]

For connection-oriented messaging, the address types that can be used are
service addresses or socket addresses on the client side, and service addresses
or service ranges on the server side.

However, the current implementation allows a client to send an implicit
connection message using a service range. This violates the TIPC protocol
specification.

The issue can be reproduced as follows:
1. Run a connection-oriented server that binds to a service range.
2. Run a connection-oriented client that sends (via sendto()) an implicit
   connection message using a service range to the server.
3. Read from the server socket. The server still receives the connection
   message, which is unexpected behavior.

Fix this by returning -EINVAL when a client uses a service range to establish
a connection.

Fixes: b97bf3fd8f6a ("[TIPC] Initial merge")
Reported-by: Andrew Stellman <astellman@stellman-greene.com>
Closes: https://lore.kernel.org/netdev/20261129144901.90934-1-bugs@stellman-greene.com/
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20261207051503.97059-2-tung.quang.nguyen@est.tech
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/socket.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/tipc/socket.c b/net/tipc/socket.c
index c607563bb35a3..4ed895b75bf3a 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -1458,6 +1458,8 @@ static int __tipc_sendmsg(struct socket *sock, struct msghdr *m, size_t dlen)
 			return -EISCONN;
 		if (tsk->published)
 			return -EOPNOTSUPP;
+		if (atype == TIPC_SERVICE_RANGE)
+			return -EINVAL;
 		if (atype == TIPC_SERVICE_ADDR)
 			tsk->conn_addrtype = atype;
 		msg_set_syn(hdr, 1);
-- 
2.53.0



