Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869338;
	b=VI++7nJGNNZpyRfkH/KYF7sh9dqrl36hatP4yIj1RrW+3kUhlNWDHk7h8ZoYP89w1sFD
	 HWG9M4dH/XTPPC+Qzf6rzaSFB313wxOjQk5PUZ+WPQzIdy9Rsiq0nP3/wSwAQcBSeePdt
	 KKtHExVCWkpZSRPhTjt1s6bvMc6JKzACAGAKuU3M1hJyylBEQ4NZNyyPCSkXJRAZ3/XUe
	 s4Qs9wJ8mut0xd1Zcg/T4RvvJ461nkaEucWtmUBV1vF9cBu+51D5p7KKowMmSIlxzhoPP
	 B5akv5yoNp3nh7D/OQVBTq1XPeP5FhH/GRjYCogqBKwOSqM3rDBWQaZQXhPbaSQK+PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zvwuf5IP6BrbJzAsAd8JuWBb588R10WXJhCiMRSeKh8=;
	b=UNHD/UW5JaJJDTpSjfSMDb/CCOZ2epeeQlEBySnBhARBNe63X1v5ZRzPWB7GT1FZxBED
	 iqWMAlm5T77LEq68WkYi7SQRBrv5PGusElo0C1dLJaK9yqHUUrHvf1IkkR8471Ptgjhj0
	 q8nbhtkh0UhITKg/Yz+NM8Vv9L8SHa9sSIEVckX2S9u2kba8jRXDNQBxkfDNOdLMNaImu
	 hW3aNfs5tJq9HCloe96O5DEEjFURBjLk4Zttip1VNAhpzr1ccTopCofJ9pnvpDwUIAl71
	 pEZxewqSJFrO84A+Y8hbNcgikVvr0zTyxDhQlGcXf62ej5BXS0y8hw2lLaeShlwbQjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PAXNHS8E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E580B606A31A;
	Mon, 21 Dec 2026 16:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PAXNHS8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531661F000D9;
	Mon, 21 Dec 2026 16:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869337;
	bh=zvwuf5IP6BrbJzAsAd8JuWBb588R10WXJhCiMRSeKh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PAXNHS8ECdQKOrjzqfHQZpxo8pUl+FawugXgO+5NqQTZ1LSOy+SeM+KQmsJX0N3L0
	 bpL69PgmGh0/4swyZpkXYsIIZfu8GQGdkGuN9jN39AWJ8WDAbfT/akKRIlYOYFFxqP
	 V3/cVl2XqCZFGMwbUDYVAbPpxUXuswfj6StcGXD0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 354/359] i2c: imx: wait for a DMA transfer in one helper
Date: Mon, 21 Dec 2026 16:54:14 +0100
Message-ID: <20261221155114.244708612@linuxfoundation.org>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

[ Upstream commit 2c5dc3ef342c1c41b5a4d1f95f6858c7f13fcd1a ]

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208181036.1795541-3-mehmet.fide@gmail.com
Stable-dep-of: 603d50c9660e ("i2c: imx: unmap the DMA buffer when a transfer is terminated")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-imx.c |   37 +++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *a
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1176,7 +1191,6 @@ static int i2c_imx_dma_write(struct imx_
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1201,13 +1215,9 @@ static int i2c_imx_dma_write(struct imx_
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_8bit_addr_from_msg(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1276,7 +1286,6 @@ static int i2c_imx_dma_read(struct imx_i
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1299,13 +1308,9 @@ static int i2c_imx_dma_read(struct imx_i
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {


