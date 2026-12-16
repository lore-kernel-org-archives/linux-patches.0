Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433161;
	b=0akaQMKo5y6iBV4iNLnKwjI3IQsODONkDRpYQs+xNJ3VGwMx40iCZ9G+knleUt2N18JR
	 mtUlMKjOovfTbaClK3WQYYh3tKCliNeVMQJMIZAcb0s/kLkvf8FWp/8GL563yctr7cMZk
	 eUOpX3o5Zh9kU91dVV2xb5mKSejMcuND1WkQJmPnQKLuhIEhbqY0NXgBaRNZuu2QrmDXG
	 bB+SembpV4RH2Eo6Bj57+FEdOdnShBWQ8eMSqcd7uWn9kn2LsxnikT/P15j6uRcEvonSi
	 bYWczm6Rkv7qPKZxiMuJEIUKPf0C+MT36Yh+Aok5+dbbddpG2i870U3OaboIYKe0xRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zdjAW5B74+g0RWdG3YoHr2hZpvZ/Khs3Q/m5B+ZroGo=;
	b=40u5Q4T+nMiSsJOD9D4ArG5l5ybalX1pTVv5zPL6ZnoY60dG5/HmtWBLuFxdN0EMeX1o
	 CM+055tR3+BrhYO1vrzK/M9/CRDJUUmTWQzwKG3WPAERBrh8K8bMbq0BX+jID/FYtBMpO
	 F2BUJiYTvfwMNc+PWtwBOXAt53Jkdx4iKoaY91L4Tlpaa5vzn5t7anCh7Oe936sCrpFTO
	 8jK/dw2jZzccABGovKt3uB8R/Ssbo2AAeyKEHDSIeTx87nl8q12+Nsj/0PCi5QMk9GFjg
	 t6r/kJ8GI5EHiU3zypkAA7mODZa1PYlzJ25eH+W0DP9DKRQJT8DfsBEwtASUIPqcisg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eqXUmAVk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F40606A32E;
	Wed, 16 Dec 2026 14:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eqXUmAVk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00781F01566;
	Wed, 16 Dec 2026 14:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433161;
	bh=zdjAW5B74+g0RWdG3YoHr2hZpvZ/Khs3Q/m5B+ZroGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eqXUmAVk1h1A7VamLL6fVjl6Gl6EQCpdNWSgBgB5zfiBe4+DcbI1BCrsyG1u86LTk
	 BayAVxGamkPoRd3bzmXaHz2m2/a5ERcclytZw+mMdFlxVi4EiTL5rEyrkWKSvZ+EZE
	 Kk8czHetXpKOWaq7A1iMn1gYhdGVct8/nZQk3wmE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0105/1124] s390/sclp_tty: Bail out on invalid GDS entry
Date: Wed, 16 Dec 2026 15:37:26 +0100
Message-ID: <20261216145345.253427025@linuxfoundation.org>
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
index 0a92d08830e7c..2c9a227e5258e 100644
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



