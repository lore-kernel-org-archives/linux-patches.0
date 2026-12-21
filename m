Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869044;
	b=RkPIWjJ4/wq5pKYcu8nqQOoA5O43CyDbOdiLnNN+mofT1iUOHyb5SbM+d5bcS+PRK7wd
	 +URM/sBxYPN8n/fBkSm6Tw3NaMLepbmqsQ+gOCjUpSADLM955PVlz+3eXb6S6O6/tDBIT
	 I4Guk8mzt58MeylnMN1+xkZaih+ePCKbDOfFpONXXiGLkuMfw048Bh7KraGMeJPBVSd18
	 tqAv9Pxd7LYS0PpE7FmOk69QBsf1Jm7EchttDxkScBUy2Z2v+OMSMYbHlxWQ0qxyildp7
	 sMLm/rq6igVojDXoEyao/rd5qoCg0jc4NbONY/gGX5Ar8awBm9rB+mefftvswH+g0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOpv5FXw/IcHwiU0XdfKbI3kDr1bQ5V4edT4R2zINX8=;
	b=4c15tltxYeudDln1Kz25L71XmkBUv01NISrN6IkpFeE4o784B1wvYORVq6dJKW5PxwC8
	 ytRZKKTmZJbChwekCM+bRwTKCZ4OVtWJQEG6BPa6iXh4qkAQGK5arvyIWm6yF/a9hof2+
	 93trc75lz301+ibw1qccgxv885zUW2J7HSLYj8b2e02yyN1MzwIQ4sPKu31m7UDLravrK
	 6TmsNh25Cm+FVWYGeoWC1mnW8AEGl698D2zk96/rmVN4NSpmo5IXTK/dgfNzyw1JAzy7V
	 FYsW6evp9NRjWOvSOZegB8OkS4lKzcb5L3TabPen6JdQToCd1CiGimR9drCOAPnb46Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdqgvYEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246B2606A333;
	Mon, 21 Dec 2026 16:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdqgvYEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 820AE1F000D9;
	Mon, 21 Dec 2026 16:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869044;
	bh=HOpv5FXw/IcHwiU0XdfKbI3kDr1bQ5V4edT4R2zINX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zdqgvYEYL4vixm5at3gpZYklFcyuRW08za7uLuPuJqU2jK+PfJeFl+jnZNVq+rMLi
	 kGwvCqiWk0yrHK+iuVfwHPI1pIWLYeS5dzOIiuBY6gWPIdS7wlJHEvg45wtFzEHjQC
	 SyBI2dfOGDkU8meJrBSuPScFw69AaZPSwiGmZDWQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 239/359] KVM: s390: Fix soft-dirty handling in _gmap_link()
Date: Mon, 21 Dec 2026 16:52:19 +0100
Message-ID: <20261221155111.610161225@linuxfoundation.org>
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

commit 1809605fc3ffbd8cbad2346562bfd9d14ea85dcf upstream.

When resolving a fault in the slow path, via _gmap_link(), the
soft-dirty bit of the old entry is used for the new entry, overwriting
whatever value it had.

If the new entry would have set the soft-dirty bit, it is overwritten
with the old value, potentially losing the soft-dirty status.

Fix by ORing the soft-dirty bit in the new entries with the old one. This
way a soft-dirty entry stays soft-dirty, but a previously clean page
can become soft-dirty.

Also fix improper check of the old crste. Use crste_none() instead of
the improper open coded comparison to _CRSTE_EMPTY(oldval.h.tt).

Fixes: 94fd9b16cc67 ("KVM: s390: KVM page table management functions: lifecycle management")
Fixes: 45921d0212d4 ("KVM: s390: Fix gmap_link()")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Janosch Frank <frankja@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/gmap.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -716,7 +716,7 @@ static int _gmap_link(struct kvm_s390_mm
 		pgste = pgste_get_lock(f->ptep);
 		oldpte = *f->ptep;
 		newpte = _pte(f->pfn, f->writable, f->write_attempt | oldpte.s.d, !f->page);
-		newpte.s.sd = oldpte.s.sd;
+		newpte.s.sd |= oldpte.s.sd;
 		oldpte.s.sd = 0;
 		if (oldpte.val == _PTE_EMPTY.val || oldpte.h.pfra == f->pfn) {
 			pgste = gmap_ptep_xchg(gmap, f->ptep, newpte, pgste, f->gfn);
@@ -732,8 +732,8 @@ static int _gmap_link(struct kvm_s390_mm
 			newval = _crste_fc1(f->pfn, oldval.h.tt, f->writable,
 					    f->write_attempt | oldval.s.fc1.d);
 			newval.s.fc1.s = !f->page;
-			newval.s.fc1.sd = oldval.s.fc1.sd;
-			if (oldval.val != _CRSTE_EMPTY(oldval.h.tt).val &&
+			newval.s.fc1.sd |= oldval.s.fc1.sd;
+			if (!crste_none(oldval) &&
 			    crste_origin_large(oldval) != crste_origin_large(newval))
 				return -EAGAIN;
 			f->crste_region3 = is_pud(newval);


