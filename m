Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439741;
	b=iZPe8GSPIi/wFsr6CatFMZQRKI3vM07wI6cUsQts11JBcN91L3WJ32M810vb8UQ6M480
	 hwv+uuMDAhh1KG5qvTKdRMwPttzOXQYia5riMR7gaO1kiEvPr6acx9ms/K0EqxWIR3Avr
	 skJblL2ryDv6OJAW4kQnZ4NFfVZhfQp4TfJC5puV25D7mHnNwQvQdCm8yGbJyzcPmKnKg
	 e87PlLjgkucMnK64jbGg7kjcs6eOXGYdggupKFvghGpNqRdmGZClSAyLQxzNASg7ofvYD
	 w3C5F9up83cCHsWqWSx7sMDX6Trf4zQLLSOl3IQzur4fqxPDrRrhflzwE1zkFb+/qYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+hWnNQ1G5c9PhfLvsHT2bIJ0NIKv3fYsovsGJa2NICU=;
	b=az05ewWUVa1USFkrkLBw/HZPhUMEaB7O7FucyfmbIUtfUS5fjF2c/dkKfhxxzCWAG3ux
	 fcRtFVcK8Zul1/CDHs3t01CD9sCwWLArIxWh5xOdr5iY3EkTFNKumwEVWoa6OB1NmSt8p
	 Rc57d5TEwrvFe5ZdGqoWfQ8G3ZEBjE7S6DKAGYZGiOuzhmaX6IiqLemdsFS14+FYeWibz
	 pue3P277v9RISRzut3S1XKPgDHqbM5DGODFu2k17SAUr/3MTMVkHRmDkRY3VB0hM8eIEK
	 ry7BbxqyipPGh58bZoylSxRM6QrbL+B68rUBxJo9u2ev/I5QJ/aM6tHRrJY0/3YLMeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zp1C2zPy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99B7606A31D;
	Wed, 16 Dec 2026 16:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zp1C2zPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230D31F01562;
	Wed, 16 Dec 2026 16:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439741;
	bh=+hWnNQ1G5c9PhfLvsHT2bIJ0NIKv3fYsovsGJa2NICU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zp1C2zPyD62S5hyNFP6/dukbq9K/CCf4ls3NBZmau7xkuiVFyBZovdHI9GQHPSDn9
	 uXEszmKWroYD07I3wKIVsUISS1SKUm2Dd1o7FH5Dy0iVDNwVgd/JkpJjfsXZPU6tfs
	 PKZkvv8t/5lD5lgzt/6EXAw7QrwVFAEpsq4NtpJY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.18 798/986] nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()
Date: Wed, 16 Dec 2026 15:50:57 +0100
Message-ID: <20261216145348.044214951@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Sanman Pradhan <psanman@juniper.net>

commit 7d30099b8b784aa9c4b6505317ebd0c45c0bf57a upstream.

sprd_efuse_read() reads a single four-byte block into the stack variable
"data" and then copies the caller's full "bytes" length from it. The
provider advertises word_size and stride of 1, so a whole-device sysfs
read reaches the callback as a single 96-byte request, and
__nvmem_cell_read() likewise submits cell->raw_len in one call.

Reading the whole device (96 bytes for ums312_data) therefore copies 92
bytes past the end of the four-byte stack variable into the caller's
buffer. The read is reachable from the nvmem sysfs file when
CONFIG_NVMEM_SYSFS is enabled, and from any DT cell wider than four
bytes. Only the first block is read, so the returned data is also
incorrect: later blocks are never fetched.

Read and copy one block at a time, capping each copy to the bytes left
in the block so it cannot exceed sizeof(data), and account for an
unaligned starting offset.

Fixes: 096030e7f449 ("nvmem: sprd: Add Spreadtrum SoCs eFuse support")
Cc: stable@vger.kernel.org
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-11-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvmem/sprd-efuse.c |   17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

--- a/drivers/nvmem/sprd-efuse.c
+++ b/drivers/nvmem/sprd-efuse.c
@@ -5,6 +5,7 @@
 #include <linux/delay.h>
 #include <linux/hwspinlock.h>
 #include <linux/io.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/nvmem-provider.h>
 #include <linux/of.h>
@@ -297,6 +298,7 @@ static int sprd_efuse_read(void *context
 	bool blk_double = efuse->data->blk_double;
 	u32 index = offset / SPRD_EFUSE_BLOCK_WIDTH + efuse->data->blk_offset;
 	u32 blk_offset = (offset % SPRD_EFUSE_BLOCK_WIDTH) * BITS_PER_BYTE;
+	u8 *buf = val;
 	u32 data;
 	int ret;
 
@@ -308,10 +310,19 @@ static int sprd_efuse_read(void *context
 	if (ret)
 		goto unlock;
 
-	ret = sprd_efuse_raw_read(efuse, index, &data, blk_double);
-	if (!ret) {
+	while (bytes) {
+		size_t avail = SPRD_EFUSE_BLOCK_WIDTH - blk_offset / BITS_PER_BYTE;
+		size_t count = min(bytes, avail);
+
+		ret = sprd_efuse_raw_read(efuse, index++, &data, blk_double);
+		if (ret)
+			break;
+
 		data >>= blk_offset;
-		memcpy(val, &data, bytes);
+		memcpy(buf, &data, count);
+		buf += count;
+		bytes -= count;
+		blk_offset = 0;
 	}
 
 	clk_disable_unprepare(efuse->clk);


