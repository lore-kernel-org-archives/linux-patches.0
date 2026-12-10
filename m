Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917478;
	b=LW5KtG/WzgidF1sFVXStnd8QTagMzt84dWMZUPmk0c7drgtec7ZY+p+a+TPpLh40jamS
	 8dWfsxgL0JFVyrPzdd+hM6Xt9i0yAlvjV/Y6G9lpWJmk0QiosaKp13MwrLOAehSb+MpT4
	 xHretYENV0z7x4QDeh84I40thFOuInYJSvPsMmNthZ9KYhcTxJfdhs5phBGFHswZZh6Qc
	 8Jsh88B8RPlImrPDwTd3oG9zhxbmMAfXJ2UXo93f6RyxV+cq4TtEWwILssDAkN4oK7ZMr
	 VhgpZBJfuJSoeVIy8uV1gZmqkxHBAmLyRij82S7lxUM/Px+5zoBAI7Cx5Km1kIFloyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0P1xh2qRo7LH4IEdNnc5Jx1aQW0PtWq8yUVUV3Si3YE=;
	b=fQ3CJCu810y0oefh3xnR7WKT+N3pqf+7PLHKO0c9kQGAKvXZb5lKu6lCYsFtEjmWJpWM
	 Njwv1W7qnOR+rfz/gMaTqyHhTH5wFZDwMvtaIRZZ+7SryzuOa4YY7ucYFcXc1h5VIGiwe
	 DxvOkVnL2VndJ8+33MjpRvHddVZ3N77JM0ye9/6HS1Ez+ooH1TFOXbzggOgPq4ybnAkpU
	 uXb4ULPE7ZVdzo9I0KvvnVrLEI2SPvQJDEslh04fJ3T5jplreQY3+a8Q40W+ydraKCuwH
	 sSv/ZOG79sHA/mtN2Y115h+GkslcMVKHUvZpZeik+lV3S0BblAMvwXIwqBote0BA32w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QD8owCYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382F0606A31A;
	Thu, 10 Dec 2026 15:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QD8owCYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A6691F00936;
	Thu, 10 Dec 2026 15:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917478;
	bh=0P1xh2qRo7LH4IEdNnc5Jx1aQW0PtWq8yUVUV3Si3YE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QD8owCYeoUSe8j/JAYrSfoeNJHz3p0fGyG0I7+G4POtlUq5fZ82VYgGr0PVdZ4tg5
	 +DwmlXOjF+IYEraULLBiPA1CS+2/WPTxfAJPr+a8GsZbab7FYbceJC0BUAQvHUdjXZ
	 DvOzJeuxgOgDeRBgGin4Q1sIeT8R/wIsIif9XDwA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 245/443] ata: libata-scsi: do not accept subpage code FFh in MODE SELECT
Date: Thu, 10 Dec 2026 14:37:28 +0100
Message-ID: <20261210134026.641010341@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Dropped the ALL_SUB_MPAGES exemption from the subpage check (no subpage switch exists in this tree) and changed the comment to "No mode subpages are supported. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-scsi.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
index 8e8a3e8b92641..f94dbc60210dc 100644
--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -3944,10 +3944,9 @@ static unsigned int ata_scsi_mode_select_xlat(struct ata_queued_cmd *qc)
 	}
 
 	/*
-	 * No mode subpages supported (yet) but asking for _all_
-	 * subpages may be valid
+	 * No mode subpages are supported.
 	 */
-	if (spg && (spg != ALL_SUB_MPAGES)) {
+	if (spg) {
 		fp = (p[0] & 0x40) ? 1 : 0;
 		fp += hdr_len + bd_len;
 		goto invalid_param;
-- 
2.53.0



