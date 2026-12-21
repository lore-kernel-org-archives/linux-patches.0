Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868736;
	b=Gb7P5vYiKzcZThox6hfBilEvWEe7O6567PfN9053md0ZQ1nClhSOMF9Ka9S9CtXgpL5Q
	 4FzOlL/rPeHU/H24dGmfDU95Mw49Bpvc9kJhyZlG2gpQ2Kr18PW1WobPShlWWv9CWamj0
	 S3828ZNU1CXGv0ttlMjUDELh83r5WxIVk5uBubYOwC+HIJK7/5fq+bhoBckttbj8IqX4R
	 G2za6dnGwffkeekFLR9g9jiPsgt02lfuZRtuUHaZsynm7h7BKDXXaymLAr6Vgq2saoPor
	 OZ8Uk1pXo2y83eCx8s/7pdoRjK0Ki5uvpJgRQVWPthGU/yGG4UE7svL1Z8GE2dWHXWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Ox3CngTolvnDHm526RPDib+kIIH1VBjDb2cW8/INus=;
	b=ZMUi7dMgT7gZ5Kh7la8kfRQOv8OTRgCOsvXG8BZau/t+3UdfyLmzh+5FwHfv1X5IlZAW
	 nD8mMLkHqzv7jW3cxe3DE5vl/36VhOZLAOTyCoRGm7rDTsBA/kyHlhTJxpsMUoYx2J0gQ
	 D5diGUvaFYBAaGjKW1oqDc8J34hek99zAfRQqheAnteur8LiyyL5C+jLRI/56SkTni4ul
	 iKQlCVRhYMyHElC6syB8eEX2IQroOHreaEOMkXDRsb3nT/z9ctakDngUGMjwH7EMAf+6J
	 otle3XFOS3YMZ01PhnltqQy5UEeq2QssY7wN0Dy5B98SjXQytfvsOBQ+vSenGtGoaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=inKC7Yeo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF8E606A31A;
	Mon, 21 Dec 2026 15:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=inKC7Yeo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6891F000D9;
	Mon, 21 Dec 2026 15:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868736;
	bh=5Ox3CngTolvnDHm526RPDib+kIIH1VBjDb2cW8/INus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=inKC7YeoztpEzhurOt5Dwhz1pY4iU/MTfsx6hxKrebDfDuFM4B6/AMFOF9awI9AqJ
	 pf4moxRRsjMo8FFqa7olsu0smTt6n7tkCbYObQ3h5g5ytZFOchHFR/Kp50LBtj/Nov
	 ACWBcASGmQ9N+egrxm2//lrJhW+XUN+lSzEhs4GI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 114/359] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Mon, 21 Dec 2026 16:50:14 +0100
Message-ID: <20261221155108.717677713@linuxfoundation.org>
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

commit ddee1e5c8c392d6672604b098ab12f8a7f44316c upstream.

A failed DMA transfer, such as a DMA write whose address is not
acknowledged, leaves its status in i2c_imx->i2csr. The next DMA read
then finds IIF set, returns before the address byte is sent and reads
0xff for every byte without an error. Clear the status when a transfer
starts.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Cc: <stable@vger.kernel.org> # v3.19+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208181036.1795541-2-mehmet.fide@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-imx.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -1583,6 +1583,8 @@ static int i2c_imx_xfer_common(struct i2
 	struct imx_i2c_struct *i2c_imx = i2c_get_adapdata(adapter);
 	int use_dma = 0;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {


