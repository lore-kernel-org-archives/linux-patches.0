Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442735;
	b=m2gC+K99p2NdH63amM6l3Q7dKAG3ByuOcuqd1aACN+XocMvy6xLrjF49OsJU0tl1X8eS
	 XZjUaRTKlyo+rvApZIIy6Fm94Kd4yQGv94y41fwDwXghlQdIIZDJieKPk1WnRSGB4emLo
	 b8UeW5cmZOgH5hunwGORQTlKGnEfxitJojybCe72OEghQ0oVB4qiTGdZHOnc8ToSGeUHr
	 ItMZTEQhzGjRv5weeUUGGjocrNrkv6+PYSKB2S3Dt4NJPp4Qpa5iB/wg5XldtetSDSuMh
	 g/ylpL48ooz+s5AFlo65XBWuv9kqRZcX1X/AcrEYa+hqFUIz6ahtEN19yr5JC3z92pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YJWP5aUtvDFXR9j/dxCliypixBzI4KWv/DznruT5rt0=;
	b=ilzcY/j9UE0/CUOGOT9M64gZogVdrmYRBxIC8AxStViW3N+RAxfhIXdsJyYAI9FciKYP
	 vIFSDDfsEMCBVpG45PJ9eAT9AvoVRWvujDnYQtQgulFS4KWJ2pQLtgPU4H9gz1yn0Pcxv
	 IBDHV1Bk8V8+vROud/nTSwyfVsCJYa+53YCw97QS/J0XdsZI0LLu9l6Zy9O6epc6RmOo2
	 Om9lICkn2cFJ4kiW3T4lQ3NgDrz1ZMsuZ3kNlKi10BES/p5Nwed/ITxOztzy0mHe+L4ob
	 AnglfpRteuWMuLqGtdg59/mszps5O3sYghFiIAMpdWKubL4uOzOf8v1LGbke6Gh7Hbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=omKFGrkJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C27D606A333;
	Wed, 16 Dec 2026 17:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=omKFGrkJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8261F01566;
	Wed, 16 Dec 2026 17:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442735;
	bh=YJWP5aUtvDFXR9j/dxCliypixBzI4KWv/DznruT5rt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=omKFGrkJuakBu7buHwi/v8/AE57zHeVZvBRrJu3YFk0vMkRtF7m4xkMy2p7yohlH+
	 Hdf9qP9gRPDRq834s48deRfaJBbULkQKT+32wHz/URxKUuBY6Mg6t7iiJ815Z5Y7tl
	 EXlu1oY6spESurwFQr+Wv9jG945LkVlL3TCNR/WQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 142/631] tipc: reject implicit connection using service-range sent from connection-oriented socket
Date: Wed, 16 Dec 2026 15:45:18 +0100
Message-ID: <20261216145257.910091353@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 43076407d0551..a904d0504bdb4 100644
--- a/net/tipc/socket.c
+++ b/net/tipc/socket.c
@@ -1462,6 +1462,8 @@ static int __tipc_sendmsg(struct socket *sock, struct msghdr *m, size_t dlen)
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



