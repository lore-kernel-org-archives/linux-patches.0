Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913169;
	b=2gCh8otcjaZJmUPh6bLGAy4hExFgU4c+7zFg4FBlaLKVi80UJXMCuwe/R51XMJ5RZvrM
	 Ze6TpGPTdcy8b3kWmAD36Qh2IgSapiCuilFsGf1Ex2Ki4Bf13bwOyzO4orT7qu/N/SLKl
	 PMFtmwUr3UBsBe0trslA/f6YlriLHAX0IPlL5ViS0Ljc13Vkp3JCCs8fD8e7RuNyYWW4t
	 gGbdJd4bZhs0jh6CRl1FnSMzLRiLEeNe2t8dV85knxX945DP0mSRbTq0pp4Wwhk8ACgjX
	 LND5Y7sBqpWJpmQ8lbBaf8ZREXKY0l5N7HoT94JHGIeNfbBt2vPkdQrMZv6rGEYc4Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fWA3ucxHOsxqW8tmUREkriEGSKRvx9U2olDgZzYFZAU=;
	b=AQZzdaXo5kuYNnSDw9HGBr7lr/+3kGZ69HqUJtfsQxxdAhu+Vg6SMKl2/Iw93iH5KIpz
	 82Pz0VbYDvU8Wuy6NtGuJqd8qlS7u/mueUfzVLT+lbYtEZKlNaAhzWnh8AeqKWKgDiCtq
	 qfxTHWSDEL5aAMZ/Cl6+FyIA4Eb11ZqR+Jnufd/CkT1Zi1F0bH8N4PNkzdBF+I5KmpyBD
	 AfgLEGI6A9fjHwhDOIJWR2fbApZ6WSPci/Z8BdbIFXz2dUjuDK7ZE7NWiy108nWKM19XZ
	 p2ozzgRWkLWxAahEILtCJ8/kohZt+fQ5LNMfS3LY9RVLXvBF7YyhVuuXB0PU7PCCbQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NeoDmtJr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5831606A31A;
	Thu, 10 Dec 2026 14:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NeoDmtJr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14B671F00936;
	Thu, 10 Dec 2026 14:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913169;
	bh=fWA3ucxHOsxqW8tmUREkriEGSKRvx9U2olDgZzYFZAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NeoDmtJrIUexaEOmVseGZ3dGh5rMbou52Ks9Q2oIuGs35EZD525N44uHANuqM20P9
	 Ybpg41b0gIOwEZ/Ers8slGNUY6MwMkGKskX8pNWwmbhNeHLSTQ8awig8aGVcweCdK1
	 xE6/X2WSPoEOFVO4xfnWw0xJ3SLdxQhoOyOuMsug=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felipe Pereira Stival <v0idpwn@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 418/588] tls: dont hide a queued KeyUpdate from poll()
Date: Thu, 10 Dec 2026 14:38:10 +0100
Message-ID: <20261210134042.589343808@linuxfoundation.org>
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

From: Felipe Pereira Stival <v0idpwn@gmail.com>

[ Upstream commit 285ca329ad4bfc32d0f383340c40a40c8157ac7c ]

When application data and a KeyUpdate are both queued, the recv() for
the data can also decrypt the KeyUpdate. That makes a rekey pending,
and the KeyUpdate is left on rx_list because its record type differs.
tls_sk_poll() reports no read events while a rekey is pending, so the
socket doesn't poll readable although a recvmsg() would return the
KeyUpdate. A reader that waits for a read event before each recv()
never reads it, never provides the new key and receives nothing more.

Report read events for records on rx_list while a rekey is pending,
since they are already decrypted. Keep ignoring the records still in
the strparser, so once the KeyUpdate has been read there are no read
events until the new key is provided, as before. Update the
documentation to say so.

Found with a level-triggered epoll reader that does one recv() per
read event. Without this patch it gets the data and then no read event
for the KeyUpdate; with it, the KeyUpdate is reported and the rekey
completes.

Fixes: 47069594e67e ("tls: implement rekey for TLS1.3")
Signed-off-by: Felipe Pereira Stival <v0idpwn@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Sabrina Dubroca <sd@queasysnail.net>
Link: https://patch.msgid.link/20261118-v0idpwn-tls-poll-parked-keyupdate-v1-1-8e25101e7be6@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: adapted tls_sk_poll() hunk to keep the existing psock queue check alongside the strparser check, since the context here includes psock handling that upstream's lacks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/networking/tls.rst | 7 ++++---
 net/tls/tls_main.c               | 7 +++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/Documentation/networking/tls.rst b/Documentation/networking/tls.rst
index 36cc7afc2527d..12478b37aeef4 100644
--- a/Documentation/networking/tls.rst
+++ b/Documentation/networking/tls.rst
@@ -215,9 +215,10 @@ To prevent attempting to decrypt incoming records using the wrong key,
 decryption will be paused when a KeyUpdate message is received by the
 kernel, until the new key has been provided using the TLS_RX socket
 option. Any read occurring after the KeyUpdate has been read and
-before the new key is provided will fail with EKEYEXPIRED. poll() will
-not report any read events from the socket until the new key is
-provided. There is no pausing on the transmit side.
+before the new key is provided will fail with EKEYEXPIRED. Once the
+KeyUpdate has been read, poll() will not report any read events from
+the socket until the new key is provided. There is no pausing on the
+transmit side.
 
 Userspace should make sure that the crypto_info provided has been set
 properly. In particular, the kernel will not check for key/nonce
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index cdbf43e2556a3..7799ecafcf545 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -420,10 +420,9 @@ static __poll_t tls_sk_poll(struct file *file, struct socket *sock,
 	ctx = tls_sw_ctx_rx(tls_ctx);
 	psock = sk_psock_get(sk);
 
-	if ((skb_queue_empty_lockless(&ctx->rx_list) &&
-	     !tls_strp_msg_ready(ctx) &&
-	     sk_psock_queue_empty(psock)) ||
-	    READ_ONCE(ctx->key_update_pending))
+	if (skb_queue_empty_lockless(&ctx->rx_list) &&
+	    ((!tls_strp_msg_ready(ctx) && sk_psock_queue_empty(psock)) ||
+	     READ_ONCE(ctx->key_update_pending)))
 		mask &= ~(EPOLLIN | EPOLLRDNORM);
 
 	if (psock)
-- 
2.53.0



