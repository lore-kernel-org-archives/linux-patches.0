Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388111;
	b=PWwVquTTdYyCRQNpMmMKPosFTNvlvaI0ra/bz2GRqJ/0F0LjTRyCgspurqPsaLo79pJM
	 SADnP1YvFybcwu9g3hMApd0PubvUHkrItBVClnFf7E4XuDzGsqx4WgLhLCZ5G+3P8+nbV
	 wPLzAyInfPizfADIAUNf6t9O3L3NNPijXtUQtEBQAtJgaOKAbZh4aeQV5frEnCyx0TjEU
	 m6Gh9N03A2ZmeidWsxP3aXtxf9GhVetGW4juwI4csmbNrGcpM20DWSBokw2+3iF9rjEOH
	 2KsVUCYT646XU+Hrrhm194M4o+hVEYr8qYtSXMl8YeXQnkawe9hMBrTzQ3X2cBdFdEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DljORRAorY8AHu2/dgRT8WUHmkatnIKjsoLs7s7EtJI=;
	b=3WR1sDHefEJ+3KMPJN37zyruexpDlgZ1/lWNh6UuJf46HCx+O2lXL1IJZhmnqdJh5+SJ
	 1k+NpFgeXMu7WWtINwnOot1VO2JAuISgWrmeVvCdgfykAtG4Qog4M3pik1vMGd+RKGs+r
	 gcnVeeDJuJja9+7BkfyDWnTHfasuPERRvzpHKxCmVwHG2yn5sxZaJPBYjMzQhNBCwn6WG
	 Kv6xm9vtQSjAHPi9iH47Cil3Yalc7gdzQ4BvUHuWRKR11ez5cJhridzLB5zo+nRQWBWzG
	 Qgpn1xwWSIcdPpUVz58/j08+zfjCbRAhNaR0i6FqpwcTaMVt/ciy+AA5XZP4n9mKxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ikqHA/sk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B17606A335;
	Fri,  4 Dec 2026 12:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ikqHA/sk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE70F1F000C2;
	Fri,  4 Dec 2026 12:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388111;
	bh=DljORRAorY8AHu2/dgRT8WUHmkatnIKjsoLs7s7EtJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ikqHA/sk6NIMY301dUXQ7fIkEayKqoFEsMgcZOxu5ZelF/I34HyqISAH63KxYULEv
	 8iKCnKVEz1UOUAs72032JqMqj6cGhoUjM/Dx5w1XpXcp+xQvN7B8xrhQbDl0E3yPK2
	 DNQkbBWQyIQBVXDNRwtldJaPE0wZLuA9XyT3M8Dc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 0487/1059] mctp: accept MSG_CMSG_COMPAT in recvmsg
Date: Fri,  4 Dec 2026 19:00:18 +0900
Message-ID: <20261204100656.855431995@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Davidlohr Bueso <dave@stgolabs.net>

commit 350e1d0d3b386fcc0cff2d37aa920fab4800bf72 upstream.

32-bit userspace running on a 64-bit kernel is unable to receive MCTP
messages on an AF_MCTP socket, even though sending succeeds. There is
nothing for MCTP to do with it beyond not rejecting it, as af_packet,
af_key and can/isotp already do, for example.

Fixes: 833ef3b91de6 ("mctp: Populate socket implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://patch.msgid.link/20261105160704.2546031-1-dave@stgolabs.net
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mctp/af_mctp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/mctp/af_mctp.c
+++ b/net/mctp/af_mctp.c
@@ -212,7 +212,7 @@ static int mctp_recvmsg(struct socket *s
 	u8 type;
 	int rc;
 
-	if (flags & ~(MSG_DONTWAIT | MSG_TRUNC | MSG_PEEK))
+	if (flags & ~(MSG_DONTWAIT | MSG_TRUNC | MSG_PEEK | MSG_CMSG_COMPAT))
 		return -EOPNOTSUPP;
 
 	skb = skb_recv_datagram(sk, flags, &rc);


