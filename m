Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384571;
	b=VWpUUa0W31jIP1f8+uDN1Tzs66L/Zy0w81zuXt39XSWJE275YtEd8c6iickOIHzyh6wK
	 Z2+vruBurfqBHEzMYMnWvZ1mfbo4o5BX00e9YeS4S1sewmzaHmfBO3Di6NXS228/QSRU4
	 A5JGcKntU5g5m1Q9/lPPdF97lkvOSuqTli1kdd7s4o//+BBQtmNf2ho/KDeN95qvIKF9A
	 3QIIn+ruHLAVKTcTrmXxbiZ7zac7TeTZA3mRJUF4yUMRBxMPKCUl8yms6cuoRVQaKOO3A
	 W82VuxABg3lEEtN1oEtqjsYVEr6EJxY04ohw+ljqL26bmRThVp9iiTXAWE8931FT+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SRewxsBXC+if1igQXKxL1P2odIX5q0x7+83oxLEsiMk=;
	b=HlK3R/6tIosclp/1H6/mVUKpOY/O2NblKe3a9YnhnIttHVU6tJIZgPST0iyWc6iZhFP/
	 Fkn0FU4rTmYTMbSeZOqnuDzegUHh1BDez6xR6EdWf9yHkENzYPaw0Z7RP32QavoY2NZkO
	 W+ZMkUvNn8aCFELZGhHl7K+4g624ZAs0kB7uhQgNi9setf2T2KvNl8AZsTSWMJi9+6uoi
	 phfTy6spSPC6JNCdtsGaZl0a85UGNr0lf0ptFOcEpS3CFdaPbkjgFWKLsZ789ygGAdMm5
	 sdw1YvkXGunKnTgPD0X3Lf1s3CDxH0g3HzY8alamO/NTymykJjUy7WnM7EXZhy2BgUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jLX2CDZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB82606A322;
	Fri,  4 Dec 2026 11:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jLX2CDZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6091F000CE;
	Fri,  4 Dec 2026 11:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384571;
	bh=SRewxsBXC+if1igQXKxL1P2odIX5q0x7+83oxLEsiMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jLX2CDZ7xRPLpEaeleIWL27STRVzdbixHvmpBYylMkdvQ5vKvpXP6XSjWocm52JI9
	 pY6PMeLWdMtpWObWuv0HZswpVFomNJ/mkd4vchwLjF7rZtGDHdpgSFLOfihJlLEVEl
	 Uh4v9SM2tBedW2dEOjnx1niufgocMNgm7h2FbBCw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0207/1167] ata: libata-scsi: do not accept subpage code FFh in MODE SELECT
Date: Fri,  4 Dec 2026 18:53:54 +0900
Message-ID: <20261204100707.458608015@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit b29c40dc150b0b4218c4d6844770892eb6b2f6b5 ]

When the SUBPAGE CODE of the mode page in a MODE SELECT parameter list
is FFh, ata_scsi_mode_select_xlat() rejects it for the control mode
page, but accepts it for all other mode pages, i.e. for the caching
mode page, the only other mode page that it supports.

However, FFh is not the subpage code of an actual mode page: SPC-7
(7.5.2) only defines it as the MODE SENSE request code for all
subpages. SUBPAGE CODE FFh only means "all subpages" in requests, i.e.
in the MODE SENSE CDB for mode pages and in the LOG SELECT CDB for log
pages (see SPC-5, 6.8), while the SUBPAGE CODE of a mode page in a MODE
SELECT parameter list identifies a specific mode page. Also, SAT-2 and
later versions of SAT define the Caching mode page with the SPF bit set
to zero (see SAT-6, 10.4.9), i.e. without a SUBPAGE CODE field.

Remove the ALL_SUB_MPAGES case, so that SUBPAGE CODE FFh is rejected
like any other unsupported subpage.

Fixes: 1b26d29ccd59 ("[libata] scsi: implement MODE SELECT command")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://lore.kernel.org/r/20261103205448.931471-12-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-scsi.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
index 189c9c1d77208..4840907441330 100644
--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -4009,19 +4009,11 @@ static unsigned int ata_scsi_mode_select_xlat(struct ata_queued_cmd *qc)
 	}
 
 	/*
-	 * Supported subpages: all subpages and ATA feature sub-page f2h of
-	 * the control page.
+	 * The only supported subpage is the ATA feature sub-page f2h of the
+	 * control page.
 	 */
 	if (spg) {
 		switch (spg) {
-		case ALL_SUB_MPAGES:
-			/* All subpages is not supported for the control page */
-			if (pg == CONTROL_MPAGE) {
-				fp = (p[0] & 0x40) ? 1 : 0;
-				fp += hdr_len + bd_len;
-				goto invalid_param;
-			}
-			break;
 		case ATA_FEATURE_SUB_MPAGE:
 			if (qc->dev->flags & ATA_DFLAG_CDL &&
 			    pg == CONTROL_MPAGE)
-- 
2.53.0



