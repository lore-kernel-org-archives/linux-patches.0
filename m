Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869041;
	b=RGMiJHojsB85yUcmIgv09bctgXEvFaWUITl5q3ewiWkC/UCs3g245LxaA8P6xre2yjy6
	 //g0daWhkpjBE9xJ9jH/WXovLUEI4wJjQ1zUFXf0Gd+useTf1crQQgclR3Df4b41StNBL
	 fEc2vhXVNMrN+mW4eX/cHk1lbYNyUPsGZredzsq64ynKKTIgkhWzEHLnoFiaqT4hcKyrU
	 4Whh2zXjr6lJzzpK1w8JAgGRtuIheHDswKsGiynkAQHSzSa3Od1XdbLrcU/AbpHMpmAtc
	 OjAIIfGCfUlBonQBOBcVTKyXdMiiPIOUYbCa6mCbPvPGXAAyP3CVEjDS44yaT8Zcv6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3nx3/Fqry0YQxBDMQ2ERsaWb9OKcxZfa69KQkTkjc4=;
	b=4nbairmCmuQ/XWPtYJk24ONm20ejfNZFj2nP3p/1bNdPKiNtdE1jByYUWSG4sOof1yOh
	 P79Lh6Ckg71eQrSlke3Iv6IAYzFmekWJkC+oiJik/2ZwXE1j2Wy87al4mvcLLGFf3A5G3
	 BE+HiPDtAmjfb4lg65HRKkyk1efunl7nqni/vUbVdhdrUdWANBY0vCrk0luMH6gFNKc7V
	 mc0p0kzT9Usal8DWK5sFVM5wveIAdrP28nrWGjOefRel1otXVvRSH5eQjag95rFaT3VLY
	 B5YpiKCibRKVA2HX+DkreVjOPzMjex8EqTyzT1EYXaeApRk/Q43ZRoSLti6sEMeuBoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q+psUlA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFB8606A31A;
	Mon, 21 Dec 2026 16:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q+psUlA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3871F000D9;
	Mon, 21 Dec 2026 16:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869041;
	bh=I3nx3/Fqry0YQxBDMQ2ERsaWb9OKcxZfa69KQkTkjc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q+psUlA6sqjY2XhyoACKNdImRYnAoIoy60b2JGQAwIRvsUQL5HrDTJSeHEVHutG3y
	 wTICKdge8p6cXfU+qjSY1nEJ/37yzUjOUKRVH8LcliKMYg0QtYUraP4+Tiu7RwfJgS
	 cUQ4da+nNFKkEMt+L30NxjCGzLOVI+MSth6hdPwU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 238/359] KVM: s390: Fix race in gmap_clear_young_pte()
Date: Mon, 21 Dec 2026 16:52:18 +0100
Message-ID: <20261221155111.584890335@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

commit ef02de98f5bb5336a4fa46a765ebb17fb8931d7b upstream.

In gmap_clear_young_pte(), pte is being READ_ONCE() outside of the lock
for an opportunistic check, and then the same value is reused inside
the lock without checking again.

If the actual value of the pte has changed between the opportunistic
check and the lock, a stale value for pte is used and written to the
pte.

Fix by reading the value of the pte again inside the lock, and
performing the check again.

Fixes: a2c17f9270cc ("KVM: s390: New gmap code")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Janosch Frank <frankja@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/gmap.c |   26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -298,19 +298,23 @@ static long gmap_clear_young_pte(union p
 		return 0;
 
 	pgste = pgste_get_lock(ptep);
-	if (!pgste.prefix_notif || gmap_mkold_prefix(p->gmap, gfn, end)) {
-		new = pte;
-		new.h.i = 1;
-		new.s.y = 0;
-		if ((new.s.d || !new.h.p) && !new.s.s)
-			folio_set_dirty(pfn_folio(pte.h.pfra));
-		new.s.d = 0;
-		new.h.p = 1;
+	pte = READ_ONCE(*ptep);
+	if (pte.s.pr && (pte.s.y || !pte.h.i)) {
+		if (!pgste.prefix_notif || gmap_mkold_prefix(p->gmap, gfn, end)) {
+			new = pte;
+			new.h.i = 1;
+			new.s.y = 0;
+			if ((new.s.d || !new.h.p) && !new.s.s)
+				folio_set_dirty(pfn_folio(pte.h.pfra));
+			new.s.d = 0;
+			new.h.p = 1;
 
-		pgste.prefix_notif = 0;
-		pgste = __dat_ptep_xchg(ptep, pgste, new, gfn, walk->asce, uses_skeys(p->gmap));
+			pgste.prefix_notif = 0;
+			pgste = __dat_ptep_xchg(ptep, pgste, new, gfn, walk->asce,
+						uses_skeys(p->gmap));
+		}
+		p->young = 1;
 	}
-	p->young = 1;
 	pgste_set_unlock(ptep, pgste);
 	return 0;
 }


