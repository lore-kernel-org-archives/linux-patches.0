Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389541;
	b=xpLQb8q7fLSS33PToPd++Jch/mkLKaZo6qOk8wsAsaO3vxlD5CYPzRnLChPY5xt4HwHx
	 ZswDy1K85/XKx65nDV/sgRlqwSfaWbFE5SnFremmd8cDRgSc5NnKBwJut/qapld73GM/D
	 XOHyO+unMBNpeMGHnIXrmdx6m27aoCCBKedjdxoVp6qeGA+wOMZVwAA8qLTCXsYUIgCxm
	 2STv0dERPnQSRsl/KKwQPR98neOSuGbemG9L3q3n6WBIHLKp+wW+f00jDgzXP+yjsOM/1
	 NnjZ7hP05EiCMcTfQUpk7TEFhIbUEdnceUgs80UWke5NhY89pj1rm65tulXKb2AbvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uAmpSfMIKLBVfrBqAQWJdNv/vdViep6mZTJC2t+SMyA=;
	b=upJfpPTYavc8RTbiiehDSZibNj6jF8UJUGJ7i6sStOGl1uaM14pWTiDqVz9GQZSc4xn6
	 0DQ8WhujLah4nPJgE48s+zlufXGP6IMufykWs/iY+GI4IH2vh6SONOSgWiyA83OTLiMki
	 RYYKy6PYA9SUFY67+XzIgJvnig/e59fMu1yB0sA887YPqZi+iB1cl8in9Nh28uK3ohf3j
	 j9+BqxsQutHTLRJpv7xmWxywU1TmCvOqpcUTQXVqEcRTpOgxJ9QDZNRPt89wX9L3ilicv
	 b49lUI5Ez7J/i5uJlB7hvypElR64RNt1kIleWUhRkBat9ihKYvwkHTnLrOu0vBxLoaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DSEe+laS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB412606A32D;
	Fri,  4 Dec 2026 13:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DSEe+laS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F091F00931;
	Fri,  4 Dec 2026 13:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389541;
	bh=uAmpSfMIKLBVfrBqAQWJdNv/vdViep6mZTJC2t+SMyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DSEe+laSODlNTwwN3GkW7CehRTB5LTnsHOT2jhoCHlMNo217ZSzKxsElpzQz4/W0Y
	 bB0KofRmzSD9qp8lR+BtPCKz6t7l3iV1iphJxmXDo1TyaRZeE1T05sUjNWpBZzumnZ
	 yHCmJWM8HXf/DgJTwZJ8CAX3szPWcHz+wvfaOHJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 1033/1059] vhost/net: Fix receive queue test in busy poll
Date: Fri,  4 Dec 2026 19:09:24 +0900
Message-ID: <20261204100710.725688702@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Xu Rao <raoxu@uniontech.com>

commit cdf84b850584574fc81bd80990d3bf1cf81b6a00 upstream.

sock_has_rx_data() returns a positive value when receive data is
available. For sockets without a peek_len() callback, however, its
fallback returns skb_queue_empty(), which has the opposite meaning.

An AF_PACKET SOCK_RAW socket is accepted by get_raw_socket() as a
vhost-net backend, and its socket operations do not provide peek_len().
With busy polling enabled for this backend, an empty receive queue is
treated as ready and a nonempty queue as not ready. This can make
vhost_net_busy_poll() stop polling prematurely or fail to stop for
queued receive data, and invert its receive-side scheduling decision.
TUN and TAP backends provide peek_len() and are unaffected.

Negate skb_queue_empty() so the fallback matches the callback and the
readiness checks in vhost_net_busy_poll().

The issue was found during AI-assisted code review. The helper's
incorrect result was confirmed on x86_64 running 6.6.0-amd64-desktop
using a temporary diagnostic module containing the original and fixed
helpers. An AF_PACKET SOCK_RAW socket, without PACKET_RX_RING, was
bound to loopback in a private network namespace. Across three cycles
of sending and receiving a 60-byte frame, the original helper returned
1 for an empty queue and 0 for a queued frame. The fixed helper returned
0 and 1 respectively, matching socket readability in all nine checks.
This tests helper copies on real sockets, not the running vhost-net
busy-poll path; the vhost-net module was not replaced.

The patched drivers/vhost/net.o was also build-tested on the net tree
with x86_64 GCC 12.3 and W=1 under allmodconfig and allyesconfig.
No end-to-end vhost tests or kernel selftests were run.

Fixes: 1576d9860599 ("tun: switch to use skb array for tx")
Cc: stable@vger.kernel.org
Signed-off-by: Xu Rao <raoxu@uniontech.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Link: https://patch.msgid.link/1B3A1B72438119BC+20261120033824.681219-1-raoxu@uniontech.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vhost/net.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -515,7 +515,7 @@ static int sock_has_rx_data(struct socke
 	if (sock->ops->peek_len)
 		return sock->ops->peek_len(sock);
 
-	return skb_queue_empty(&sock->sk->sk_receive_queue);
+	return !skb_queue_empty(&sock->sk->sk_receive_queue);
 }
 
 static void vhost_net_busy_poll_try_queue(struct vhost_net *net,


