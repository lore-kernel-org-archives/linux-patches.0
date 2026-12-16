Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442655;
	b=OJxGj5Y9o24XKFdbHF+0/aFLkyFHt5ezvuTe37pM8HNNuZu7t/L/j9aWV4h5EUOugdkf
	 zqMqoW0gDbzNPV3XMBpq/KB8vNoRRcWWiSzV/Lty+odJPj8k2BZEg9usKKWzfzyqDhnbV
	 X55QTyJp548qc3dSlO3dlVKcuw32y5zBOXZF/w/985sNhWXpshKQE3vzRRvQcJ5BXH5r0
	 vAAUSPaL/TaykBCcxQ8bKIAJiCHSSFN3vgoUPVQhgjsRZyMbobjlxdxozjWpn2nAgkIRo
	 WCgkczxKIg0xRvpHNxCEtwmFpdwRrHPa3T3quAl5g/F+bnEuF/wkqhhsb55+HYLMRHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dQHDTtHLS7or7XT1QwsPSiQk/9xznSOGnRpcsuSMH2U=;
	b=04z91a27FZN5wsflXBbcnsyy/Y/8sjRMojPs2Hl1zI6SkQyjvPgLfK913a3/6G8F0PHL
	 MNGLHllmJ91ewSEptFwpFpPtDEaAS9FZhNakQV3Dc+8qSdsTkvjxFv07QtGxGBWh91pSz
	 0A7bQfeF/dF8i579BORjFPM6SYABtkNS3xZmL4+PEmQm8vbZYsVuNOwcy6J5F1sjp1I4x
	 j3W8yoSBZSni2SbM33z8pX063oq7+ziH+oOc/J+SDVxiw11wgQSqGf6FhQJ6UdeO+HEPV
	 mftYtnvkqOmex9Fhi/C+tokvIai/ZMZJ8f4mhzvEiDhMa28dp85Wi12JTO7Zab3elWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p5AhlxfL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D40C606A327;
	Wed, 16 Dec 2026 17:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p5AhlxfL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D082D1F01567;
	Wed, 16 Dec 2026 17:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442654;
	bh=dQHDTtHLS7or7XT1QwsPSiQk/9xznSOGnRpcsuSMH2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p5AhlxfL5WjQMVQhLTnUf4yxGL/wQgzn/2pr10tSOD7oJhoxPupbc12dIVS7HWdSv
	 g36+8B3TgaZ1TAQ5YHvqkNbzSu2ZPkbcV4VM8FH4EEyFiV3f3sTK6agGtjlnPBKU6m
	 OqPNZqOfCAIlb9yBHiW2vap0RU3O8SnuINp6hzbA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 112/631] s390/sclp_tty: Bail out on invalid GDS entry
Date: Wed, 16 Dec 2026 15:44:48 +0100
Message-ID: <20261216145257.052143142@linuxfoundation.org>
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
index d3edacb6ee148..437308e35a209 100644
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



