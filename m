Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444439;
	b=1RJ1+1JfxcIvn4i8u2cE2AB+Snyd4uKvT1BH5T/Vv10jsh6x1vlVRN7mrn/z5SyiPDzL
	 5qOOyg6hdKY7QgYKKXbJTcWkCFJfu6fbJ4YQmOYVvmnAIityslbg/HwXL9g0v+8p91Bko
	 A4He5mZF255tvTT8x6zD99Wl78GeYdTxCzHBNZtNV5DeM6GzCGaGWncd/zjWEbqZmVRRN
	 vYp7j5l5d6J8ejJN4SzWJYYS7a1dItyF9x/tJ36CnjVvMNT+KvzjklqxG7YZZvasbsCXb
	 uBOSdOOR1CmxjYAAQIHUUMZ6KxJ9KGmWA0fXx/nkFgvZHBK/2i9X4TtCK/thUY2KLbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VcBeY6gmIgWnZPX6goRsIYETx+HgKlsUP+wWQKoTzvk=;
	b=WH7xaaZ4jA3sPSRNk+n3WYKIFDlmSCbBD3YRiMnUMmLcNVy/c8mxQp0Z83yVqffyiDcx
	 Q5lbFfnen4AtRoXrwNr//R6JOrlaDuL2bL4Xz3djh9PT4Rv5mmnqIK/rkP1vdaqEyyMvz
	 wJoYiWihiPRLrdYGtLu3Vyxn5cCEH91UVJ+VGQvAGogG/l6WC36o976Txt5DqACb/gWPY
	 asYYdxSJAnS8rY4HDdIoL7cyHzK030JDoJ81CSHFfDKPBYrUwR+SIk0N9nNY8aYH2A/9c
	 YJ9jwOS3NgtsIXZbfVLtfc8lC34EwS2Gdn6bx6mz2u+FchRT95gD+QG7OfEyKSKLQMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tA7bF2uK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593DC606A698;
	Wed, 16 Dec 2026 18:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tA7bF2uK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 743AD1F00936;
	Wed, 16 Dec 2026 18:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444439;
	bh=VcBeY6gmIgWnZPX6goRsIYETx+HgKlsUP+wWQKoTzvk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tA7bF2uK6Nk4PKYaP2ScdY0ON7pKgvN+u4IRK/F0HzSLvDdicO/xNtNT60Q8gLWAy
	 eS0Dc6UVN/Xg7O/GjWrflALhVG2txQU3kz98Q/x0JolPGHTxLOAH7VnhUM6yY72wMQ
	 NMlvUGFmXb+ACGKLgLuuAFnA8Ml9LjS51mxPwwY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 108/540] s390/sclp_tty: Bail out on invalid GDS entry
Date: Wed, 16 Dec 2026 15:46:05 +0100
Message-ID: <20261216145249.033240366@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Alexander Egorenkov <egorenar@linux.ibm.com>

[ Upstream commit a121ef2df95e0bfaa36d95dacdb994fc07af216c ]

Replace manual and error-prone iteration over entries of a GDS
{sub}vector with sclp_gds_for_each() which deals with erroneous
entries in GDS {sub}vectors more safely.

Signed-off-by: Alexander Egorenkov <egorenar@linux.ibm.com>
Suggested-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Fixes: 30c2df51173e ("[S390] sclp: event buffer dissection")
Reviewed-by: Peter Oberparleiter <oberpar@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/s390/char/sclp_tty.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/s390/char/sclp_tty.c b/drivers/s390/char/sclp_tty.c
index af4e2402ee782..2d2367648476f 100644
--- a/drivers/s390/char/sclp_tty.c
+++ b/drivers/s390/char/sclp_tty.c
@@ -418,38 +418,35 @@ static void sclp_get_input(struct gds_subvector *sv)
 
 static inline void sclp_eval_selfdeftextmsg(struct gds_subvector *sv)
 {
-	void *end;
+	int n;
 
-	end = (void *) sv + sv->length;
-	for (sv = sv + 1; (void *) sv < end; sv = (void *) sv + sv->length)
+	sclp_gds_for_each(sv, n, sv + 1, (void *)sv + sv->length) {
 		if (sv->key == 0x30)
 			sclp_get_input(sv);
+	}
 }
 
 static inline void sclp_eval_textcmd(struct gds_vector *v)
 {
 	struct gds_subvector *sv;
-	void *end;
+	int n;
 
-	end = (void *) v + v->length;
-	for (sv = (struct gds_subvector *) (v + 1);
-	     (void *) sv < end; sv = (void *) sv + sv->length)
+	sclp_gds_for_each(sv, n, v + 1, (void *)v + v->length) {
 		if (sv->key == GDS_KEY_SELFDEFTEXTMSG)
 			sclp_eval_selfdeftextmsg(sv);
-
+	}
 }
 
 static inline void sclp_eval_cpmsu(struct gds_vector *v)
 {
-	void *end;
+	int n;
 
-	end = (void *) v + v->length;
-	for (v = v + 1; (void *) v < end; v = (void *) v + v->length)
+	sclp_gds_for_each(v, n, v + 1, (void *)v + v->length) {
 		if (v->gds_id == GDS_ID_TEXTCMD)
 			sclp_eval_textcmd(v);
+	}
 }
 
-
 static inline void sclp_eval_mdsmu(struct gds_vector *v)
 {
 	v = sclp_find_gds_vector(v + 1, (void *) v + v->length, GDS_ID_CPMSU);
-- 
2.53.0



