Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869536;
	b=iWt4a0YF6qRGNRat6Uq6Iv3BOBNz9+RfGhSWJuD0RW2S3ouE17ub+daL8ZTTFqPpJi+3
	 OSQIhV4d7FyGEhqHSFgffg7n4MIRd0e+D5htKW3MIQkSLaU9sc+r1rv7j4B8e55rlFR5i
	 gGwWG3cv/z0cpnby+PVHuviIN1BHiabZryOwJx1EjQiNZLBUghnCf1YAuRVdcmgG9YF/q
	 Noav42jJZprzgU0x53/5He7gbcTGAY1D27/AQQXykotzkaelTGxlEF0X2kaYYw1hNovKq
	 z9WMo7Ohr/FJJ3LJtUaWlrTb7RDd2NTE6nFMDkV/pB1r3Ehqv3MKZYRbph/7QuXiVHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6VV3zt4D40Cv9k8bSHaPsN+Gcnm6ofgcPoipAhHJnI4=;
	b=Nodr9NSqyFYm6DGqmeGNH/08zaZnGn59V27T/DDaBvKHofSBPwwCGdttF4VdCnTm9o2b
	 VFsRRicCPizNIzOrIDGsT7YIsSIiLOtxwqHNzzI99Rc/DNKE5OIaFgEs/BZ72V3ABFN1r
	 8lZ29X9QhhgrFCQk+rWwTbrIw73yV33CqLaO3GJw25ShianQoqcV/2lROjMFI8U0LM0C2
	 oY7O3eceDe49nBJ9wNj09352zJGSOpT4XgDKedjBAnLGJ4acIkZBOVBDm9gBHlTo1RpHj
	 W5CZrpCBwF2kXCG3yLo+wXPbVJUMWJowTJkM1uU5z7JwFiWNg21lqPt0McCnJTTvesw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iWHUxv9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E393A606A33B;
	Mon, 21 Dec 2026 16:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iWHUxv9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548661F000DB;
	Mon, 21 Dec 2026 16:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869535;
	bh=6VV3zt4D40Cv9k8bSHaPsN+Gcnm6ofgcPoipAhHJnI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iWHUxv9tvuX0kAVEenJc/tNXn4wFeuBSchFXCf0prHea3XdRKfK6LoacBNLlQJshV
	 CbXCkdhRqBN8cDX2Si7+HZYBDOWZWIVgSLr1PY85OCh+jspAiyhdqOAEH0WLepJLVj
	 52+VPKBMnSHUTMNL9mIr+koTpJUtz7bl5Kvyymbs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 073/336] i2c: mxs: terminate and unmap DMA before releasing bounce buffer
Date: Mon, 21 Dec 2026 16:50:14 +0100
Message-ID: <20261221155105.024910280@linuxfoundation.org>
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

From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

commit 64d3fa5a315eb1cf3cfb6d8a6f2980e1dd82a927 upstream.

Fix three DMA buffer lifetime issues in mxs_i2c_xfer_msg() and
mxs_i2c_dma_irq_callback():

1. On transfer timeout, i2c_put_dma_safe_msg_buf() freed dma_buf before
   the timeout path unmapped sg_io or stopped the DMA channel, causing a
   use-after-free during DMA teardown/unmap.
2. mxs_i2c_dma_irq_callback() called complete() before
   mxs_i2c_dma_finish(), racing dma_unmap_sg() against
   i2c_put_dma_safe_msg_buf() on SMP and risking a double unmap if the
   callback raced with wait_for_completion_timeout().
3. i2c_put_dma_safe_msg_buf() was unconditionally passed xferred = true,
   overwriting msg->buf on timeout or controller error.

Leave only complete() in mxs_i2c_dma_irq_callback(), terminate the DMA
channel with dmaengine_terminate_sync() on timeout, unmap sg_io in
mxs_i2c_xfer_msg() before calling i2c_put_dma_safe_msg_buf(), and only
sync back to msg->buf when the transfer succeeded.

Fixes: 62885f59a261 ("MXS: Implement DMA support into mxs-i2c")
Fixes: 5190417bdf72 ("i2c: mxs: ensure that DMA buffers are safe for DMA")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: <stable@vger.kernel.org> # v6.3+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261212004418.25588-3-gianfranco.mariotti94@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-mxs.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/drivers/i2c/busses/i2c-mxs.c
+++ b/drivers/i2c/busses/i2c-mxs.c
@@ -166,7 +166,6 @@ static void mxs_i2c_dma_irq_callback(voi
 	struct mxs_i2c_dev *i2c = param;
 
 	complete(&i2c->cmd_complete);
-	mxs_i2c_dma_finish(i2c);
 }
 
 static int mxs_i2c_dma_setup_xfer(struct i2c_adapter *adap,
@@ -601,11 +600,14 @@ static int mxs_i2c_xfer_msg(struct i2c_a
 
 		time_left = wait_for_completion_timeout(&i2c->cmd_complete,
 						msecs_to_jiffies(1000));
-		i2c_put_dma_safe_msg_buf(dma_buf, msg, true);
 		if (!time_left)
-			goto timeout;
+			dmaengine_terminate_sync(i2c->dmach);
 
+		mxs_i2c_dma_finish(i2c);
 		ret = i2c->cmd_err;
+		i2c_put_dma_safe_msg_buf(dma_buf, msg, time_left && !ret);
+		if (!time_left)
+			goto timeout;
 	}
 
 	if (ret == -ENXIO) {
@@ -637,7 +639,6 @@ static int mxs_i2c_xfer_msg(struct i2c_a
 
 timeout:
 	dev_dbg(i2c->dev, "Timeout!\n");
-	mxs_i2c_dma_finish(i2c);
 	ret = mxs_i2c_reset(i2c);
 	if (ret)
 		return ret;


