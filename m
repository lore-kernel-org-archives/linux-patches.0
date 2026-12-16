Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441438;
	b=MF2kqw4aA+DqxqKpl49O6/XeORUAUV1jZMQcaJkGhaOrsshN/vS+Bauo4Wcl/Gn0fMW2
	 VVz/nh0t6Nd5XnhU5yRtCdPBrmp5t0ywldGeshlJeS/5yRteDVKvafzVALn4/2O8GM5o6
	 6/wAMx8OcmPY/naVQHZM/jiN5uECqoBh4g86mEC4TNixcpzduymBxU7dHbP430F3/3eUN
	 iqzHtm21Q6hD/3g0I6BZx6eljMdznuEKAc/SfEbv5p3pDm8zqwVvVun8cxYKS4CrpCHGa
	 xYvVmwthFFRz/O/gkjfrFjxqcRkJ1u1DXFILR0x8djd60bdJhUgFSnuh3gISdcGpYrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7CnoVrvgBZvoqBt0O61G7hkFWpuqVmQ4JtUYF796/fA=;
	b=QqiQJ6PNzV8fMwAXNW8wYHIkPCNUsdvFoPA3Eatcf3Q9yjdx3wjp3CN6/w+ZaMKkKNZb
	 1D+/MdXfXLSDHjBbnDdRdstziehEoM6Xan3BQHG/3+m47SAZAeffnKkf5Yjuz5x8ZZRvb
	 pU141Ar4POOBcwF4NpXVvv8Kxxzdr+LL3jHc0/WNCbjJhyKTWKVpb+n1/jqEY7qQbaFcD
	 lFQ1QW4fSAPX+gScV+OIN/CPG25sqsLWEJ2kh8dbwE4iIy9O/daZCYltwYTENld4NVmlP
	 D9GeoCwrNkzlMA7LffIZ0THbSqV2VIgKuvaOA3EIMIPVVOAKejnFTdjvzYNMRoanbUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJc2dv0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0FE606A31D;
	Wed, 16 Dec 2026 17:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJc2dv0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF121F00936;
	Wed, 16 Dec 2026 17:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441438;
	bh=7CnoVrvgBZvoqBt0O61G7hkFWpuqVmQ4JtUYF796/fA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sJc2dv0CpJWlDcp0E6sO5jlkpM0EuMCF6gHbvgILo+R/O++7sZ7Z33eckLsAmQ3YQ
	 cfobHS5HCzB8EwWw1Va/5w6xYRUERIRNcCtzLc8Xr+9Xe6fCR9sLdEnygi4VwpzL1K
	 BXIj4EFeQCjiXkLdJgaCiEJcgDd8LAHQ4n9EFW6E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.12 423/747] arm64: mm: Add an ISB after remapping the KPTI page-table slot
Date: Wed, 16 Dec 2026 15:48:13 +0100
Message-ID: <20261216145317.462143901@linuxfoundation.org>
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
@@ -261,6 +261,7 @@ SYM_FUNC_ALIAS(__pi_idmap_cpu_replace_tt
 	orr	pte, pte, pte_flags
 	str	pte, [temp_pte, #8 * (\level + 2)]
 	dsb	nshst
+	isb
 	.endm
 
 /*


