Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436950;
	b=A5mxL38kWry3mS3zwXEaMkqVn8TkaVlouj/ELwQEbkgUFfWngfX1UmCTxEWz2bVfZiOc
	 gUpR7DM4hxemozyd/t+VHZUTNtSGPSn+M5Xq5xh/JIGz8/hNSMTD+yNzl8TvQy8Abx4t6
	 PAavcgf4PpMnYdGMzyxziVzkgZLBwmrUtw8BLHkBmR6QpvNYKgXWjbsr77BiWO6Ax6PYb
	 CqLSXXznewMC81yXSTsN1yvwhQkN/c45awG2yGTxfaeEllZYHonhCBSiE+6oELXPs3oMt
	 //Powotm9EbOORw019ls8R3ED6tnL3h28BUrweZnErmwh/bern6G2uwlZ4eyad79cNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B80pwNZx2j2Ak93/6ZXgJDNMRyfmE4iz3IFzXetcdf8=;
	b=llbV9gfiYeH4C1XQH7szCmMe1Y3hqeuCQcizmwoqsPFiTr0w51B8kAax9ottI0XZ7Gcw
	 x7L3tKeXP3ZYLwaBHYl+dRBOqLkf+93N86+rP7RAIOa+aMe3qUNDKejgKBHG7BMrye368
	 Aj3On8XVRaFImc2Jt9n5gSjXn1DWmmL90zSckjWbkE08/SoI6qF8XnC+8110wDvhYeYit
	 baZavoccnexqm6Q6TMQ4klnl1dK52fvXJWLwT9cDYTpkXn7YihVTFuxCIWdNwfl8/OWfe
	 Xay94TYPKcmxO1YG8hjCd1DE+ZT280rac7bSZ0s4blEfcx27I+uDcGGJuyNZaoLFJ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ryGYGTk3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7F1606A320;
	Wed, 16 Dec 2026 16:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ryGYGTk3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CB941F00936;
	Wed, 16 Dec 2026 16:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436950;
	bh=B80pwNZx2j2Ak93/6ZXgJDNMRyfmE4iz3IFzXetcdf8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ryGYGTk3FgDIHJs3OYKUbxsXbqWY45rah+RReY3T8ykQl5eZwc4aTudCfly8a2lDY
	 z2aU5Q6WtiXcU/PQbXl62zZ7OHShIMq+ndmGJ1LSb6bz6GoIADPmZ/+Ng0qpUcny7Y
	 VSeG1U4a3iGDlR/b7Vs4Jvwx6GGJt67h30hE9cuM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 117/986] s390/sclp_tty: Bail out on invalid GDS entry
Date: Wed, 16 Dec 2026 15:39:36 +0100
Message-ID: <20261216145332.414523245@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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



