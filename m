Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387581;
	b=rQ5beyHMp3QnxyR5Kd8RRjHZQPKtcuXmABlSMj6slJj9ax/H9kNQ2RuFjzUO2VV7IHFQ
	 TGRAPYqSVsMLIzyEYWBu5P1Vfg4APGqYHj4KJWILnt2ElHzWgfQEIiKS0Mumd44MKHJgs
	 0ez0o1xHMm+/IUvT42yO34jMmhW9Sp3yFW3nAimsbPhRLI1PdtqAh2LnjDs9RuWizCjsH
	 e0IffyzPPHlrTuu+3PYYLeqEhe7Vlt75gWj08+JRz2zpocuplYWfkBwVq18CDh0fEf9T7
	 G3umo2ZsJdj02MtO9cZZTfAeHJndPDeaItSy5e4cHjaipRors2ZPI1ig+SoCDlxNqhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p9czwNlsF4oORt5kXcYZ1ssarYOXHO1e7WTBL1p7EgU=;
	b=NLFuaj2ifzN3aCrsMtF+np2FpH96FZqVaigLW3UBH5wg1bIn34/H5gawRmsMi3Rd4P/O
	 8F3MQxohBjmM0vStzVwJToRqAANJJX+2fCDr90Qcq+L1Wd6yQrzLy+7lmPmDy412bTHgZ
	 dcY0UFfcK3Bc9UVRInhGp/zg9AhJRLiHxl6VEQ3gH6VkzH9UdbW5+FkwSBdjIrK82FRKh
	 yI+Y4zpd1kAiBVpajC2KHqCRhve4vsos4Fhb1fPknrw7oHmBEPwkWwJu/wOHczRTa3ZLx
	 zq0G9/gehqZnqwvXTKgdBN/D+niHUv+2hbxzPZ85ykt6SUbYKyahYbl8jxRWzki8Ppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wnajzoq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B57F606A322;
	Fri,  4 Dec 2026 12:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wnajzoq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01B831F00897;
	Fri,  4 Dec 2026 12:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387581;
	bh=p9czwNlsF4oORt5kXcYZ1ssarYOXHO1e7WTBL1p7EgU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wnajzoq4zONVVk4dpZjkYzHcDZ5XL9metKMJzJcIMUAN5e/xZjkbJrMOlINThiElw
	 qfuXMT0RfDp0yeD8b6RVXUonCE5hJgGLRa7pTl1pXHzbmhlARVNLdoM1k4assIVzXD
	 cJ1I2iZh6DKJj5p1b/VPmaVyJAvCcAWCDBk61vXw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Michael Walle <mwalle@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0277/1059] mtd: spi-nor: spansion: Remove s25fs256s0
Date: Fri,  4 Dec 2026 18:56:48 +0900
Message-ID: <20261204100651.449613215@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Takahiro Kuwano <takahiro.kuwano@infineon.com>

[ Upstream commit f917d9edf54c3dd578efc231b8fbcd35744f99cd ]

The Spansion ID table lists s25fs256s0 and s25fs256s1 as variants
distinguished by id[4] (0x00 for 256 KB sectors and 0x01 for 64 KB
sectors), following an incorrect statement in the datasheet.

The sector size of s25fs256s is configurable between 256 KB and 64 KB.
The factory default is 64 KB, and id[4] is always 0x01 regardless of the
configured sector size. Remove the invalid s25fs256s0 entry from the ID
table.

Fixes: 075fd6dff24a ("mtd: spi-nor: spansion: Differentiate between s25fl256s and s25fs256s")
Signed-off-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>
Signed-off-by: Michael Walle <mwalle@kernel.org>
[ sashal: Removed the s25fs256s0 entry using the older INFO6 macro form in place of the upstream SNOR_ID struct block, since the hunk context didn't match. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mtd/spi-nor/spansion.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/mtd/spi-nor/spansion.c b/drivers/mtd/spi-nor/spansion.c
index cd2d6a95d66e1..ffee510d4b2e4 100644
--- a/drivers/mtd/spi-nor/spansion.c
+++ b/drivers/mtd/spi-nor/spansion.c
@@ -452,10 +452,6 @@ static const struct flash_info spansion_nor_parts[] = {
 		NO_SFDP_FLAGS(SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ)
 		MFR_FLAGS(USE_CLSR)
 		.fixups = &s25fs_s_nor_fixups, },
-	{ "s25fs256s0", INFO6(0x010219, 0x4d0081, 256 * 1024, 128)
-		NO_SFDP_FLAGS(SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ)
-		MFR_FLAGS(USE_CLSR)
-	},
 	{ "s25fs256s1", INFO6(0x010219, 0x4d0181, 64 * 1024, 512)
 		NO_SFDP_FLAGS(SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ)
 		MFR_FLAGS(USE_CLSR)
-- 
2.53.0



