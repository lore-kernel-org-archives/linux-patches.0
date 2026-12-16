Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433158;
	b=BxgmdQ2uoB7+YErkS6nPL0cC2iNRUCErqZ11i0bzg3ivc0mzVPs0JkKejlt7H2I5Wi5f
	 A+SiEHW9Q8L7q4ESMmFO8vfyHHzvng7hP30fU7djQvGgsdaOgn83VVIjRW//bFajqOPqj
	 /DsLRtrwIJSfZVC3nhjlH/Vt6SotKq6AE5g0GpekUXf7lyTvvod0LYP/+wmfVZ0KZyU//
	 g0GDTUUNkG5OjGXA6yl9YYbOwZn+H8rFwe4cyLWX3RwQaDsT9XfXqU9SZLuL5y3rhIqrE
	 EDjek0JXXcFe9PXn4vDTemry2doeBR4DuleJRhVQa5bjM1CmYnGtPsOMjvX/Bt8xLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EZ/5AkxBV0xVL1usIQE0vjysTcIxb2Q349xoM+9rbUQ=;
	b=Slqsf1YEsR1JeyI+UNdJcUdHZJkesDwBpDoRGqodcAQXkt4+k8K4J+i9ZubVgiuMQa23
	 YsGYzhC1T4tT28BA8LeS2+Xun7ryLpGuFDFKEMPT7cRH4hbFuVYPMtugQYlSrPpwerC/R
	 L2v9qLChoHbt0peCBCnltZYzuiZ9XwhBen9PawxC4Gm2ELNPnhIiSiyqaciFHXIeuxI7B
	 SyGFTqfHZ3CUm77QPqMg7UGxeyxleOwTvqjnDrfuaG+T5tocDbNKTh6BHUxEjwBEDmuVI
	 fiEpLMthyHI9qYa485JMqjBPXwvjXqGQpFGajIUn8Pg82G4Tex7X4v2VMLEd/BkmSsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="c4spX/og";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86341606A326;
	Wed, 16 Dec 2026 14:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c4spX/og
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D908B1F01562;
	Wed, 16 Dec 2026 14:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433158;
	bh=EZ/5AkxBV0xVL1usIQE0vjysTcIxb2Q349xoM+9rbUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c4spX/ogfHJNA6y4LrOIQ9G7PbTKhZlQSzY27oocL0l4eHHCEMVsVgFl3F9azz5OO
	 X8+DVKOiQ2w0PMTuniVDEIq+33TYeBuSJNf8bv2HPdI58UyGKU6qhrHmGRm7uUEMiw
	 CmHUJq/xBAvwdIuP4HU5AwJm38E2CyTQe9WrJjrE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0104/1124] s390/sclp: Bail out on invalid GDS entry
Date: Wed, 16 Dec 2026 15:37:25 +0100
Message-ID: <20261216145345.229645072@linuxfoundation.org>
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
index b31a680e08714..cc26d8557c181 100644
--- a/drivers/s390/char/sclp.h
+++ b/drivers/s390/char/sclp.h
@@ -360,25 +360,35 @@ sclp_ascebc_str(char *str, int nr)
 	(machine_is_vm()) ? ASCEBC(str, nr) : ASCEBC_500(str, nr);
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



