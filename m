Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386102;
	b=1FUf2dgvMInHll5w5CyP+kC705c0VHonMOz+2ONpNqVgjy+rNQRsoE2c2C8VzCH+OoMs
	 l2/VRzTNm2SowM5mb/fWoGypJOXWawZH/KoX5nW1zjVXnAP8g1f3Qat8oCjAsyg9HzJRQ
	 WcHZbrIUY3tI2C3rb+RdfQH1XmL8TmlbPZ9pJzROCV+24rWRpTcgxi6vuI3OpmNalLRvN
	 AK3qqsY9c11TSm7CiJz03f+pId7btVFxkIxK7DNvi29SrfdoeZwa4bIYT1cDsD84A9p5M
	 oE/tKVSLtMTlfrCnIT3xluc07pF6hTqJuhGAqeQ76RO1h7KoghXk7GPPV0JCsaBsEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oPrxljwttVeGFIwXHixx8ZEN1uyVtejY41obWXmUyys=;
	b=VMD4UuL0FrLa2ue8oS5RcemQ/TCiSGr7428iVRrwWzasAeWyrrWDFA2xe+pOovQ5+bN2
	 3Q1v5deic+21z8e3BglcsjpcSZqlO96jzhgHirJENfrL3by0ytwvRbPPSb8YY5MI9aZWR
	 mMOcwn5UqVPL8BmiXUCHYx8E9VWvF8I+BUlremVrzwBKAbS39fdMI4LMiUXYPmb0vgOaO
	 9kYDDfBQGxGz/AYKE+G4U/Y8IZ754+cPpST/7Hb8JBTaQbTPUHiYu8SUiEXx3f8zo9d9r
	 3p+/xB0xVFu9MoIxEF120RXPMwNCH3wNYfHvyoAUZ0CmfZ1MrWMwHik56z171H7UBaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hyiyXeLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66895606A322;
	Fri,  4 Dec 2026 12:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hyiyXeLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D134F1F000CE;
	Fri,  4 Dec 2026 12:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386102;
	bh=oPrxljwttVeGFIwXHixx8ZEN1uyVtejY41obWXmUyys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hyiyXeLzxdvPn9EDLjalcr4rJ6SolDeawK6w9xVScZec7C5mgU+edKVs07KxdqHLj
	 9+7YlmYc2j40uwCrD2aEbEmxtUI1321/tAnaqi4WXYryfhdkyfTBoLiYv4jvFf3dSk
	 1IWvtBxkAOEZKbCDQFgnUM7jLozWrjYtIDHdPnhU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Trond Myklebust <trond.myklebust@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0828/1167] SUNRPC: Dont retry using the same source port if connection failed
Date: Fri,  4 Dec 2026 19:04:15 +0900
Message-ID: <20261204100723.690617374@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Trond Myklebust <trond.myklebust@hammerspace.com>

[ Upstream commit 31d90deb653a5c34d8d648b8a1b459b929be1a73 ]

If the TCP connection attempt fails without ever establishing a
connection, then assume the problem may be the server is rejecting us
due to port reuse.

Signed-off-by: Trond Myklebust <trond.myklebust@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sunrpc/xprtsock.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/xprtsock.c b/net/sunrpc/xprtsock.c
index 5ab0c52f8a3ad..f7cb45ae8cf96 100644
--- a/net/sunrpc/xprtsock.c
+++ b/net/sunrpc/xprtsock.c
@@ -62,6 +62,7 @@
 #include "sunrpc.h"
 
 static void xs_close(struct rpc_xprt *xprt);
+static void xs_reset_srcport(struct sock_xprt *transport);
 static void xs_set_srcport(struct sock_xprt *transport, struct socket *sock);
 static void xs_tcp_set_socket_timeouts(struct rpc_xprt *xprt,
 		struct socket *sock);
@@ -1611,8 +1612,10 @@ static void xs_tcp_state_change(struct sock *sk)
 		break;
 	case TCP_CLOSE:
 		if (test_and_clear_bit(XPRT_SOCK_CONNECTING,
-					&transport->sock_state))
+				       &transport->sock_state)) {
+			xs_reset_srcport(transport);
 			xprt_clear_connecting(xprt);
+		}
 		clear_bit(XPRT_CLOSING, &xprt->state);
 		/* Trigger the socket release */
 		xs_run_error_worker(transport, XPRT_SOCK_WAKE_DISCONNECT);
@@ -1770,6 +1773,11 @@ static void xs_set_port(struct rpc_xprt *xprt, unsigned short port)
 	xs_update_peer_port(xprt);
 }
 
+static void xs_reset_srcport(struct sock_xprt *transport)
+{
+	transport->srcport = 0;
+}
+
 static void xs_set_srcport(struct sock_xprt *transport, struct socket *sock)
 {
 	if (transport->srcport == 0 && transport->xprt.reuseport)
-- 
2.53.0



