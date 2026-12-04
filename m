Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379615;
	b=zUaHV0ahmn9s2pOfKor7TbhXqyOZzqEaCee263wNJvDl0nYsPfpjjjkcKo9lZWB2//FL
	 XeBi8F93eN5ESZmzVXP7/GLx8bKcQXcLomc8mHr4ceIIiep+TliJwil+fMeNTN9s4ikAx
	 Mo/+ujt5zLbtNM1bZV0CYNM2Mvs11ffHEmmPwXdJvRP36wXwBlcnlqdbrJLTl828g2Rxw
	 LSryrGDQ8bSOfGD6z03z/4nc96oQpDv97OHbExcGMhae7p+j91vVWcZmjP2xdQHTb23bT
	 wVK0uYw9QBV+Crfa882QREa4aGr7vISG4qVLVfYaCuyK3sKfOIYyzWf5RtHyBb3RHiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6uYnDjAc9RnC2qrG8r3uO6Tpbs6vTN+XXq+Sr41uAPU=;
	b=UJjdtQ7lokual2i4brP2PZT8cd8EPhE4hUCdVnUw806Sbn8ZNxMw649n/TjCR5pCyK8c
	 a+zOY7jtgE7XfNMpDUKAACXaPi2cES11jERSqiYV8XGR6xuH16rQq1s6wZqfX7/aK1d2Q
	 1wfhIIFvDBkcSSDlRajduD+qj+cOo5xnt/LicLnk2NbZOD1JqZXHNjeTmuC9swoqC3ZxI
	 Vg2hPcIxIraf2EvfERh2OlPQzdRJHVTQy4IGDroKSjonXwYxTs/4bKamOJlBxWOxVv5Om
	 +Ct53Hx4GzkXlMa0TTJhwMggcANkxwYMSl3GkuGFSKt2lgbHsoan8MgeNtR6XEr87iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2q3LIjNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B571D606A322;
	Fri,  4 Dec 2026 10:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2q3LIjNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E691F00897;
	Fri,  4 Dec 2026 10:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379615;
	bh=6uYnDjAc9RnC2qrG8r3uO6Tpbs6vTN+XXq+Sr41uAPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2q3LIjNIrM8/JzndOMNZuJmLVJxT68h5jek3tp2DwGrLdJKk8VDhjug8IG2T0fX9X
	 yCb4iIwQgn3zmVo+4623loOClbE241ao6/BIc0DDmLZp4TznQWFspyxwNqBzoNy8RW
	 A2GoOGb+GHlAtYQXAhkBZ0dxN9AHgAaGPpY39AUo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Imre Kaloz <kaloz@kernel.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0030/1059] scsi: aic7xxx: Fix REQUEST SENSE allocation length on big-endian hosts
Date: Fri,  4 Dec 2026 18:52:41 +0900
Message-ID: <20261204100644.819210556@linuxfoundation.org>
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

From: Imre Kaloz <kaloz@kernel.org>

[ Upstream commit 9a2690eb4bbea8d7fbc3dfe478fca75fe956abb4 ]

The REQUEST SENSE length was taken from sg->len after the AHC_DMA_LAST_SEG
flag was or-ed in and the value converted to little-endian, so the 8-bit
field is 0x80 on big-endian hosts and the target is asked for 128 bytes
into a 32-byte buffer. Use the buffer size, as aic79xx does. On an SGI O2
with a Fujitsu MAX3147NC, the sense data of its CHECK CONDITIONs during
probe was lost.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
Link: https://patch.msgid.link/20261013094253.2956-1-kaloz@kernel.org
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/aic7xxx/aic7xxx_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/aic7xxx/aic7xxx_core.c b/drivers/scsi/aic7xxx/aic7xxx_core.c
index d747d0b72a13a..989e8c9bda4ac 100644
--- a/drivers/scsi/aic7xxx/aic7xxx_core.c
+++ b/drivers/scsi/aic7xxx/aic7xxx_core.c
@@ -1097,7 +1097,7 @@ ahc_handle_seqint(struct ahc_softc *ahc, u_int intstat)
 				sc->byte2 = SCB_GET_LUN(scb) << 5;
 			sc->unused[0] = 0;
 			sc->unused[1] = 0;
-			sc->length = sg->len;
+			sc->length = ahc_get_sense_bufsize(ahc, scb);
 			sc->control = 0;
 
 			/*
-- 
2.53.0



