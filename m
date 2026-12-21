Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869061;
	b=EbDHTFwvdSMxU7PNr0q/Z8Ro9zF9haZSIBKtMHTz+Q3jFGuUh1aAuajVQpoQX5DccemM
	 pcixHh7kJGs4OeaEHnJ6U2Yeze0urtqOxpRzUUPaEqhhVyR/6AnCf4raa6lztH14xEieY
	 IXGxCPPBzWueFfVp2tG98K+UVhn/QEYah/dPl084dGaHaJRoUughZlOmrx8Vqid4XUrpM
	 s7o6lFJ1Nafj5uzrhNIwxfAvz3XSWuTwKnUfVSRKyAC7NyXdQyrnf0rVTOe6ic4otyLVJ
	 /ydYby6EE7lyshwsFrVFZa4OtuP1rhab/fFFK2lU46VZd2dFd8uYyjF/i4MJSzx1CoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869061;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0KiV9x2LWjpPCS3wZxUJFMgmAqSwhtX/YNXN1bQJKH8=;
	b=y91oIr+OLp7OKSxKvpI95Ddt0r2x1LTPWWKM6HQsvRHzsuKTFnm1SiP2syswR/xoQ44p
	 TgzaLAeJe+iS+c0tWF6cBF1ux3xhQNz6ZnjYsYmtCG7atV6jKD/Xpgt7bLbLDbKtQ7hap
	 IR3+U+IsUhIJ7z3VRsyY4cwoKbmE+sP/shDBf66UJtpfTirJNVCAwfsNbAlPNgSZ3BaWA
	 2onUclsWfRZ0Q9r8w8c1ERTI7+fMkFen5o6nT66xZTpi5ngdn5KWN0oKEl+dJwfJgDynK
	 JWqfJiLz2Cjl0n+4hNx/MdjnJMF+QrudMOpHHUCm0N2m/zZIcU8QSjKbHpNEzglMV1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="tEPY/d/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F1B606A683;
	Mon, 21 Dec 2026 16:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tEPY/d/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8201F000D9;
	Mon, 21 Dec 2026 16:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869061;
	bh=0KiV9x2LWjpPCS3wZxUJFMgmAqSwhtX/YNXN1bQJKH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tEPY/d/uDxT7b9DYMz4XaR14Uzmsbjtr8NTmarNyeNLIJ1Stg9Jg2Pw+6iWGgletX
	 Dc+qpLU28SpWAHxcM4NmnuhecySLFMFvhTS+uV4MfvPVxzBMz/d8Auy1p8Rto05G1y
	 UF8xhpOgrxU1KjeTTq3arkyfM7hXjAzb6705kLSg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 246/359] KVM: s390: vsie: Fix improper shadowing of non-present host ptes
Date: Mon, 21 Dec 2026 16:52:26 +0100
Message-ID: <20261221155111.772641033@linuxfoundation.org>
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

commit 933bf1ee752c7c8448f1ea4b8f319715efca862d upstream.

If a host pte that is being shadowed was empty in the old mapping, the
new mapping might end up not write-protected, even if it should have
been, because empty ptes do not have the p bit set.

Fix by only and-ing the old host p bit if the old entry was present.

Fixes: fd7bc612cf27 ("KVM: s390: vsie: Fix nested guest memory shadowing")
Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/s390/gaccess.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/arch/s390/kvm/s390/gaccess.c
+++ b/arch/s390/kvm/s390/gaccess.c
@@ -1435,7 +1435,8 @@ static int _do_shadow_pte(struct kvm_s39
 	newpte = _pte(f->pfn, f->writable, !p, ptep_h->s.s);
 	newpte.s.d |= ptep_h->s.d;
 	newpte.s.sd |= ptep_h->s.sd;
-	newpte.h.p &= ptep_h->h.p;
+	if (ptep_h->s.pr)
+		newpte.h.p &= ptep_h->h.p;
 	if (!newpte.h.p && !f->writable) {
 		rc = -EOPNOTSUPP;
 	} else {


