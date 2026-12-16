Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445101;
	b=lLlqTs5VbKa292oXEvNX8pWx88C0WlR6MtNdR4XK6Yhg9K2IQ+uupDPqWUsLY/FiODAj
	 I9jufXMHVN7BslNfIxbvnqZk4Vr+1g4KhCf8ujFcI46EQZ+BDPy7IGn1dla5whPav1RnR
	 00GKH8vu2eypMisQTHQcuXdTnqG9Tw1C7LcewRnigqTKc0B6u1bdof8tmdm7fYLOHBNzD
	 NXabePYoIgBRjoYokKWya8UXiJxPAi62uShEH7L80Q7IQa/cq66DVcdCJypS7Ex+oVVqY
	 PNEx3LQnqWIHIdve0ruSGgCQ+bUuqU96wZRlVyYjIKL3VbV57s8qovyFpw+J2JbI1tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6NuZnumQrRMwZolpCGAU5QDz2FWFbRHd2AwlUqZTG3E=;
	b=5tQ8xE9s2CJVg/LW4VYsrZFxpp2W5l2TMeahY5vSws2ySUdyvCo9MgN2HetwNCMOBWQA
	 7D3QAA2Quoh4oiaX77gB6cYfuvCAR5LFxq2qg8IjHLhOLEw7Aqyqd94QxMZ355AaLd3V5
	 i9/k9YTTrAxfQVWOOq7EXDvkJ3y1hEQjt7NVXetMcN6/yJRT/5vEVGTxp9p5C5YWoIXjc
	 pjuH06Sp3pbuOZgWvl8BQn6rJZ9XhshLYXaR13Jsj1wQ9/MwsjUe5FI16C9XTpojjXPPH
	 AsAmB7DyLXyt7rNro0wvJudDx/eiegG+xeiXSTHcYJbzWZj72Ai0RrOJTlcbjC71dvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZSfWg8n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D9D606A31D;
	Wed, 16 Dec 2026 18:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IZSfWg8n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7EB1F00936;
	Wed, 16 Dec 2026 18:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445101;
	bh=6NuZnumQrRMwZolpCGAU5QDz2FWFbRHd2AwlUqZTG3E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IZSfWg8nseSsUYV/qPsrf6e5ZoCoo4MjggmiVNUE/WLr7nn/hn1sVREDNQtVriREQ
	 MtMNB5X1ol8bhXi38yfUEr+hbZomx2rlpw3zS/CoApLR3kZQqijT9Z4hqpfthxtIYe
	 qqG0OLwg+zDeKKu1fWxUUHVO/x0+hLvkGKv6O9qo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.1 304/540] arm64: mm: Add an ISB after remapping the KPTI page-table slot
Date: Wed, 16 Dec 2026 15:49:21 +0100
Message-ID: <20261216145254.666118383@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -252,6 +252,7 @@ SYM_FUNC_END(idmap_cpu_replace_ttbr1)
 	orr	pte, pte, pte_flags
 	str	pte, [temp_pte, #8 * (\level + 1)]
 	dsb	nshst
+	isb
 	.endm
 
 /*


