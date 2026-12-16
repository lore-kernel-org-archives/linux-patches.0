Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438918;
	b=pFCaEd2yliJYXmjdm9Ct4jnu4KoBDr2SGop4zh6ueRxvHRRH7xRBz2MGMMc9iryLV63v
	 Z99S0SmhaHbmCnNz0U2KIlO6fWJHZtIlH2pu3hhK7KWMfapGgq0brRFjwZejXuwZOkrRb
	 qFsUMkl8F75nFFXMxOkAsne58Mzm5oSxhPMVemOiuUaBW8tJpzTxzleEpb8uhA474L4sn
	 kanCR3tFNSAeYjBelw9HAk+1LBGgNX1qejgTXU8J8aUe+ttspHTOBoq/jzEdBLqIGKt/L
	 e1VouFuKVw+xfgpGScIOaP/cLYw0unSBl/IvqCoZK5uPzxcHd8m9RXV1gjxXAFW42lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EqE6j2YRMhf5v9+kxngoQZfrDrV6Jhs9bBtLGVrqBNA=;
	b=5lQzNO4/OMNa+nNkZ9va7UQV63HedtO8WQfkT/k6U9TIwIsHOsUIZG4PFa4VmRPPkeqS
	 i6zNTVNSOBHcNqBHk3TbNKj57DQmRNBcjEMtUQnA7+fkdRPVFmvJGKk+gtQLBe8ZKrb8x
	 eRgXE2ZKIktdrsz5J8beq3JKg3aCh01mrq+SkYsuF3+IU6C6AEgVALRCpPeLCsW2EEybE
	 c7t+ghuIc2t53iej9kJVSxPNB7Sh6f91tgzDRZQAKDYW4dN/0ekncPOMsT/gIvfhM9Q3C
	 Y0MJh11rl04KFrff+D1XozAIndTcbBZpjo71Bux84CCIdntYb4VK/69XPIiyyUFzWJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1+5dG4fB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB309606A32D;
	Wed, 16 Dec 2026 16:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1+5dG4fB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B5A1F01568;
	Wed, 16 Dec 2026 16:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438918;
	bh=EqE6j2YRMhf5v9+kxngoQZfrDrV6Jhs9bBtLGVrqBNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1+5dG4fBa3XoFGHw9WNguu80XTHoCINZV5gpoN3f48GDnZEtau0gt6PZRuKADtKcr
	 +0q1qlrZvRInPzSaYkNk3e2k/tLe4wCIuf/5Hnh3b3T3gLcN3JnjYCZ2F3fr9jW1Na
	 8utudGb+6mZ5F1R0tr4sp8TpacqemujzGjwnzj+8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.18 476/986] arm64: mm: Add an ISB after remapping the KPTI page-table slot
Date: Wed, 16 Dec 2026 15:45:35 +0100
Message-ID: <20261216145340.460336477@linuxfoundation.org>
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

From: Fuad Tabba <fuad.tabba@linux.dev>

commit bd63a4741f50844b3f8c2e1159affbf0a44aaa9d upstream.

kpti_map_pgtbl remaps a temporary slot with break-before-make, and
kpti_mk_tbl_ng then reads the page tables through it. The make ends in
a DSB alone, so the reads can fault on a translation of the slot made
speculatively before the new entry was written. With the temporary page
tables in TTBR1 the kernel's vectors are unmapped, and the boot hangs.

Add an ISB after the DSB.

Fixes: 47546a1912fc ("arm64: mm: install KPTI nG mappings with MMU enabled")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/mm/proc.S |    1 +
 1 file changed, 1 insertion(+)

--- a/arch/arm64/mm/proc.S
+++ b/arch/arm64/mm/proc.S
@@ -273,6 +273,7 @@ SYM_FUNC_ALIAS(__pi_idmap_cpu_replace_tt
 	orr	pte, pte, pte_flags
 	str	pte, [temp_pte, #8 * (\level + 2)]
 	dsb	nshst
+	isb
 	.endm
 
 /*


