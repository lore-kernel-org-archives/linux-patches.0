Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443310;
	b=dZyJzBEIrTbj3NYpD3qThPMF8uLmK6i2Q2ccxiInsNylrnLtRctj11DBmhVVq6QSOnig
	 gDfSPVIGqgY9r8YQ1WBf10vX1vEEfA/HFCzIBWmCo0CAN3dnmcHKqELt9S+G5FczO3qo+
	 JSdsq60091SPHMsuaHlnW3mnAZ4FVpjdfYOY/bOQb/kCRHlQ8/HuWSDTOVYlME2fFyoOg
	 o1qETaIvnAFJT6ziIN2gBkoXfW5K2C1+8lV6gSPn6xHE4o16l6ykyhWePL3Uchg3TRs3X
	 6MlIe7MT6YnUxSurUB9YRo3gnIpk1vpmKnxH+GstoL5oWktxILmACIcX+RJu7Tn24xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KZIzkAY0QusbZ68jaUQDZic60GMtpmq/qmOjgkzgsg=;
	b=uralvFl9G8FuCCNXfVXxySFmGt1+z+XeafnjqJrYf90ersk6PyVMqbHVCk9AyjjStTj0
	 qWPk6RugUKq+nwjC7CIchyukRTPHLy5YlNpJzI+qDrzx6ndAbJ51/MJuDFz+ILdKqlbjW
	 c7VzI7TRXj/WT2sDpZVSf24DdZaD0Gqax+5RuHzEQyar+IxYZZOfDRsIKsTU9O2RXlFL5
	 D/F7jQxR8k6k5a7PyrWKLFUzWZNxyoZPcvKph2vEEU4eHjz6kPudI/RSIvR3U0xf6sFNb
	 HYCPAjF7gktoUOTnzWCUb2ncg4CbXRUOBokUkR9d4AKYNvVZG0zmKoqfaixPZEy9QrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YeIN7mdS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421E2606A31D;
	Wed, 16 Dec 2026 17:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YeIN7mdS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8541F00936;
	Wed, 16 Dec 2026 17:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443310;
	bh=9KZIzkAY0QusbZ68jaUQDZic60GMtpmq/qmOjgkzgsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YeIN7mdSZz3RRV6tA75tsN7ewl+aN7fFNvKh3QY2jg6fNJVFm2Ramgx/VNIORDRDk
	 aw8gq/4VW4wFWa/PepZX3iK/JH92g9F+davtyLBXN1+145BR64yHMQzGUXGMdiWzC1
	 iDars78mMLb9lwsZyoruhaiKKJU/f4zTaCfnzwN4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.6 340/631] arm64: mm: Add an ISB after remapping the KPTI page-table slot
Date: Wed, 16 Dec 2026 15:48:36 +0100
Message-ID: <20261216145303.148159629@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -254,6 +254,7 @@ SYM_FUNC_END(idmap_cpu_replace_ttbr1)
 	orr	pte, pte, pte_flags
 	str	pte, [temp_pte, #8 * (\level + 1)]
 	dsb	nshst
+	isb
 	.endm
 
 /*


