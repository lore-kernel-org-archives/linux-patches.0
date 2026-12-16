Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443989;
	b=BiapuhxrXPQq0CewJ0Bc8QikiM5mTcephcdZ+r78WVlv76FDGYicI5Hkro87x2HFvmi8
	 HPhsPfT2kBOBdVQPUoGafd/wAPSezljDk1m4/Ob7pzRLQr+Di0GEwr67T3C76Or2NBv7/
	 Oais+radsJSMszB+cygsQSpZy3vkZXxPMLV7msf7wOQA+ALLY3D5d7iJmO8n6olAt+wr2
	 fyp0UCYfQt5jAq1MXRmTGDJvc5LkSqB5vQeuLoocmIN6UHrhBqnkmwuNwf1MZvVYlQLzG
	 RzEiWgEZOlbEyDk+MxqB9o8oem6ooYErVilLEI9q5X3srRfl++kzjC/qFt3Z9zrzRXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pUm3oZg59mi7kexIGw14t+MGeFCdL65XZQmYtIYseI0=;
	b=Ce/ubFzzXI4L4ZYkD/kzPunsKLccuXE0SaqBAzJdhtcSK5Q0L1Jg/5BFGqqZKNiYvn6S
	 on1t9NKBD+mlifsK1VFFvjnWUP7ZhxSN5GyBF2d+706NCnDKH/XOcj4NTEJTTlSVoXo7D
	 iOrgoqmD2ozgvCeByGTEw9ys4UxCulHUiju8eWPA70pMedzSoZmNNri0lkZxS3GWsTElJ
	 wTvfONO7cjWXRF7YF2S4JS2F40/lEanXnIHZoPV6XvHSZrT4Ckne2zMhhvmyxr9Sfn7hU
	 KWVezkzIdPMJQByJM0F1PW9sO3b1uSngZqXaHUwZWP0s0WKgtpjbS0AyHhWgw0pkLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D14RpC4J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B9D606A33A;
	Wed, 16 Dec 2026 17:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D14RpC4J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ABBB1F00936;
	Wed, 16 Dec 2026 17:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443988;
	bh=pUm3oZg59mi7kexIGw14t+MGeFCdL65XZQmYtIYseI0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D14RpC4J4Zi7cJ6Q0hXo29cqYE/rsAsImkqhXwQG/iKz9bXAbHZr4yIu7xmGNluyl
	 H2IgzUZxbwLPPkBfSwcuivYnKRKh+T5f263h0PO1sezfuQqDRIRSSFrcNXS4hgyTSV
	 hpIDSrL1yHioewlmYhwIw7Yg5+MhI30Wu4CFMMys=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.6 583/631] nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()
Date: Wed, 16 Dec 2026 15:52:39 +0100
Message-ID: <20261216145309.716190975@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


