Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869021;
	b=FOQGxOgeB8TbdwJuT7Bdg6aRYIZtuIq/Jp7yxveX7PXWbQmb4v/wWiHO58j1pe3d2R4d
	 2eA2IrO8y/PuAAdPpaDgkIeQf7rK56iRs1hfRD0GO687hyGnwqPUwvVn9htjJdBmyICfw
	 gqDxv1/VbMS9pwa8vHdWl45Dl7Ren2sRf6fXfSOyc5qMSt3ZwTB5pEl7cgN8rRZNA/Gkj
	 nDLtXo3ITKq59pHXGng39nW1qdbIeV+eZO0QsUS2o0QNnH7OXNkK9Q+yaBB0peRgZpG0q
	 R/msGF68GwwwE4maae3h+EVs5JZGQSBxQUyjyZYmSf78s//68DAM+sR2PHH7AEWEUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aBMx/T0GHLVjBMgz+PC4tqHcKVNb35k7tc+lioOBSUw=;
	b=KqJFCkgfQboLUNUlrrNhu01tdFrHFvTvi1qG7OenYCiwIKyu32wmXlgN+sD/kn50VnBj
	 Ag6weV1agM3tbtbfnv7n0w+V9bXW4KiBvS9HQS4hO352UCdPvJN2A1Djnn3+Ddi4cDrQX
	 +Uov9pomLBOmpiUPDo22RyG+zVStb6yGcF0UCvdQmDT+TC/lHgr2rlvLadI7CdQfHQuXt
	 IDsPvLdC4WaamLHxVTUbIubP53XV8fYFg7r07B/lsZHtHTBHJxP+jP3UmAJ0OaKJDSW3J
	 Y64MGhfn11kV6re6wGAxiNBmkiKJeRLPPHogOwIgwNOp5xvmeZe1/ZULVyUa2wtbvMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=shwJnqlF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA8F606A31A;
	Mon, 21 Dec 2026 16:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=shwJnqlF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65431F000D9;
	Mon, 21 Dec 2026 16:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869021;
	bh=aBMx/T0GHLVjBMgz+PC4tqHcKVNb35k7tc+lioOBSUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=shwJnqlFe69kdgLeMwimtK7K3aenPieNZY3cksSZzhtvx7EA4nSUSMTkW83i2j7yF
	 wUbpu0608di99e5RfaovaavF90NM2J5bBw3aB7TNct1DBbu3Ytt8McZleCKlF16zjt
	 Y8JBg3FisqIfRyVaO07GUsyqUUMyrhX/2yOYId6c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 231/359] KVM: s390: Fix _crste_fc1()
Date: Mon, 21 Dec 2026 16:52:11 +0100
Message-ID: <20261221155111.423954614@linuxfoundation.org>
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

commit ea86379ba4e8953a9361802903da2658b2c81825 upstream.

Use the appropriate mask when creating a large region-3 entry (pud).

This avoids having stray bits in the lower part of the address, which
can be picked up by other functions and cause wrong addresses to be
mapped.

Fixes: 5a74e3d93417 ("KVM: s390: KVM-specific bitfields and helper functions")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/dat.h |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/arch/s390/kvm/gmap/dat.h
+++ b/arch/s390/kvm/gmap/dat.h
@@ -437,7 +437,9 @@ static inline union crste _crste_fc0(kvm
  */
 static inline union crste _crste_fc1(kvm_pfn_t pfn, int tt, bool writable, bool dirty)
 {
-	union crste res = { .val = PFN_PHYS(pfn) & _SEGMENT_MASK };
+	union crste res = {
+		.val = PFN_PHYS(pfn) & (tt == TABLE_TYPE_REGION3 ? _REGION3_MASK : _SEGMENT_MASK),
+	};
 
 	res.h.tt = tt;
 	res.h.p = !dirty;


