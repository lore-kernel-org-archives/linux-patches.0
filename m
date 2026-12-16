Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435054;
	b=JM6Qj4Y7myL7SrfNd/hcv9bpJV9IGwFYFYX/STPntbmH906TR7qhD63BehH3b3Yemz3C
	 fRPrQg7Ykn+ah0Y3PiGiq/DazxyoH0y1ct7gxujKmXoTI3MewNTmAmXQCuNoaQGoZnfX8
	 5dqSazejB/4Tt+AjZLZKq/d1sV+h1EMmTajejiZqpUSrBfZ66aNnxJyGfKd4IT7GeMl9+
	 7+3yhc+d79R1UCFBGSGDmaNMLgY1Mzel+UfPb1WtLHzYVHqvm6cvH38pAw5vpaCFmVaWh
	 xIhG45P299KVU61bc8TpdZysDMbDAQnord+T230Lg06785ReTAxd1MsELsHGsz8ETsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vvv6O6x+AafB0U/AiaH86LiWRVe6Td0t0zL+8vSVUFs=;
	b=FGf3ZvNzsnAM6cM9rupTXH7g5rOm4Slh5x0SfNLUeYj5FdYpyJprIWeG6Uq4rHk3ufSM
	 ilWgiy6xtKdu6uZw102eVr9BTgcdSSqll62RqiMgAEhADs35ZfhMvFibQvK6Wg+S+ZWgv
	 BT5bxCePRXz83S24Eg2M+TxytcYqIvrW3G0yLqWLaM8tVWcRExWxYw2p1FXIQp/ZmSgdG
	 gSFtPZmt8zQNYJw+1TBeIXCF9njACGeXEhaHCeANbE792m4pfDc5ZIHu+PT2wBMDg/xEW
	 GlzyeIOver3RKApTjrBrvEWeo4A8hXzN45EAIkQkUuhQvaKqUq689uQhEUXlvXWqNgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rR1jM4UN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094A5606A31D;
	Wed, 16 Dec 2026 15:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rR1jM4UN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8691F01565;
	Wed, 16 Dec 2026 15:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435053;
	bh=vvv6O6x+AafB0U/AiaH86LiWRVe6Td0t0zL+8vSVUFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rR1jM4UN4b2Q3NUQnuszYELexq/AiZrkvM1jk7Ys4YgNpliDCxiva0Er0K75rEVhQ
	 C7BdKeSDVHixQik/S3HlJcEVCl38Jcur+nIJFJU4xKlL/VeRs6LMLAT7U4kxGPZ854
	 XW79iDstR+kAx+QDOCM3804ncIEsaR7gwIarUvYc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 7.3 0562/1124] arm64: mm: Add an ISB after remapping the KPTI page-table slot
Date: Wed, 16 Dec 2026 15:45:03 +0100
Message-ID: <20261216145356.619113265@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -290,6 +290,7 @@ SYM_FUNC_ALIAS(__pi_idmap_cpu_replace_tt
 	orr	pte, pte, pte_flags
 	str	pte, [temp_pte, #8 * (\level + 2)]
 	dsb	nshst
+	isb
 	.endm
 
 /*


