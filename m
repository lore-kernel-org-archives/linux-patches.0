Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869630;
	b=cNgI0MCbSuXmhXmrUZ3WTvuN4CKJn8LkaQyNkYLKc/9Wg/s1LEq7ZI6a0cU17aR/K+xK
	 RsKgQ6GftDWBi+LVJ9eKhmJ6iBXU7kfu0C4OZusKHjUAY0Btb1beH5oM36V4mN3pStPjH
	 vdqscjlUS8sj9Oz/RIfS9B8O8bTpMtM2FpOSZ2UHVKZRu4H/fLHBBhVFCJiV8N7Rn061/
	 xANF4rfR2zFCxzvgiQGiAEz5bLVKkbq9/4LuLwh9j2bboFpEh7TvjFy70QuybAuJDglTB
	 guR7dYRudf6DtFtAONp4LFrnZ3DYdXL+j8b65NRlxmJYVsEoePX9/8MSWymAeYct/Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5ZI4eXCPhPVCcBRzpL1SAjUcsl4JpOv4zINFPGaIP8k=;
	b=F3pVmmy9T4gl86CD4mKN65TvJVAx6NWkMhTnMS7SiiHa2rNuGFb5g3uf/zPAH+LH24Mx
	 pa/Zy4AwSaH2IZsJeFy4grnFy4EbqymNLEdjk+2p20IC6I4cP6X8gTYemURoo+k+8L01V
	 AMzityklDXtgJ1cFodRw7Iy06mi7uTklYsBlAYVQBacQOSDXTEGNfQAzz2hRDAWr1CpRX
	 LXZIRD2tosg2zBIECbF1cFedsvwTZs/yrVLb7mTyJn2AO/Vh1eLpl2p8h3tp1DBbF/oup
	 Db549d6/t2Pbq/3rGy0eMJdHrC1EvlvCEuGEzU+Zn55rjho/y2UsPjumGXCW1O0FrJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iH6BlsbM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93240606A31A;
	Mon, 21 Dec 2026 16:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iH6BlsbM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0039F1F000D9;
	Mon, 21 Dec 2026 16:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869630;
	bh=5ZI4eXCPhPVCcBRzpL1SAjUcsl4JpOv4zINFPGaIP8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iH6BlsbMD6B7Uo6StCJU7ylKxrHGRE50nzajBuk73abL/qpvQ0hFN0hirdZPgYW4T
	 awGXGYdm23XZDSm0P2qiHBHyvX6A3TzmPJ4dkbFTSvVp1yzlBzIdCELZmc1sbPPwul
	 tgpSq02JefyjcR94GEXVrq8Cd4VtTCuH7M8cxK3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	David Heidelberg <david@ixit.cz>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 112/336] Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
Date: Mon, 21 Dec 2026 16:50:53 +0100
Message-ID: <20261221155105.939371540@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit 82ebdcc2716d4d21acdc61fbe76bd3368f645148 ]

i2c_smbus_read_i2c_block_data() returns the positive byte count on
success or a negative error code on failure.  stmfts_sysfs_read_status()
checks if (err) and returns err directly, so a normal 4-byte read
returns 4 without formatting buf (exposing unpopulated sysfs buffer
bytes), while a 0-byte read formats uninitialised stack memory.

Return negative errors immediately and require sizeof(status) bytes to
be read, matching stmfts_read_system_info().

Fixes: 78bcac7b2ae1 ("Input: add support for the STMicroelectronics FingerTip touchscreen")
Closes: https://sashiko.dev/#/bug/linux-bd87edf0-6f79-4318-8780-d69205787e7d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Reviewed-by: David Heidelberg <david@ixit.cz>
Link: https://patch.msgid.link/20261127201050.3532488-6-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/stmfts.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/stmfts.c b/drivers/input/touchscreen/stmfts.c
index 6b8cd83e875f3..6157d213dd339 100644
--- a/drivers/input/touchscreen/stmfts.c
+++ b/drivers/input/touchscreen/stmfts.c
@@ -454,9 +454,12 @@ static ssize_t stmfts_sysfs_read_status(struct device *dev,
 
 	err = i2c_smbus_read_i2c_block_data(sdata->client, STMFTS_READ_STATUS,
 					    sizeof(status), status);
-	if (err)
+	if (err < 0)
 		return err;
 
+	if (err != sizeof(status))
+		return -EIO;
+
 	return sysfs_emit(buf, "%#02x\n", status[0]);
 }
 
-- 
2.53.0



