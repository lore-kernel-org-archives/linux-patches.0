Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436948;
	b=nxEtEzhfs6+4WODGDFHDpaQjOFeNabA8apIONGQBm9T9IJPlmRAJsf//X5JdwdJMk76l
	 p9HznLn7ItbCqYiHTe24LO754viWouIMcQjtDiHMheOYL6Ljt/ub2CJ0XiV+TSR11+bEc
	 3Mlg+m7FHrrND+6lEpcxlcpaPYXs/A6FqcpRx0zOJnoCrt7aKtYIn5W3AogLx5rvfTUJn
	 FYT21+UI8/jXVv0XqucDykvjrHclNqbZ79nhfEDQsh9GrAKT4iaGurdtMNTCyxGYs3W9l
	 fAHS/xtOqZQRPoOI75fdwjOYXWTWpLTmE2K9jL/KuuqOlXgIeqjoxc3svHvF59oRijw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=082sVDcfGM+nBmCJI3+xASADxIYwzSpjAjKwBToUjsw=;
	b=NntBhQw79YKvvzTREgC1m7jg1FhgCBcuPZBKzS+5X9Kay0S33WM9MzMQTLYdETZE+y4d
	 NpgCYB7fXgghfOGDoFUFfc/ewNNKndTJCgrkbwKNptWkIydREbnqX3vj0ah7j9cUrrXZV
	 enyRjp0QLWGBfXBexjnal2JVTbZXVFgC9IsX0uOydNEjf7y0AbsPMyq9Y41kjLO6U+1bt
	 mMq5CzSOb9Vf/vGH58/kMkYca36ZvvPZGK/jeHUD2RxSX8hW9o+yz6ZyjGXXPzy/Uk+Zh
	 LeU9I8om0SYehS/kxa1Owwo2vp1ArHVSiRwQzFoxRoxXr0gQLBiq3klNFMYmmcpfCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D7F3NTfQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064DA606A31D;
	Wed, 16 Dec 2026 16:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D7F3NTfQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F7E1F01562;
	Wed, 16 Dec 2026 16:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436947;
	bh=082sVDcfGM+nBmCJI3+xASADxIYwzSpjAjKwBToUjsw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D7F3NTfQgHN2kdM2wh7YVE3X7rFzwIwRzgUXGGKLX+z3ChvBiSZDRMfNXSpjWBizJ
	 jnTyhT7cAbqyHkqGTrc9Zwo0ap5B/Gp0MsupowIas2yh8+L6nS83Jg77be4nvfI8n0
	 8SbFb2BXCl7qN7apYHWt7+PNJYqMmA3loaK9Cyqw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 116/986] s390/sclp: Bail out on invalid GDS entry
Date: Wed, 16 Dec 2026 15:39:35 +0100
Message-ID: <20261216145332.391224591@linuxfoundation.org>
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



