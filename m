Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869380;
	b=KtX4KisEptZhZ741L/0s5raCiOsmO2r5m6d8Y56oiIaRsa+E7TbOaFkqJTQsucI/DrEM
	 eYjpqnvkrEUdRH1SN1BR8p5car/VN4m+tvbDG1weN3NAOMHZhxlPki7ftDEQjaBx+NdOu
	 XkzFl/BtPToNkAChQJM+SmLf771MsSDuH/TqhMhKxrzzxw6yxB843YWRYzqlIk2zHl+fI
	 7R3+YPS7IaZzNkaZ+MDuqPq9Im6Ij+ae+1Xqev3aclMYNtRI2AyuwmzLeYCjEFOmXekoZ
	 fJJ3dBHXWtauUd3O5MzLXNistJI834hBMkkSNuKVZ5AjYEBzeCbsL5LIYetovHZPc6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vbaePgPg8+F+abAtHKlYSNgokug5JhM0Zr/e+Itps0g=;
	b=R8rddFzFZBLtiSzqbNuKb3WiFScliLdWhi1731bdVkaOY6T+05uUT/ONF52Opga1a1P6
	 HU33mhnTzQ+0xtCW+BF9Xm8j0y7d+LDWvARA3kROnQyJMD5M18IJR/7MYvb7g/nk7HYv5
	 U2dCwW63cqhhc6uVmAoRRNrkU4T8YTHZ69rC2gEDCLLl0FneP8AJIPmd3SawgONa1jHcA
	 dk7QdGqljdGTMg631A66+BjrCyYK3ML3OzIEI2MWIrqaEQPmGSTI8oO7HKWGasaseatQA
	 C5jVXp0mZ0nfR1m8swRDQM6U1XxajEJDGuMrCRC6pf7Y0pWrayUJPSR+yDw3SFIzRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=my3KUuLt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37879606A31A;
	Mon, 21 Dec 2026 16:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=my3KUuLt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97EA11F000D9;
	Mon, 21 Dec 2026 16:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869380;
	bh=vbaePgPg8+F+abAtHKlYSNgokug5JhM0Zr/e+Itps0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=my3KUuLtTrt3xp05CWz5xUGfgRHkqHA853a9Ph7NGqYSPCuouAUzZ75uL/Agji9jT
	 mQQSI5yxEB2Ctqn3sS0V95l6CsSXW5kGUYf0XueQ3JI5k/kvQfxAJ4LZRCLz5MhCsp
	 eriXqqvxky9/eQsg937z/xVMG3UPV2dp3hnAmqdw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fei Yu <fei.yu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: [PATCH 6.18 014/336] crypto: iaa - Only set cache control when the device supports it
Date: Mon, 21 Dec 2026 16:49:15 +0100
Message-ID: <20261221155103.651152755@linuxfoundation.org>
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

From: Fei Yu <fei.yu@intel.com>

commit ac88f4eb828a3fc03b52105f07618f674b2f9770 upstream.

iaa_crypto sets IDXD_OP_FLAG_CC in every compress, decompress and
verify descriptor. Cache control is optional: GENCAP bit 2 (Cache
Control Support (Memory), cache_control_mem) tells whether the device
accepts CC=1. The IAA on Nova Lake does not advertise it (GENCAP
0x671f00801f1411), and fails each descriptor with status 0x11 (invalid
flags) and invalid_flags 0x100, so no request is ever offloaded:

  total_comp_calls: 654612
  total_completion_einval_errors: 654612

zswap then stores every page uncompressed, which hides the failure
apart from the error counter and a "cmp-rec" dump per request.

Set IDXD_OP_FLAG_CC only when the device advertises Cache Control
Support (Memory). The capability is read once when the IAA device is
added, and stored in struct iaa_device. Devices that support it, such
as the Sapphire Rapids IAA (GENCAP 0x71f10901f0105), keep the current
behavior.

Fixes: 2ec6761df889 ("crypto: iaa - Add support for deflate-iaa compression algorithm")
Cc: stable@vger.kernel.org
Signed-off-by: Fei Yu <fei.yu@intel.com>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/crypto/intel/iaa/iaa_crypto.h      |    3 +++
 drivers/crypto/intel/iaa/iaa_crypto_main.c |   16 +++++++++++++---
 2 files changed, 16 insertions(+), 3 deletions(-)

--- a/drivers/crypto/intel/iaa/iaa_crypto.h
+++ b/drivers/crypto/intel/iaa/iaa_crypto.h
@@ -68,6 +68,9 @@ struct iaa_device {
 	struct list_head		list;
 	struct idxd_device		*idxd;
 
+	/* IDXD_OP_FLAG_CC if the device supports cache control, else 0 */
+	u32				cache_control;
+
 	struct iaa_device_compression_mode	*compression_modes[IAA_COMP_MODES_MAX];
 
 	int				n_wq;
--- a/drivers/crypto/intel/iaa/iaa_crypto_main.c
+++ b/drivers/crypto/intel/iaa/iaa_crypto_main.c
@@ -533,6 +533,14 @@ static struct iaa_device *add_iaa_device
 		return NULL;
 
 	iaa_device->idxd = idxd;
+	/*
+	 * Cache control (CC=1) hints the device to allocate its writes in the
+	 * cache. It is optional: a device that does not advertise Cache Control
+	 * Support (Memory) in GENCAP fails each descriptor with CC=1 with an
+	 * invalid flags error.
+	 */
+	if (idxd->hw.gen_cap.cache_control_mem)
+		iaa_device->cache_control = IDXD_OP_FLAG_CC;
 
 	list_add_tail(&iaa_device->list, &iaa_devices);
 
@@ -1165,7 +1173,7 @@ static int iaa_compress(struct crypto_tf
 	desc = idxd_desc->iax_hw;
 
 	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
-		IDXD_OP_FLAG_RD_SRC2_AECS | IDXD_OP_FLAG_CC;
+		IDXD_OP_FLAG_RD_SRC2_AECS | iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_COMPRESS;
 	desc->compr_flags = IAA_COMP_FLAGS;
 	desc->priv = 0;
@@ -1318,7 +1326,8 @@ static int iaa_compress_verify(struct cr
 
 	/* Verify (optional) - decompress and check crc, suppress dest write */
 
-	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR | IDXD_OP_FLAG_CC;
+	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
+		      iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_DECOMPRESS;
 	desc->decompr_flags = IAA_DECOMP_FLAGS | IAA_DECOMP_SUPPRESS_OUTPUT;
 	desc->priv = 0;
@@ -1402,7 +1411,8 @@ static int iaa_decompress(struct crypto_
 	}
 	desc = idxd_desc->iax_hw;
 
-	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR | IDXD_OP_FLAG_CC;
+	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
+		      iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_DECOMPRESS;
 	desc->max_dst_size = PAGE_SIZE;
 	desc->decompr_flags = IAA_DECOMP_FLAGS;


