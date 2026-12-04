Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385336;
	b=scZs4ZGfnVt4mwzylke/nrIvH6XKyfViNvrL91vUL4Jd/p0aIcZWT3/Vh7wSUtWhwG5M
	 1mBLHCa/mbrOniOKRAqdzPDCt4VWKMB2EkG0ZEZgESI4/PNKndgi41h4I9DmiJ9Mh+pQP
	 VE8j7cjjUjOwLJdSZSswKCVCrR1FCJX/K/rt0mIwQTitOInZ9V5qXIYhZd/PJIm3DlR5p
	 5xtIOKvBISCAEvg01NuPC/yWcDYertgvoXmmW3pbYyal7ffYFL76yc1HUkrlsTXz2dI3J
	 GpmXiwGT0oSw6LS7Ej+faipC6IJrXo6J4wcdzRI+kihoPITW1eNLcFZfZwNzMcvXvlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xce78QFLTSRTqw7PYeJ2FR+8xYN3FKk/tUufQ9FfaLc=;
	b=RhmSe7jmFnvHcEcdY6/XhT027ne3a+9Gd9QU3CBV7LMSrcfm1TxMTHYmxDmFrfH/Bsd+
	 dMWHmcPHdlXyircH9MK7PAHXMlMmpVDcWnKkqVJQ1caaGIf+q3i2CtmFV570TjPciECtt
	 D0//r0H9954L7H6K5eY4VSk1AfzxluNTOaxjnL/RWqELFDjFzu4OdyNZoFgLmBbF1E7Tu
	 It5kPpRWz/kLZlch1oUYXYDE+fuWWsUo3SfgizPEuLTMbiR34gSKvTtBk1JGucJHRARBO
	 o3GAcTHPXKDrb1UtpwcQiR5k0lwYIibxYYazuDIaKgvUL5DhtrgsvHuovrvsYQTNajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9oYorK8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18BA606A336;
	Fri,  4 Dec 2026 11:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9oYorK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 329E61F00897;
	Fri,  4 Dec 2026 11:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385335;
	bh=xce78QFLTSRTqw7PYeJ2FR+8xYN3FKk/tUufQ9FfaLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9oYorK8824a6WAisz2WGL6W6Lc19TT9s4mkV3XX3ARFNG216LC/9+/uNvVyLU4+W
	 mZETJDxzlH4Kmnah1icVsBPkCuu/rplWmSDx357N3GhZXwnJk4dR/fcVEiaH2p1ZKw
	 I90waVtic72f0T1AfsG8JuVUE+tVAa3eugKUxp0g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 0515/1167] tls: only install push_pending_record for a TX context
Date: Fri,  4 Dec 2026 18:59:02 +0900
Message-ID: <20261204100715.478929701@linuxfoundation.org>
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

From: Rishikesh Jethwani <rjethwani@purestorage.com>

commit c47e766c5307c06a78304582b2b5b5ab01ee1358 upstream.

tls_set_sw_offload() assigns ctx->push_pending_record for both
directions, but the hook is a TX-side dispatcher. On a socket whose TX
side is HW offloaded, tls_set_device_offload() installs
tls_device_push_pending_record(); any later TLS_RX setsockopt
overwrites it with tls_sw_push_pending_record(), because
tls_set_device_offload_rx() itself calls tls_set_sw_offload(sk, 0, NULL)
for the software half of a successful HW RX offload, and so does the
fallback when the RX offload is declined (NIC with TX-only offload,
tls_dev_add() failure).

>From then on tls_handle_open_record() (a TLS_SET_RECORD_TYPE cmsg after
a MSG_MORE send, or the close path with a pending writer) runs
tls_sw_push_pending_record() against priv_ctx_tx, which is a
struct tls_offload_context_tx, not a struct tls_sw_context_tx, and
reads open_rec from inside the offload context. On x86_64 without lock
debugging that field overlays sg_tx_data[2].dma_address, which is never
set, so the push is silently skipped and the data buffered by the
MSG_MORE send is later sent under the cmsg's record type, e.g.
application data in a handshake or alert record. Enabling
CONFIG_DEBUG_SPINLOCK, CONFIG_DEBUG_LOCK_ALLOC and CONFIG_LOCKDEP, but
not CONFIG_LOCK_STAT, in the tested x86_64 configuration moves open_rec
over sg_tx_data[5].page_link. Once populated, its page pointer and
scatterlist flags are interpreted as a tls_rec pointer and dereferenced
while reading msg_plaintext.sg.size.

Only set the hook when initialising the TX side.

Found by code review while developing TLS 1.3 HW offload rekey support.

Tested with HW TLS TX and RX offload on Mellanox ConnectX-6 Dx (Crypto
Enabled): after setting TLS_RX, send() "AAAA" with MSG_MORE, then
sendmsg() "BBBB" with a TLS_SET_RECORD_TYPE cmsg for a handshake
record. Without this patch the peer receives a single handshake record
"AAAABBBB"; with it, an application data record "AAAA" followed by a
handshake record "BBBB".

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
Link: https://patch.msgid.link/20261102213011.4191020-1-rjethwani@purestorage.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/tls/tls_sw.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -2896,7 +2896,8 @@ int tls_set_sw_offload(struct sock *sk,
 		}
 	}
 
-	ctx->push_pending_record = tls_sw_push_pending_record;
+	if (tx)
+		ctx->push_pending_record = tls_sw_push_pending_record;
 
 	rc = crypto_aead_setkey(*aead, key, cipher_desc->key);
 	if (rc)


