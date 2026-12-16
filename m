Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442174;
	b=2O9zd73RkzZp71BSvcxCM+xIHzn9c46Xl3r1YxSlceqvBpfmJnhUgfCuGGQxGOI0Gdyg
	 CKIs0WlDy65UQpeJcpHYY9ikPBR/WDQatZYUuuxHGqq3nX9f2qcpVH/tCHLhBSsQkHjRC
	 amB98lzRT3bmHxWpjs4fbSJ0lbNNHDtGQapKzOI6jzOkXLl5uvA7vmsPU0nzeXcEN8Miq
	 W2RDad4iqAeAHuZc/wEPW/dThTr229J3bnXTw/dLy4kigVf2BW88nN5e+m7t+k7501vyE
	 U7RoFBro+22/J7nXJ5owhoTPUm2RyBYQxogPFpz+Rl7UmY2cqablBnkErl32sccZI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cT5UGIi+9vb1f6VHbc38gel/KqvtbFmZPxZHhaAmpk0=;
	b=GOVsJJO0zNtYsgHEqx4a2eAzKS02qrmoe/S+CGanFbTc8m+WwRomtyrdBnOdVS/gVUKG
	 fUtoVP73df+onEB9uwJDBgUdrUjbQd/18EyLRfCSoiZ4TqF/2jhAKyZaZVSUpRMrdMPk5
	 pCX2HVHHK4sIRvr2jYZoKbjBtBrODi1jrfxNBg6tmn9zqAnZ7K2jgAhaXWIs03OVFVBkf
	 63LsT1SiDHDY033/GVLy1Kb+ED9as1QwsQyzTRaSAqAkz9zQ3N/YbTQ0n2bQVournSFP5
	 t5CBemI8SKQJvcG4Z25FEwLReFwjZwg+ef7RE7MZKc5JQaUipyA1P/mjT/CHkTUUmbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RzK3Le8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09D8606A32D;
	Wed, 16 Dec 2026 17:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RzK3Le8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1CE1F01569;
	Wed, 16 Dec 2026 17:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442174;
	bh=cT5UGIi+9vb1f6VHbc38gel/KqvtbFmZPxZHhaAmpk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RzK3Le8XbSTvyunQhDMT/T1ql7rOUKNpsrU9g8DQ/N8QPc9M2vmijyqe0EiaioTmB
	 92TqdO2St8QJe3i9lJkltNpi0CxsFhweJTEMyuLccb9mpE1wN8ehIjK3FDUpNQAZAV
	 P8wccsa+P4fCC1lZIWSQs1J5Q9THw1gqcyYwzStM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.12 688/747] nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()
Date: Wed, 16 Dec 2026 15:52:38 +0100
Message-ID: <20261216145323.867998455@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


