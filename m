Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442121;
	b=gxOG3b8UknnU/akjGcSWHdroLm3QxA1DRtcVBB1gDDhCeVw17poO6xmci/U/Tzucf7/P
	 lqy9gbNzJ61vMstDkLCznLX/fMBtHCxoF0pxMA/lU0kjssaA4byxqp1o/B9SJ3+tXKXfj
	 ryeow61UnYMqVLYTFRkRskYgzRwRun4nq/BcUowDk1hw56FTg3xn2HC09BGKLMcLLu+08
	 7ueMgbJ5vW/gU3clM+a/t55Q9sugQZxh+PgISimEzfQ+ZXo+9t8FS8IRLTsE8nC9LUREz
	 TDq1W6X+PnlRIuiqWvxfKxMJLH0ZAPDTMrG0FNWrI/kONyFg8hl/K4ZOT7Yhwd/nwjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SGK+1zrI9xCdDbUvGIeCeh80T74UBqYm7gJxgoNbj5M=;
	b=JMGG63SINC0ReMeAC9NuuQQHxzE/C9urUx71bsebiljJ6Gpqp3qJyiWlQgDQzWElmHRW
	 4Q/7p8aq/+sC437aYReAZQ/vMi8KacHREiZYFBBRXYRt/CtlWVu48NN7nQ0DWDHq9RHe+
	 NHzjSvl+dneCldymp/hftT9iOSGlbvzXB39Yt8wbWuumwZlny3wA81C9gNc9Ikv3FRgB3
	 dBC/KYCIw1ys1I8bugUbAfGI7XJsAaB3dVrcWfrATUx0ObqBxnF6GQKvJqiwEwpSAoBQl
	 1DCKmna1dIFS7bDSssAiPoFFDY8HHYpCEWtMY97JjT1He3S81cokCHULoeSs8ynNwow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rAWuAFqc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4238606A31D;
	Wed, 16 Dec 2026 17:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rAWuAFqc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05C391F00936;
	Wed, 16 Dec 2026 17:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442121;
	bh=SGK+1zrI9xCdDbUvGIeCeh80T74UBqYm7gJxgoNbj5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rAWuAFqcZLXc3IZjOwU5bIRsANupFFUX2aUiV9Ov8F7NKdKTuElls8uMriZpBlDda
	 jp0xl3VpE01IE+K/X2YX2vO5JgfSb0xDV9m9OrWwDtZrAQDrIIk82zZiSskr3dR7Oo
	 8qi4B0MG6Lcmxu+XtrqaEdcH0jtffmPHYYXbQM0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Haener <michael.haener@siemens.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 667/747] mmc: add ISSI IS22TF128G to fixed secure erase time quirk
Date: Wed, 16 Dec 2026 15:52:17 +0100
Message-ID: <20261216145323.384151035@linuxfoundation.org>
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

From: Michael Haener <michael.haener@siemens.com>

commit ae0bb9b29ecb51f1524f2ad64a596b97362a610a upstream.

The ISSI IS22TF128G eMMC (CID manfid 0x9d, oemid 0x0101, name "IS128G")
reports SECURE_REMOVAL_TYPE 0x01 (overwrite, then erase) and has a large
per-command overhead for secure erase. Secure erasing a 33.5GiB
partition with blkdiscard -s on an NXP i.MX8 (sdhci-esdhc-imx, HS400ES)
is split into max_discard sized requests of about 3.5MiB, i.e. roughly
10000 secure erase commands, which takes 5-7 hours once ~27GiB of the
partition have been written.

Since the per-command overhead dominates, apply
MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME so secure erase requests are no
longer limited by max_discard. With the quirk, secure erasing the same
partition with ~27GiB written takes about 6 minutes.

Card parameters: ERASE_GROUP_DEF 0x01, HC_ERASE_GRP_SIZE 0x01 (512KiB),
ERASE_TIMEOUT_MULT 0x12, SEC_ERASE_MULT 0x64, SEC_TRIM_MULT 0x64.

Cc: stable@vger.kernel.org
Signed-off-by: Michael Haener <michael.haener@siemens.com>
Reviewed-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/card.h   |    1 +
 drivers/mmc/core/quirks.h |    9 +++++++++
 2 files changed, 10 insertions(+)

--- a/drivers/mmc/core/card.h
+++ b/drivers/mmc/core/card.h
@@ -92,6 +92,7 @@ struct mmc_fixup {
 #define CID_MANFID_SWISSBIT     0x5D
 #define CID_MANFID_KINGSTON     0x70
 #define CID_MANFID_HYNIX	0x90
+#define CID_MANFID_ISSI		0x9D
 #define CID_MANFID_KINGSTON_SD	0x9F
 #define CID_MANFID_NUMONYX	0xFE
 
--- a/drivers/mmc/core/quirks.h
+++ b/drivers/mmc/core/quirks.h
@@ -162,6 +162,15 @@ static const struct mmc_fixup __maybe_un
 	MMC_FIXUP("IB2932", CID_MANFID_KINGSTON, 0x0100, add_quirk_mmc,
 		  MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
 
+	/*
+	 * ISSI IS22TF128G has a large per-command overhead for secure erase
+	 * once data has been written: splitting a 33GB secure erase into
+	 * max_discard sized chunks takes hours, while a single command over
+	 * the same range finishes in about 10 seconds.
+	 */
+	MMC_FIXUP("IS128G", CID_MANFID_ISSI, CID_OEMID_ANY, add_quirk_mmc,
+		  MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
+
 	END_FIXUP
 };
 


