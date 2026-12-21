Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868478;
	b=Nc8mVo3JW5AHUN+GDozg9vVBghlhG7u5TupX0P2rqdJp/QRxOus+gx+BK5NDwvGxXm/L
	 7D9rUmMZgUT3u5FyDKQx1Eq7HQRd/yXMMP2XWI6FedvJK5/AhJLViGtDppBY2MBUFWIIj
	 2tt76Fvslhgm4EGWX3gQCqp9aP7aHWJL/P5Xd7tu/vtajXE2Xk4YGNb8mdAFOyn3TtAyz
	 ZPRUN9fhdLBmrXewhG/PCUvadkc915Z8vVeX7cZQkanlLttwjMwQjTZNN2m/cbESUdt5r
	 z2RMGDHdBOoYKXzNFFbQ/CS7UWwT593P0cVtJKlBR3d5y5p0dZbo5qYPV1uCtcZ3vqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gz/62eA32cTtw87+xGshm10ehvJQUn6y8P4OhuLqZnA=;
	b=AsUezwkrZFsy5qCGZphh6Y/nz5fZg9SCaHf/aJeGzEwOVCoVdE/3H6aI/FSuBBx1zmfE
	 qaIpN2G5eEgjVP2EuPqPfapkq0n3ZupV2r6UXLZVodAEUsLoSdNrdRYICTP5iATTNPgr1
	 B6ltU6eMLSwvAKc+gNBX0yvEs3570aQqSgIeSVBiCyijtK2XZ/nAkdjqzUlg2D+2VoTHD
	 aQwRZy8cm17i9rVTG0tqvonf53oc09t7dSzX4GO/Lgl0+IarXNOqaP1jHYNYBUtmnfEkt
	 Yu/EXg3QgD47k/w42CCjzPvMjuog2CtlzTEzu0HHjwgSHE6T3q8XvLqTmBnPgcSAMwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LHhSTWxp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E560606A33B;
	Mon, 21 Dec 2026 15:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LHhSTWxp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21901F008B3;
	Mon, 21 Dec 2026 15:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868478;
	bh=gz/62eA32cTtw87+xGshm10ehvJQUn6y8P4OhuLqZnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LHhSTWxpaaoKWtxzS7G4DhL9/PBjl6ouMANlk5EjZZN7s4E3kTXKAMKxYiiDnrrLT
	 NET036NH8UdnLDQP2DLtQIT8V3k119R4K2p52hIDC/tRFlklgJOiCBLTLjOkRVoUCf
	 FTYtwfWVSXqBAeofsNPatEIf7AkRN+2CmveEraOk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fei Yu <fei.yu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: [PATCH 7.3 014/359] crypto: iaa - Only set cache control when the device supports it
Date: Mon, 21 Dec 2026 16:48:34 +0100
Message-ID: <20261221155106.338403856@linuxfoundation.org>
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
@@ -545,6 +545,14 @@ static struct iaa_device *add_iaa_device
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
 
@@ -1194,7 +1202,7 @@ static int iaa_compress(struct crypto_tf
 	desc = idxd_desc->iax_hw;
 
 	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
-		IDXD_OP_FLAG_RD_SRC2_AECS | IDXD_OP_FLAG_CC;
+		IDXD_OP_FLAG_RD_SRC2_AECS | iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_COMPRESS;
 	desc->compr_flags = IAA_COMP_FLAGS;
 	desc->priv = 0;
@@ -1347,7 +1355,8 @@ static int iaa_compress_verify(struct cr
 
 	/* Verify (optional) - decompress and check crc, suppress dest write */
 
-	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR | IDXD_OP_FLAG_CC;
+	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
+		      iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_DECOMPRESS;
 	desc->decompr_flags = IAA_DECOMP_FLAGS | IAA_DECOMP_SUPPRESS_OUTPUT;
 	desc->priv = 0;
@@ -1431,7 +1440,8 @@ static int iaa_decompress(struct crypto_
 	}
 	desc = idxd_desc->iax_hw;
 
-	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR | IDXD_OP_FLAG_CC;
+	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
+		      iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_DECOMPRESS;
 	desc->max_dst_size = PAGE_SIZE;
 	desc->decompr_flags = IAA_DECOMP_FLAGS;


