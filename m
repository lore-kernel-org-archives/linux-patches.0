Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868711;
	b=EXXuHC0coReYNPXrbDE7C9GnY+Ye1smqqc4Zng3faRjx9lO7SPLDK6Kw2aBUyrQ2hNYp
	 QaUgNPu4WfNvFJfS2skHAlsYDWNiob5754mbWByJCNMBEdPhpPN8i9itsTtolODA3JESY
	 BbRQd0llCEuIP454LUwxjWNPxtPOEQsDqy+iwhBNo02ZnUhG1QwG/kA71sX3HijEV8pqf
	 JRCjh4oNyHEdpHB1Oo2TWMXLhezDzbwPrxeLX/NgUBb1rHmLgrVM/AgifBtBVKpsheUZD
	 6DEoI5yISkxQV/3V8oaGfqzmLclNC21ME4+bOAvg/YcLHKx9ExR+AnehrT0WHSz89fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uU0U1fLUp1m93XFdkEDR/vnHwqhvjM+fmIuzRaikU0g=;
	b=KgEqwLzmhdZEZQsHpNIJtbhwn4/DJnLxt4mKjWI5IchVwxI4PAzXALmr3nQRtBl2gjw8
	 upp2s30yvaXInm31BXmF2hONONj847fsNlqMeH2G/PucaVnMMlFQ4zqF9zSXlqtjqqd9I
	 GRsInAfgpZfwnAFcWvpJeSWp7+kqI+jN2BVQo2RByVm6Ss8CqsiIs7Fi7Bs+GBBndmi/q
	 rKrOE+HbAP69Y00e/IvNQVQKAQ5a7GtMjcDfn4SitRRX8EgXOBfGhdNDnZ32od6NWjL9y
	 kKONWRSOINmXGXekrmrHqT8Ni/nmbcI8TS0icMFgl3+cBJ6uETfy9zN5cpqifDyn9Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K5AIYZ1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D643606A31A;
	Mon, 21 Dec 2026 15:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K5AIYZ1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0151F000D9;
	Mon, 21 Dec 2026 15:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868711;
	bh=uU0U1fLUp1m93XFdkEDR/vnHwqhvjM+fmIuzRaikU0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K5AIYZ1KlqPQamRBEmXn60ymdZenoFTVSKIawUDrjBfX8JHN0uIqUuxPf4qKP3Rq2
	 Ido37ehHnD6NaTHKx8FP8hHR7e9np8QYL/R29yc/+hMMjjsYRNiQOQYe4brucFTsQ6
	 4I/fMgbEgKAZFxOBRbMN4KPx6VIB0puy6uXD6Ciw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 105/359] Revert "i2c: virtio: Avoid hang by using interruptible completion wait"
Date: Mon, 21 Dec 2026 16:50:05 +0100
Message-ID: <20261221155108.503517216@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

commit b707db9a2cb2c808f7012ad068941184eb4383e0 upstream.

This reverts commit a663b3c47ab10f66130818cf94eb59c971541c3f.

When a transfer is interrupted by a signal, virtio_i2c_complete_reqs()
stops waiting for the remaining requests and virtio_i2c_xfer() frees the
reqs array while the virtqueue descriptors are still in flight on the
device.  The backend can then write into freed memory, and
virtio_i2c_msg_done() calls complete() on already-freed requests.

Commit 84e1d0bf1d71 ("i2c: virtio: disable timeout handling") removed the
exact same failure mode caused by timeouts, concluding there was no simple
fix because the buffers must be held until the device returns them.  A hang
due to an unresponsive backend is preferable to guest memory corruption.
Restore the unconditional wait until request lifetime can be decoupled
safely.

Fixes: a663b3c47ab1 ("i2c: virtio: Avoid hang by using interruptible completion wait")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Cc: <stable@vger.kernel.org> # v6.16+
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20260922050251.403857-1-oss.patchbox@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-virtio.c |   15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

--- a/drivers/i2c/busses/i2c-virtio.c
+++ b/drivers/i2c/busses/i2c-virtio.c
@@ -116,16 +116,15 @@ static int virtio_i2c_complete_reqs(stru
 	for (i = 0; i < num; i++) {
 		struct virtio_i2c_req *req = &reqs[i];
 
-		if (!failed) {
-			if (wait_for_completion_interruptible(&req->completion))
-				failed = true;
-			else if (req->in_hdr.status != VIRTIO_I2C_MSG_OK)
-				failed = true;
-			else
-				j++;
-		}
+		wait_for_completion(&req->completion);
+
+		if (!failed && req->in_hdr.status != VIRTIO_I2C_MSG_OK)
+			failed = true;
 
 		i2c_put_dma_safe_msg_buf(reqs[i].buf, &msgs[i], !failed);
+
+		if (!failed)
+			j++;
 	}
 
 	return j;


