Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869019;
	b=CzcLgIcc1w858pEzH5JhnxFBIfXbiWvuFg1eE78TBoG+WzqLfOkfWlDzvJzfuDtdXeii
	 5DSlFa65nPal1oedGrBNtAmzBdg7cwei7FkDCuNFgDTCAEx+maKdyjdtMrR9guoPsv2Iz
	 biGzP//oHmtAXEg5xO/4od5Rm0c1FW950JWiWbMgHsnZI/lplDBj4XkJrOd2zLmUJ8UK2
	 ER+Ou77CbHlT0lL1moIuLapmz5onB274zzZ5jAqbYAdTJDaU3P4uG0XBNS53n9jxWl60a
	 WrzRxZ+Iotg5ogenmyb+UABDnS8gM4K1+/1YipNBRePWQBwRSznbeHRQRZH0Mc1G0mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S1Plix3Kb3Axx6p/tklLvF1pzL0ICsTtlHMSoB0Ptfg=;
	b=xm3OxW4IxhFhWCQ5WrCCP4c2J37cX5omIhUj+sju1ekI13/N5peJAyszN93I/O5VhpRD
	 5CWvA4LW3RKM3+KYS6ZM3wTj1502+exFdwBZqfjdwsWo7oisjsgnONTw99AlOPBkvi1cs
	 AMQp5obn7MiBXea6T+QfidDmBD4vpIxpEm2iINcM/kzH3aMGJ53KzEnwt3z7bllyPDstC
	 mm0mgMm4/6TC/C4p/8E0xEyU2dnENhT5Ghc/c7el4Ud1Ts49ifYb2Gn6BEYYShTd/fscw
	 RQ20/EFguZWAXEgoxARVCWgA8SbmZ5cQXbU1V4HddruOd9bXBk86+2tkZWgiCpG2gTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CbLnOuL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3112E606A31A;
	Mon, 21 Dec 2026 16:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CbLnOuL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBBD1F000D9;
	Mon, 21 Dec 2026 16:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869018;
	bh=S1Plix3Kb3Axx6p/tklLvF1pzL0ICsTtlHMSoB0Ptfg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CbLnOuL30VmySfYQi51b43/FiKV8tjg+yqix+8fnYFtljxT3AA4jcakb63QegrKtN
	 VjdQDAS/YCNyBnksT3WGD1YV4aJdF760P4nDdYE9FCOr3Cy6Bi6pWW3o7mO4MUJLFP
	 8zPcSZVUMe+Z7ThvbSpmvOjP2K1YjHrUcDZTdxVA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 230/359] KVM: s390: Fix *_test_and_clear_softdirty() functions
Date: Mon, 21 Dec 2026 16:52:10 +0100
Message-ID: <20261221155111.401551276@linuxfoundation.org>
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

commit 791a1cf03207e97a53212e719f4298f528017495 upstream.

Do not skip non-present entries, as they can be soft-dirty, and need to
be accounted as such.

Check for the invalid bit together with the protected bit when
determining whether to skip an entry.

Do not set the protected bit if the invalid bit is still set; the
invalid bit is enough.

Fixes: a2c17f9270cc ("KVM: s390: New gmap code")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/gmap.c |   16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -462,8 +462,9 @@ static union pgste __pte_test_and_clear_
 						  struct gmap *gmap)
 {
 	union pte pte = READ_ONCE(*ptep);
+	bool zero = pgste.zero;
 
-	if (!pte.s.pr || (pte.h.p && !pte.s.sd))
+	if ((pte.h.p || pte.h.i) && !pte.s.sd)
 		return pgste;
 
 	/*
@@ -471,9 +472,11 @@ static union pgste __pte_test_and_clear_
 	 * running, do not reset the protection, leave it marked as dirty.
 	 */
 	if (!pgste.prefix_notif || gmap_mkold_prefix(gmap, gfn, gfn + 1)) {
-		pte.h.p = 1;
+		if (!pte.h.i)
+			pte.h.p = 1;
 		pte.s.sd = 0;
 		pgste = gmap_ptep_xchg(gmap, ptep, pte, pgste, gfn);
+		pgste.zero = zero;
 	}
 
 	mark_page_dirty(gmap->kvm, gfn);
@@ -503,9 +506,9 @@ static long _crste_test_and_clear_softdi
 		return 1;
 	do {
 		crste = READ_ONCE(*table);
-		if (!crste.h.fc)
+		if (!crste.h.fc && !crste.h.i)
 			return 0;
-		if (crste.h.p && !crste.s.fc1.sd)
+		if ((crste.h.p || crste.h.i) && !crste.s.fc1.sd)
 			return 0;
 
 		/*
@@ -513,10 +516,11 @@ static long _crste_test_and_clear_softdi
 		 * currently running, do not reset the protection, leave it marked as
 		 * dirty.
 		 */
-		if (crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
+		if (crste.h.fc && crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
 			break;
 		new = crste;
-		new.h.p = 1;
+		if (!crste.h.i)
+			new.h.p = 1;
 		new.s.fc1.sd = 0;
 	} while (!gmap_crstep_xchg_atomic(gmap, table, crste, new, gfn));
 


