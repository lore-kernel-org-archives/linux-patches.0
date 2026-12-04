Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387232;
	b=DAyYKui/gGWjZQznPE7amXrUN/tAVZjL7PJEGE505NV76AnclX6lmOkX3gupxKr3Nker
	 WXxpst6mMn/713kt3yb/dJB+zjw9pJzmYcrRcFh27rHpeO/LKQTRBVvD7UETJKRHbbFKR
	 vjPEG4al7Bo1lbjlQCWioVUISV4CIPvQ/5MP49A1+sa+nPINLJ+ZZ2Pk5hAY4AwEro2G+
	 r5Gr1QBxcUHNLRyqTIgsT7AuGQvaDtqX/BFfE0FZl1F9w2aFOtpkR7bhDelBBxZ1GRdSV
	 S+G1D4niL02ChuMNb5xdGUbCugZhA3CGh6184OuHVZTVF7B/aUTKzHarSJ9uUa0ddaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WzQi+lm13VJZwPgF0fhKWSI6wRDzgBFzfc4EE5fGZZY=;
	b=kpS6E23fGzKpjm5FbKh1spBxYzSA58M7YGQ5vi5MOcjoqIUZp8QNVHQQkNTenDfDmeuk
	 SxaxNFr1XrUSZPEM+IctBABGLiqGxX/aWrlBsRimIDVt/ABbbd04Ji7ob/lhWmm2Frw7P
	 dyIumNaN5OOIzfegHHzAIkLJvSogpzxdI+wyUiZREB0ybGoFZuiAUPOU+4xKe5t5/q+ke
	 zD3lCjmU4cb7GuYAXKo80dFr/wubnwVp0s+NR2DRLaf92Ju4H91NREdHlKqIIexzg9Pw4
	 IPjkh2OikXxirQDX4v3Tg5Eaxl7ZubX05gXILd29S2J1VvTO1BgV5jDNsVMMy/XukSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IS2XMhih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E894D606A32C;
	Fri,  4 Dec 2026 12:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IS2XMhih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 245851F000C2;
	Fri,  4 Dec 2026 12:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387231;
	bh=WzQi+lm13VJZwPgF0fhKWSI6wRDzgBFzfc4EE5fGZZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IS2XMhihUOuNzdOBm8D1fHufZDMfaQgpwAOc4Z6jpKcN4hIDlYjuDo6j6z2hizpot
	 h79EMq+x5rVGQcYXN58u+2mX2WejL0uPYc01+Lj2TG3TZ3OOuK34Rd4JaNWU3vVBTr
	 qijcByNMDskBmwkU0mkBoP4fha/l/0yODQYbEa8M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0159/1059] ata: libata-scsi: reject MODE SELECT mode pages with a wrong SPF bit
Date: Fri,  4 Dec 2026 18:54:50 +0900
Message-ID: <20261204100648.336907682@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit a1eb72c477ec1320c540f27ce1e2f717d4518e62 ]

ata_scsi_mode_select_xlat() accepts the caching and control mode pages
both in page_0 format and in sub_page format with SUBPAGE CODE 00h.

However, SAT-2 and later versions of SAT define the SPF bit of the
Caching mode page and of the Control mode page as not changeable and
set to zero (see SAT-6, 10.4.9 and 10.4.6), and SPC-7 (6.12, MODE
SELECT(10) command) requires the device server to terminate a MODE
SELECT command with INVALID FIELD IN PARAMETER LIST if the application
client sets any field that is reported as not changeable to a value
other than its current value.

Reject a mode page with the SPF bit set to one and SUBPAGE CODE 00h,
with the FIELD POINTER set to the byte containing the SPF bit. The only
mode page with the SPF bit set to one that remains accepted is the ATA
Feature Control mode page (control mode page, sub-page f2h), for which
SAT-6 (12.3.4) requires the SPF bit to be set to one. The opposite case
does not need a check: a mode page in page_0 format always has subpage
code 00h, so it can never be the ATA Feature Control mode page.

This also allows the mode page handlers to rely on the format of their
mode page, which a later patch will make use of.

Fixes: 1b26d29ccd59 ("[libata] scsi: implement MODE SELECT command")
Link: https://lore.kernel.org/r/20261103205448.931471-13-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-scsi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
index abefbcae4e069..167bc569859ca 100644
--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -3920,7 +3920,17 @@ static unsigned int ata_scsi_mode_select_xlat(struct ata_queued_cmd *qc)
 		if (len < 4)
 			goto invalid_param_len;
 
+		/*
+		 * Mode pages with subpage code 00h use the page_0 format: SAT
+		 * defines the SPF bit of the Caching and Control mode pages,
+		 * for subpage code 00h, as not changeable and set to zero.
+		 */
 		spg = p[1];
+		if (!spg) {
+			fp = hdr_len + bd_len;
+			goto invalid_param;
+		}
+
 		pg_len = get_unaligned_be16(&p[2]);
 		p += 4;
 		len -= 4;
-- 
2.53.0



