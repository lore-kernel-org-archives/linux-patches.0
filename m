Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442652;
	b=YineeHEpM6+twnkciJhgkXI8pv0QCsJXq4gWUW3oDb/ZAeQL8m0SP8O3OfoakGXum4Rg
	 YS7DQbIHulBqTd0V8NbryMQF6NrMpmzuAI7PQMFLPGQOEWu2zb3N1O2S3uYGMVHxPbObz
	 YD09NiEJ1CmfMW8WEmv60lnbX2WRA7OtVdv0c02WqC0hMWUj/9qk47MvioZVgHkEcCwSG
	 dJfHNHNhLDjajyj+jRMdBIG4s1V2VCYtVBpt4hKxixJllIJjZSLqlYC+9IkHNPqvweRBA
	 vJngk1CslrNmk3ngpFqTdReZ2LUe3f32H0+konl81hoUvd6kHgKJcb3drLBAIPCQ9xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Zskm4ialFraa/BGPeoP515rIHZj0CUeBZepQhKGXG4=;
	b=dS8C9ilsIAl0LQaSsRh/Objwsxpk8ovAHPlJoS4i98EczRa2MLvGQgV83lY/vJuVvCIv
	 hiXuuwQTCwY1YMOrrrKjNYjcQNAhtiU6JDUldrS2g2LaFsDYBgjVBQkDwypmBED73iEd5
	 MZLLv5ibZ7yo5yG9g6+cJUCxgiuOplvYoO9qN+kH0o0YVyuk6o6LHAfQNFPr7cxKuMXZg
	 Pd7f+E6tki3NK85t7t31/1nFMwXWSouhd6wmvgPF5b6HA6P8uzoQO3zdz3YDwbIss7PdE
	 TWHaSRfhHz3eGIZZBGiEt5us33jm3rjLyQ8mTQENMu/fiNwihBIB4sNCp3s9v8NP3tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JfjroJeY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D576606A337;
	Wed, 16 Dec 2026 17:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JfjroJeY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17EC61F0156D;
	Wed, 16 Dec 2026 17:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442651;
	bh=5Zskm4ialFraa/BGPeoP515rIHZj0CUeBZepQhKGXG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JfjroJeYA5G3h+4FC36eW3swPtdsHHvsjs47FLcMn8dsyeUwyGSq8aJw4IAPQxDu+
	 oMwZhCRtcmzC7cYbCylWcSRULAyrVuyx9Rya8GEB5iP5/OkR6Z0BQE+49rXglKngu+
	 gDFE9JqqprSNaPOuU1PDYNOFh9V9+ggnoeqx/rIY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 111/631] s390/sclp: Bail out on invalid GDS entry
Date: Wed, 16 Dec 2026 15:44:47 +0100
Message-ID: <20261216145257.025904693@linuxfoundation.org>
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

[ Upstream commit a5ca5e4ba952ffc73da6901399609074465b5cb1 ]

sclp_find_gds_{sub}vector() does not deal well with malformed event
buffers consisting of GDS {sub}vectors. This can result in an infinite
loop or an out-of-bounds memory read. Therefore, abort with NULL if
* the next GDS header would exceed the given end boundary
* the length in a GDS header contains an invalid value.
  A valid length value in a GDS header should be at least as large
  as the size of the corresponding GDS header (2 or 4 bytes)
  but also not lead to exceeding the given end boundary.

Use the new macro in sclp_find_gds_{sub}vector() to iterate over
entries of a GDS {sub}vector in a safe manner bailing out on the
first invalid entry.

Signed-off-by: Alexander Egorenkov <egorenar@linux.ibm.com>
Suggested-by: Peter Oberparleiter <oberpar@linux.ibm.com>
Fixes: 30c2df51173e ("[S390] sclp: event buffer dissection")
Reviewed-by: Peter Oberparleiter <oberpar@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/s390/char/sclp.h | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/s390/char/sclp.h b/drivers/s390/char/sclp.h
index 6a23ec286c702..bf48665b2dfc9 100644
--- a/drivers/s390/char/sclp.h
+++ b/drivers/s390/char/sclp.h
@@ -367,25 +367,35 @@ sclp_ascebc_str(char *str, int nr)
 	(MACHINE_IS_VM) ? ASCEBC(str, nr) : ASCEBC_500(str, nr);
 }
 
-static inline struct gds_vector *
-sclp_find_gds_vector(void *start, void *end, u16 id)
+/* Loop over all GDS {sub}vectors in a safe manner. */
+#define sclp_gds_for_each(v, n, start, end)						\
+	for ((n) = (void *)(end) - (void *)(start), (v) = (typeof(v))(start);		\
+	     (n) >= sizeof(*(v)) && (v)->length >= sizeof(*(v)) && (v)->length <= (n);	\
+	     (n) -= (v)->length, (v) = (void *)(v) + (v)->length)
+
+static inline struct gds_vector *sclp_find_gds_vector(void *start,
+						      void *end, u16 id)
 {
 	struct gds_vector *v;
+	int n;
 
-	for (v = start; (void *) v < end; v = (void *) v + v->length)
+	sclp_gds_for_each(v, n, start, end) {
 		if (v->gds_id == id)
 			return v;
+	}
 	return NULL;
 }
 
-static inline struct gds_subvector *
-sclp_find_gds_subvector(void *start, void *end, u8 key)
+static inline struct gds_subvector *sclp_find_gds_subvector(void *start,
+							    void *end, u8 key)
 {
 	struct gds_subvector *sv;
+	int n;
 
-	for (sv = start; (void *) sv < end; sv = (void *) sv + sv->length)
+	sclp_gds_for_each(sv, n, start, end) {
 		if (sv->key == key)
 			return sv;
+	}
 	return NULL;
 }
 
-- 
2.53.0



