Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433141;
	b=Zz6fUMb5VgsZWDjT4A80RxZRJ8N3BokijsFp+a37ZnAiJJKfKyioEsyFqUClB8ztnBlu
	 GHKrImUNFMCCYdWvsQI0WdCjGpfz1LLXYW38Rm7aRwFnpZk92KPDUo8I5d/FjMQy4TyL/
	 avcVZIIKSlJNJjGSFV5zWsKRCf9T6Njbk1xRPU+fMz3ajJsiyqPTfnTOXLKAehqwJW8SR
	 S+V4DHbtTHf/RyNA4qxYCuRJ5IGpgZh/C8JxNd32wFzrdUsQ+LEUrzTbpRG6EpfeYdlU1
	 sJh8GZAGqssbBUlS9lGXt5Z8jfKED+A68V5V4tIcDZj5X1vn11TH5gIa7C3WuN8vugw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7KZ02/MFJqWoRAt3tj0cHOV7aRyhoXXO0QRBtDr/xLc=;
	b=3zJDWiQJl937GihrreIV63twKjFFZYJqDDEQFtlMSVwTSA0nZvFV1vIL0gE4nKIEBqvm
	 CUOu8ZesgiOd2n3GUlu0bz0wilAE8guslSQDOSONxHzIPIfmCXjw9ZKImphg55BX8tgbQ
	 pwq9jJM/MAEE91b9BGzJQ6FgVNPR8IUQuFReg54QAj0fhW5WMOvrigDfVJyuZlEfjH5OY
	 UyUTtgEWDKbiPmxWi2c/6n/+8/wuIwxrs44BPEC4knykf5JoziqCFfYx2joCwESVXiUuk
	 ViK+nVx9pf+Ee7ntbJmmkFVtyixgamazQjPAFObh4+V7XdmJ8iXOtv3aiOvcB2YrpbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MUe4DsOo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB372606A321;
	Wed, 16 Dec 2026 14:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MUe4DsOo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8B21F01562;
	Wed, 16 Dec 2026 14:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433141;
	bh=7KZ02/MFJqWoRAt3tj0cHOV7aRyhoXXO0QRBtDr/xLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MUe4DsOowwJZ4DBLUrx/cb/QNQiulPYoPifgweT7qv9Y+cnbOq7oolB/hfhJdnJFz
	 Ay/ZJxpDNXWJcWpkI23iNoEXgqIrVYRwyeI3WP5wrY/gVj1Q6gluWdXw3IeDAUo/Kr
	 cb/B4vmxIfY5ZPqJmmVEU4kgQRvzdjWnmD5g3IM0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paolo Abeni <pabeni@redhat.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0099/1124] tls: avoid recursion in tls_rx_rec_wait()
Date: Wed, 16 Dec 2026 15:37:20 +0100
Message-ID: <20261216145345.110996258@linuxfoundation.org>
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

From: Dickson Wu <dickson.wu@certik.com>

[ Upstream commit fa381479d45d84171c19aa0d4ed7335030fe0c71 ]

When a ready record disappears from the TCP receive queue while the
socket lock is released, tls_strp_msg_load() returns false and
tls_rx_rec_wait() retries by calling itself.

The wait-queue helpers receive a pointer to a wait entry on this
function's stack. The compiler cannot tell whether they still have
that pointer after the entry is removed, so it keeps the stack frame
when the function calls itself again. GCC 14.2.0 and 15.3.0 and Clang
19.1.7 and 20.1.8 all emit a call on x86_64 defconfig with CONFIG_TLS=y,
both with and without KASAN. Each retry adds 128 to 288 bytes to the
kernel stack.

A local user can keep draining the queue with TCP_ZEROCOPY_RECEIVE while
a reader waits and overflow the kernel stack. With CONFIG_VMAP_STACK
that hits the guard page and panics.

Go back to the top of the function instead, as suggested when the
retry was added, resetting released and ret to what the recursive call
used.

Suggested-by: Paolo Abeni <pabeni@redhat.com>
Link: https://lore.kernel.org/netdev/b3a83032-8ed4-4d5d-9df9-6dbd02acac1c@redhat.com/
Fixes: 6db015fc4b5d ("tls: handle data disappearing from under the TLS ULP")
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Reviewed-by: Sabrina Dubroca <sd@queasysnail.net>
Link: https://patch.msgid.link/20261201-ktls-recwait-v2-1-12d374acc0ae@certik.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tls/tls_sw.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
index ea76a45956e15..8f2b25d3af1b3 100644
--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -1112,12 +1112,13 @@ void tls_sw_splice_eof(struct socket *sock)
 static int
 tls_rx_rec_wait(struct sock *sk, bool nonblock, bool released, bool has_copied)
 {
-	struct tls_context *tls_ctx = tls_get_ctx(sk);
-	struct tls_sw_context_rx *ctx = tls_sw_ctx_rx(tls_ctx);
+	struct tls_sw_context_rx *ctx = tls_sw_ctx_rx(tls_get_ctx(sk));
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
-	int ret = 0;
 	long timeo;
+	int ret;
 
+retry:
+	ret = 0;
 	/* a rekey is pending, let userspace deal with it */
 	if (unlikely(ctx->key_update_pending))
 		return -EKEYEXPIRED;
@@ -1178,8 +1179,10 @@ tls_rx_rec_wait(struct sock *sk, bool nonblock, bool released, bool has_copied)
 			return sock_intr_errno(timeo);
 	}
 
-	if (unlikely(!tls_strp_msg_load(&ctx->strp, released)))
-		return tls_rx_rec_wait(sk, nonblock, false, has_copied);
+	if (unlikely(!tls_strp_msg_load(&ctx->strp, released))) {
+		released = false;
+		goto retry;
+	}
 
 	return 1;
 }
-- 
2.53.0



