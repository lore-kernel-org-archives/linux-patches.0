Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869503;
	b=WOmeuhmHdTebjo0T2E2C4K7aTdhJBT7aE07U4YyNUXNUIN1fdYS+TclJ5/pnMfmtoA5Y
	 BEQjpaZP8QntdIMrFTTmAZXzsPrXjDf+g13TU4hwxWNHnTp7lIUxjdKAsci83c9fZLd7h
	 ZzsqwxQWKDqlbSJ3mnAzs0EgKjc4xqptYnytyoFzAAD8OAa+H19KdrRHyGzw3ZeZXPCWe
	 HigfM5wyV54K9frXGiMt4dc9/L0mDb7199mmePKTz9JISMkWINE5/mAgYQ5M48ktfC+rp
	 zWLXjuEo6ZZc/PR4GxTDIyYXoiyC9lA49olRWvzTsvYDPypDM0QLY870MKRuK955Tmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869503;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xAAXqauL6O+rxXFakApmH2Vz2My8XTQx7FoFm0GaEdI=;
	b=imSJlf9r/S76VsAqiEgCTvxthPFb1ICxtDqjU5SGS2AGvFeFfZBE8+oxgAEmYUwY9RRk
	 W8RFt2jp+oCiQGJtOhR+XkaTsPyK4L+jPNkCb5wO9q/VqdhFlTclk+B/1c2r0khtH5SAq
	 O/Sbz6h0NUi/7meLjxMj/Hkcl1Qk4EUXRI2SSxi9zjmuwTIJqWi30amtm+S/TmxKMTVjS
	 0DuVwPwknWmnxxyZii4UMIVgQWbAyof+BDHDhR4Q0+HZwN+FwHsl4/42NL2brqBAuR3Cb
	 G4HP+6KbRvD6Q0ZqPqO4tIFuo3K4+9tkT1a0uuFqNEiTukJjfTVzz/xBpFDD9oYrUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g+2aZZVo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C95606A31A;
	Mon, 21 Dec 2026 16:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g+2aZZVo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2BC11F000E8;
	Mon, 21 Dec 2026 16:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869503;
	bh=xAAXqauL6O+rxXFakApmH2Vz2My8XTQx7FoFm0GaEdI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g+2aZZVoAqrCc5iMzVfEifg+BNe8R+M1RSRaSIf5rVh4gmHy6FvJ+NGosa7no3eb8
	 akiuIWdn1wswaka/A1B5V5KRk65aJjKNeS/CbLO6CG/jmtucTzsPNrFwFtu5ohLjVi
	 mee+Y3uDDHwOs8qnMK55Zw9Vxr/ZJ0m5+rnCoEJI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 061/336] Revert "i2c: virtio: Avoid hang by using interruptible completion wait"
Date: Mon, 21 Dec 2026 16:50:02 +0100
Message-ID: <20261221155104.743174703@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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


