Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870160;
	b=h5GfZGXwpc19TPjAAUY52OKZolB2Xi+vLmKXX9weW0ZjgHv+y/QAyuGudG+8zUvrRiV0
	 0MDw1XYJmW4bZCPdJnmGj+pCTy+EYod1pY8wAhn8PNcJI4rnzmaGTkESOeff0/GPiOorP
	 h13ze2p/mBemehPEXUkL4iOqXmbASlPM3hR66WHdggWTjHFqtvpNzqyekbDI/SbwDm8TB
	 5nDzb+ypxo85qjVIt2T1PfOwd2igjzNqqraNvclPgSyUMBskY3sGuMpQ+SGpF9dLcU9YE
	 3ks1A/NR+kfclWuh0T0Z0IQIOmyuRONlNMqAzkZhN+KnTo/6tYlSgDQxCYZRm/Y0kfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RyAhJIDP11VIW6ygPWt4WOL7ZYAOiwUfpXm+LjKvmV8=;
	b=vhmW37FVeMCKWJryA0+lXMsjDDd0nFhGCy8F7FjfDvyHc4p8BRRG77HT9Xx5gty5cw3b
	 2+6Z93fr1DfhUziVOnsuud6JcqCQnCWZ8DCLWVP90BD6dHeagb2lVj5DHX/L7mbkkKF4u
	 +Lyb2nz5PXC9+37zqq4q9nCiXRZ/vUO3mjnSeTEnIJzEIfcwR/T520uKdCcCu6SNdW6pk
	 L8ASJ0b452uK4y7zyE3FlY/5uoHSm4af8cgUweI0g8GOq2uOBkokTe8t5HydiEKtVN2dy
	 2OQlg69gsH7DMyPvlh2h4c1cDMC0klLeICJhPZEzyY+sjaJ6MA6eLyzPMTVVrJDsJ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kGbrILDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA64606A31A;
	Mon, 21 Dec 2026 16:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kGbrILDZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0141F000D9;
	Mon, 21 Dec 2026 16:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870160;
	bh=RyAhJIDP11VIW6ygPWt4WOL7ZYAOiwUfpXm+LjKvmV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kGbrILDZzc9mTp7faGZn+LtRb61lLU6j9rBABh14kRrGZfn4o/DmBM0ifGYHG1teI
	 vnELC6/flPJ1D3Lsv50Dgp/aBl3LU/J22/sGdaurnPeicbZ4FtjiWReC/y61onCFYf
	 zZlQW4wjRJHrbS6knaAoJZKssz5p5+YwxlRCU06o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 318/336] i2c: imx: wait for a DMA transfer in one helper
Date: Mon, 21 Dec 2026 16:54:19 +0100
Message-ID: <20261221155110.775453128@linuxfoundation.org>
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


