Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440761;
	b=XuBjxHMIKmVOOlBq3uHgPYvQ3Neest8BR7nbCD1PDkpNzdSAPZEJ5kLNRsT5NglLWUfr
	 jUkDUUvwNJt0oQ7QQdE9MqP52QWaAq0PN1hQw0wvJzNTNmwCY1PU22XQuoe/SrvbU0Szr
	 gm3eKUwjIRBuXkdFCyw2nf6iT9EyK6lN00y0COs1NCBhA+D1UyDl8Hre/T/kW0qBEC36C
	 zOckJ9J++z18vgECbQH/8nXYoxQvOQNKgefJUjo7YmHsN0fkh+myqk9Mlc+IxpIVsw1yt
	 TybhDv/9NDIiOZZuiEXjpLlZIagw8730lD/Ut2nluytKXnITQTL0YJHkkXFpQk7BZGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440761;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zjFxrzD09AIV5t/HpgAhTvs6+TImmkeSRYK/ey8k78E=;
	b=xMmG0hsQnmqzrZe7EYHBCqNej7PAWd5YjfF9XDmjvB81EJR9+Glo2aZMhtLhjwMxsxeM
	 8MfrYGgEY16i7WG3LOF3OG5jHYfI5Dhsmxh4Ws3IsKAtKbV+DT0KT03D0HgtDW0maU7Q7
	 l6hM9QoPBSXiG+Duu4fD1zSTOv0ZKS8nkOvFUcOJ1pa+xsUDOECbBZDOcRPwFm7Aa3yzz
	 t02N5fgVhLkLmdtZl+0aCo2iGESUA+DYfIzNNMEGi6R/bVAUOCHDeUF6YNpnJX8hlB/1A
	 0w1LYdkeUMc44cp7esxUdZMGpA5B59CdeaQPgeHzvu3bt8l+9FoR0kAdP+KPFkqFhig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rg49sRMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E46C606A689;
	Wed, 16 Dec 2026 17:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rg49sRMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B707B1F0156F;
	Wed, 16 Dec 2026 17:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440761;
	bh=zjFxrzD09AIV5t/HpgAhTvs6+TImmkeSRYK/ey8k78E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rg49sRMQd6fp+9gZl/D/CwA69D8FoJrCaN20SO1AL8IyzeqZ6MQ7u+FPDcNqCwb4/
	 yn5G8LeV2ERziHqe+Mbf4c3vBHVqkyqwI1ZxZyBeSA3dY+MtycIL7CvLsFKbiYwkEg
	 0RObfzxWvNH+OJccJbB38m4Qcgq0xChHSGsNfqYQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Egorenkov <egorenar@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Peter Oberparleiter <oberpar@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 145/747] s390/sclp_tty: Bail out on invalid GDS entry
Date: Wed, 16 Dec 2026 15:43:35 +0100
Message-ID: <20261216145309.572450539@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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



