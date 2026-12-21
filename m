Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869036;
	b=Cfqk+5wjsNoTp6J8Uty8FIiha94O1vZamwABYyR0ytlkAidbS7n52556oEbLARmMXN8K
	 sfLbSqvKhLGsOsaPmbr+6A2RCl1G2SGw85w+cBJk0E/8A3WvG63P2vs5F73KZjY4LOpr0
	 9qA7y6/93z3WISxilP0DL7rQv6haIIo8ubJpcHGRVZnD1cGgDNPf59YQ7JheI6ULN0T2x
	 /dSHuWahLOSj8PaoXix4EzpQkguBeDFg7O8L+t9sILrWsQHk83ervKDi6lbgvwbDHtLmG
	 J2YLQA7aEsEQFutsdJuOkmsfTQg/LqkCmDaRiTi8p/s34aOMnHTiDUeObZI6Pn0k6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bp11tPP+ZP7DIyn3VNVVnc/mzNQuDBDE5+d1+Zjh3d0=;
	b=XyTvAuQPDTz1rwTemSsTpSu24KIXb81vwq4ouqodl43ZvNlBlpRBqDZocwsbsR47hV2n
	 0Jas46/G3JQD0BienzN/p60oC1nU5mKfJt0l0fIMl/plBGg7mSv6m2M8QEtPUEHWjpgKB
	 RjMj5DjtAwX/eGhBtjl66zSRtUr6w3HI6QHpYsOb9fBAwWg3TG93hXQ9nsBaLvLwSNQmK
	 AfICnqJUZvIfNsB4PQPuGXZ6jxcNQa73KGghsV3odZqDuv8jkDWVrvYxjyAKk1WZooXoc
	 YB7Gh21aZZoIFBLH9UECAfLtOi29aowSITxmVqBb0Lxl/tYwdZ0ZwKS0CFZudM/g6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jDMjNcFq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60208606A31A;
	Mon, 21 Dec 2026 16:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jDMjNcFq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C34A01F000D9;
	Mon, 21 Dec 2026 16:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869036;
	bh=Bp11tPP+ZP7DIyn3VNVVnc/mzNQuDBDE5+d1+Zjh3d0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jDMjNcFqlHKf0S0gwkTxnhWz5qwV30Lv3+Fj/FDgkijA+AMm2V6ROIKb+4DI6ybfC
	 pATtAAuSQiNnXc6h2NKO/AyYG622iDOJd+AYMOivaRidIn+g3eEjUtP5xZQWD/qkI8
	 6TU593yKEbe8WLiOjZawg1FauInKLy+iTs74QgSI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 237/359] KVM: s390: Fix race in _do_shadow_crste()
Date: Mon, 21 Dec 2026 16:52:17 +0100
Message-ID: <20261221155111.562753498@linuxfoundation.org>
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

commit 03d33eaa45fcb7242ab2ac50e285d0009f881538 upstream.

The compare-and-swap loop in _do_shadow_crste() does not check whether
the large page being shadowed is still large. This can lead to a stale
entry being installed in the host gmap.

Fix by checking if the entry is large, return -EAGAIN otherwise.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/s390/gaccess.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/s390/kvm/s390/gaccess.c b/arch/s390/kvm/s390/gaccess.c
index 158af3415e2d..505390a80786 100644
--- a/arch/s390/kvm/s390/gaccess.c
+++ b/arch/s390/kvm/s390/gaccess.c
@@ -1481,6 +1481,8 @@ static int _do_shadow_crste(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gpa_
 		if (sg->invalidated)
 			return -EAGAIN;
 		oldcrste = READ_ONCE(*host);
+		if (!crste_leaf(oldcrste))
+			return -EAGAIN;
 		newcrste = _crste_fc1(f->pfn, oldcrste.h.tt, f->writable, !p);
 		newcrste.s.fc1.d |= oldcrste.s.fc1.d;
 		newcrste.s.fc1.sd |= oldcrste.s.fc1.sd;
-- 
2.56.1



