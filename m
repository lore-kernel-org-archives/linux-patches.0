Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869340;
	b=GCL7KM649hMIw6BypIyWryw5+v6p+AcjYuk4TR/zrbe2YnQFUe4vn52JqB1gIn/Uz8D7
	 8oCbEKOfDckjfR9wq9Bh6J4z9C630qsAwB/wy+1ucq6QFqtONXxUj3SxeH0uUfPXw1Rtl
	 CtYSVSmMCmPqPF5DGEDwCu+dqavUlVZWki0wQdqXR5fdOyVgI3RuMgu4jT3yLez4XeA9k
	 77Pwk3f6kd5oHhL/1CyIaLQYTvVJKzZHlLINTF4pXBwGXV0vVE6kP3fVn6J5iYgn8ZN2c
	 7TSfiTaf6aDAUH3wAdN+DbpDWcCg2+6oiGopMAvSwFfL9kksVco1EJxhQ1deAmRVjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eck9zg7y342PidnJASilCf1JhrKS7wL/1nii45z2kgw=;
	b=hPWP/qkJkgdd2yw1aqyhp965qkz0jymhpLBS1stYTtsRpyCSk1mJb8JREpvYLGU43uev
	 0afuUvWsalm7dRPrWjokuhh9T9prgiD7+wgaYAF+VbEsLfxjKCvsC2+W3EomlMdPmPh1k
	 ZC2FuYv5tjDyNG0K0Vou/7JXjcxT41whbKj7++bTycNymemjiC68tY6P+POueU2SFrkWz
	 wVduNHzJ5yFpvV2kddohFn2Wi2EIHXp17job2WAv8dCCI54N2xH/3C+FnxBT8LZG27F1z
	 ETMOVYB4iaH2Y9saSVtwQ+WzBYFytkp8v4ZQWRkAwOzMnYzSCA/I1zdEp+uaufwa8cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=liFr+mLP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D7A606A31A;
	Mon, 21 Dec 2026 16:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=liFr+mLP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C49231F000D9;
	Mon, 21 Dec 2026 16:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869340;
	bh=Eck9zg7y342PidnJASilCf1JhrKS7wL/1nii45z2kgw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=liFr+mLPoJNdnzn/8HA0180UE5PlJloVi/yrS+GemtjSTUaq7gYSFYuDjJGCsbL4q
	 FVGTU6lr8qTKzdeibFFJ0l9ALB2AqPFCw6cL2Sq6FlnTzy3XplSyuxOovYj4nvrEXL
	 xQKOpI8HeSvcNPG1b+9JaAMeMkfSOBOZLVGdKLL4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 355/359] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon, 21 Dec 2026 16:54:15 +0100
Message-ID: <20261221155114.268945070@linuxfoundation.org>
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

[ Upstream commit 603d50c9660e3a1ea29c97183c4ea48e1582ac73 ]

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Requires: 2c5dc3ef342c ("i2c: imx: wait for a DMA transfer in one helper")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Cc: <stable@vger.kernel.org> # v3.19+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208181036.1795541-4-mehmet.fide@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-imx.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *a
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }


