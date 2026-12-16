Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443949;
	b=Zjdye8MGvFJuO/T+vYZmG0sHyTcQDVvMUOZKnqB+jgMkI6Ap4GfYLY1eFE6wJRAqpfat
	 T58agcOJC8w59moA0qPTaDmC9z/0jPhFAUOMpZuLcmiMfV3Mdvu8axGDe/JBrnNt4aCa5
	 6UqbO02QKhCCucYgcodIZrufscRS/RXNundgwcIzoBzaX3MU/6iIzjFAFlkovNfa1T7eY
	 uY+nc6qDcYPfQIaukBo6HK74aPbxNwzgFQilEDJJKvQ/VCs2Xyd283MJ2kPGNhPlPml6s
	 SsO3cWASurw1j6yZVY8wh0pTahuqtVCAOcXWFE+x3aDJbM/0B1nZNgNllbkKuFwtUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2ZJF8k6r2FkFHeehSmYrDhCrLASemE5ASzCS1BZf/M=;
	b=aIwSGKOMeDpUuKYC4QEmT0NaFLRz4gNqeSS4HXjPmgUOYSK7cdxiMPabPuWfwyfn6MMe
	 /0RDgioCuu7yUhINuT+XI3JKifDjR5wfPYIF6byvP3/m1J5wSTIS0FSrEs93ahfMr/U1R
	 XZ3OvqerMtf0etkevGvgYI3DXGIx2ZI+s+9lMZrJ6wgIqmMBQOi91gn7Mv9ft7ZEuTgqV
	 q2XgDHS5y3OIedBezrT8qZoDkPly0GkOeEI1Mabe3mwBm4dEyK5RRS9eDdMEFXzRsuSaC
	 o6QV/S4yJ45Vfv0D/A6Uj3vOAjFWLA+hxthrHw+QWatt/GyEkH4KXeX67EYc1WDPcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EQwosTbF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61957606A32D;
	Wed, 16 Dec 2026 17:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EQwosTbF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B430A1F00936;
	Wed, 16 Dec 2026 17:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443949;
	bh=L2ZJF8k6r2FkFHeehSmYrDhCrLASemE5ASzCS1BZf/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EQwosTbFM2fAnvmpldP7kKlogj29JgDkIoxRtppT8d6qdUVCSXJ/oR1eyV1Y1WGZh
	 WEVdp33f+7mE9FVZKu9hdMJrQPMsNUsU9iAHzXpaUCR2WZkj4eLsrHegzvd8CKRzAu
	 QdMD1c+aGIu4idSO7GIUtWLANyg+nBG3a+gthMxM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Haener <michael.haener@siemens.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 566/631] mmc: add ISSI IS22TF128G to fixed secure erase time quirk
Date: Wed, 16 Dec 2026 15:52:22 +0100
Message-ID: <20261216145309.258339220@linuxfoundation.org>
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
@@ -89,6 +89,7 @@ struct mmc_fixup {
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
 


