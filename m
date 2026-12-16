Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436198;
	b=d46+qBAK41rRx601LhfNdKzmyrLAmL3SyUqLJlnWhpnjXJAuXzt/3ZjwoCtY5FnzV9sX
	 KgyogRWvbDUB3GP9pMdPh3sLvhAeJGjBG8NfFcQT9I1vJk2G17BbBAcklVn96SywVfOWR
	 S2Y1BWp/weiEb3o5Ta/lUBFFjiQnFFLZTvceT3SbK5BfqsEaC9BQcSmDj+pu4TKzChZxk
	 P1SA/OsD03f0+acwtHZMLDrpmqkpH0VKbrcj3D6IoX5CXDEDz6HMI2X47RS5scRwgxszJ
	 hP7jkDz2umwhBzhcev+2PxO0kkNk7cj9lfWb5+pSUGGD+CSL/9jR9AHLNO2uCm/ehqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AV+RwtCeZINVJ41sdrRaaivuVJeoLGAjxqc4jMEzy9U=;
	b=ycfqsUetEbGRVFqmohTY+DvCXu05J9kQ/PlDod/jAyebkqvFQqUeqgUAuGFfNKegvqTU
	 c10qlIUnVLmTSXRxMw6gWE6AHFbZPoZr1Y8H2A444r9KbI48fk8vG/Y7BMv1je+j9ruMu
	 1yW2WjAp/MORjH2vHzhZBGZdzMFyqnO3hoAjugfGtYqymHsGmUACR9xHCWtAl/JHwO380
	 5TALxUsODYfR81Pgkk8tjmIf2ErjEi5wFr01p1vSWhRpXN0t9e7qawC56SHY4Gn79Meoi
	 lOI42D1BThElZbIdnsBzD/nT0QmlcoQpRFl9i5d3Y+D/n3vKd1uFtHl8MIiDDfrMEig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WEKgFrC9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5E8606A331;
	Wed, 16 Dec 2026 15:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WEKgFrC9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20E3F1F00936;
	Wed, 16 Dec 2026 15:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436198;
	bh=AV+RwtCeZINVJ41sdrRaaivuVJeoLGAjxqc4jMEzy9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WEKgFrC9s3n13SmnDYzTExsZGM3VlnjwaO5mBQVmKwq1AhRGd8OiAk7VMZmYN/7dE
	 T4b1s/IpxXwBge5qe8xo3096lU9aC/o2Y+rgNQrkeX2fTXanpfCLNvPbsrFN7nzFrt
	 OFivFwD4RAgXt/a33QXmak9WTmh3rZub91nJICfs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sanman Pradhan <psanman@juniper.net>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 7.3 0943/1124] nvmem: sprd: fix out-of-bounds read in sprd_efuse_read()
Date: Wed, 16 Dec 2026 15:51:24 +0100
Message-ID: <20261216145406.431820330@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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


