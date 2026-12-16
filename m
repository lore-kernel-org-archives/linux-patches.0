Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444516;
	b=Bhd6xo6Abjcv8f+OPEC3JiikE1h/Ve+7Rq4LJHTP/dVVpeRNtvbLlQPXydd0X5cyNd2t
	 nRkIASFI1vEbUSxxndVWZI++5u5uTD6e9lgtWlACKtsTeoSCP7aqzmF43VLpJjY/2EZhc
	 UorBJ+YPsuxJVbTSDgp52CnUIeVeCV+3hChTcPkgDRZ5FFmPztT9kHJ/ylRDP6zIMXgNh
	 N13CIo8majaJ5Rv/DQr415UYafQTIAiEBMGrskdD+6fKu00AA0xNbVBXF79cPTYCvr055
	 UDbvu0JRMWY865KCHyUCSF2vb3rx72bsSTYGO4ybIpA00J5J1RW4ebr48torbHqFFrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xiajSscjdwJc8s+U3k0bAXWyvJjm89jl42aQqHWJDos=;
	b=XkKL0FlmKCNax3CJweGNquFKvDt1UdhWYUjIj3Xu1CieH4F8VWATSTxVoJdHv20dVruu
	 WMdPb3K6ajXoRFkGMbSil01ibzEi48sHe4J35GXWjAuf2flJlF25zXvH9SYlB/KRpBzjS
	 zyqTdv0bDgkV56fu6RgpLFWWsJYbN0++X/fdrAeqj+S/UqsDWmooV3iIKlg+IdViVr4g0
	 BwW3R+/vl+O7QN0TMo6o9xx6Yah9bRT/EazJTosrRdOCNlnucPURIsgCVXhFVizUP8ORD
	 6alUoKEoUDaaZKEK2nP/1K/qXRnApUmNwOovIudDA5GJOB+k3W6hv/2drpu2aJrm+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WVgPTdfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CE0606A68B;
	Wed, 16 Dec 2026 18:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WVgPTdfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172341F00936;
	Wed, 16 Dec 2026 18:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444515;
	bh=xiajSscjdwJc8s+U3k0bAXWyvJjm89jl42aQqHWJDos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WVgPTdflp5wAaUbKORguwuOzPo4CENj5ZNaxXZxxM3fvXlWPcsPAxLZ/efWDy86h5
	 GU2/7LdVNqx4jyO4jO3kRSwdNmMf1EaW6yldx1nEaVk/huPvM9x9BL7a4+jiOWvM2i
	 MzYYteZ3mLgZgNxiv35nXbcdJKfMYrC0/oTCSORI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 137/540] tipc: reject implicit connection using service-range sent from connection-oriented socket
Date: Wed, 16 Dec 2026 15:46:34 +0100
Message-ID: <20261216145249.986860378@linuxfoundation.org>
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
index e6d75186126b9..85690f150b730 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -1461,6 +1461,8 @@ static int __tipc_sendmsg(struct socket *sock, struct msghdr *m, size_t dlen)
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



