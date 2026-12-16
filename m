Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445380;
	b=SQqOCy6pVq/ktaoGpfj4CP0KJxK5/gaqlNz4m16h6zLihkWVxCd+2C4uX9EQH8K3sgff
	 IV7DhIHwzzd1DvRs+UCK2gdqCqNUYnocGA90Wgf4bHkjG0WKh7RWzn9KA5PTPo8Njc0r/
	 K009ah3+QTc0LtxDjacES933VquD/xnVDmvQT2oqLKnPbAACkwiH4O5MOBgnU0/7DxGnA
	 yXm8YvYTnl7P8QYTYVA7Y02YPbMp6mVO6kf59eUY76TJ9WGuN/TIxVwHBnhEySjTwiS9F
	 3RZlWdUokJxYi8n+fTf1+pdP83usArxTx94/V01lRpoAmg/kbx8H0D10uJauw/+D/eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gu0DrXUvXGzB2Cj8tJ7t/TpbBbSuMJcGGYtv6yBLfpE=;
	b=ksdWtY18otW6nwwtqhPHlqQwZ91OtaQpf2VaZOatElcJHAMTkjM97Im8h4YwFfdXn5al
	 RwHfnGsw4EtkEQW4SMJpPrwPBLrfNnLhXgSj+PludRweC5a3vkv+TP9SVfVWJl4ql1OQy
	 y9fK+dJB+DtQ46O/3xNY7DNocnqfsSAzPSoXeFBy/MG7FtXjDuhWsVxyvtLhUNyI3Ckhj
	 qCoHuQREcZj8IPUqPTvLPYaEEYSmDXT2vm2MTHYjJd/GNBCzjVcO4+w2QTt+DS/qvxkyc
	 8bl1OLKv08f9OToyQtBvmj4aMo5coyKMsNIMBw5rcP4qyUx31hy9zlfyRL2cZBHHU0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IgPCg3BO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D73606A321;
	Wed, 16 Dec 2026 18:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IgPCg3BO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149D01F00936;
	Wed, 16 Dec 2026 18:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445380;
	bh=Gu0DrXUvXGzB2Cj8tJ7t/TpbBbSuMJcGGYtv6yBLfpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IgPCg3BOi3YC/XfQKoarFf6x16AyQf94pQVQO/mVrm9r1eEC4WaZ2vShy3mdXXbH1
	 42F28Kxwt+5OVLIBdfH44CRtzKtMj84W2dK1iaMUfStkVhOZdIU8pnbzT15/3dDdpi
	 U5KYFQ2CVVDmjW4DEVUkOtqEvUd0+uxgALzHx5M8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Orgad Shaneh <orgads@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH 6.1 439/540] mtd: cfi_cmdset_0002: also clamp the write buffer of an x16 part strapped to x8
Date: Wed, 16 Dec 2026 15:51:36 +0100
Message-ID: <20261216145258.416982325@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Orgad Shaneh <orgads@gmail.com>

commit e21e7d66b4ef880df7919d19269057cab08efb9c upstream.

Commit cfc5ebc9540e ("mtd: cfi_cmdset_0002: cap the write-buffer chunk
at 256 bytes on an x8 device") limits a Write to Buffer to 256 bytes
when cfi->device_type is CFI_DEVICETYPE_X8, because do_write_buffer()
sends the word count as a single bus word and an 8-bit data lane
truncates it.

The M29EW that commit was written for is an x16 part strapped to x8.
The probe reports it as

  phys_mapped_flash: Found 1 x16 devices at 0x0 in 8-bit bank.
  Manufacturer ID 0x000089 Chip ID 0x00007e

so its device_type is CFI_DEVICETYPE_X16, the clamp does not apply, and
every full 512-byte chunk still times out:

  MTD do_write_buffer_wait(): software timeout, address:0x002203ff.

What limits the count is the width of each device's data lane, not the
part's type. Test that instead: map_bankwidth(map) / cfi_interleave(cfi)
is 1 for an x8 part, for x8 parts interleaved on a wider bus, and for an
x16 part in an 8-bit bank.

On the board (Octeon CN6335, the same M29EW) writes of 1, 2, 32, 64 and
256 bytes to an erased partition read back correctly and 512, 1024,
2048 and 4096 failed with the timeout above; with this patch every size
up to 64 KiB reads back correctly and the u-boot environment can be
saved from Linux again.

Fixes: cfc5ebc9540e ("mtd: cfi_cmdset_0002: cap the write-buffer chunk at 256 bytes on an x8 device")
Cc: stable@vger.kernel.org
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mtd/chips/cfi_cmdset_0002.c |   13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

--- a/drivers/mtd/chips/cfi_cmdset_0002.c
+++ b/drivers/mtd/chips/cfi_cmdset_0002.c
@@ -288,13 +288,14 @@ static void fixup_use_write_buffers(stru
 
 	/*
 	 * The word count of the Write to Buffer command is a single bus
-	 * word per device, so an x8 device can be told to program at most
-	 * 256 bytes however large a buffer it advertises - including when
-	 * several of them are interleaved on a wider bus, where CMD()
-	 * replicates the count into each device's lane and it is truncated
-	 * there.
+	 * word per device, so a device on an 8-bit data lane can be told
+	 * to program at most 256 bytes however large a buffer it
+	 * advertises: an x8 part, x8 parts interleaved on a wider bus
+	 * (CMD() replicates the count into each device's lane and it is
+	 * truncated there), and an x16 part strapped to x8, which the
+	 * probe reports as an x16 device in an 8-bit bank.
 	 */
-	if (cfi->device_type == CFI_DEVICETYPE_X8 &&
+	if (map_bankwidth(map) / cfi_interleave(cfi) == 1 &&
 	    cfi->cfiq->MaxBufWriteSize > 8) {
 		cfi->cfiq->MaxBufWriteSize = 8;
 		mtd->writebufsize = cfi_interleave(cfi) <<


