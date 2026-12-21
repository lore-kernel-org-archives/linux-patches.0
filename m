Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869024;
	b=pKzU17S3+rtfvb0jbuTYofPCpAu8TLfXDiytR2tT4iFRpkGe7Yzpl/8i1G2mjsCd2buX
	 t80tTm0okEnkepMQRgdKgCulrk/XvcRzI3faPOIlZC6mRwZwRwofQlIRUgJP6r44KG+ju
	 wc0Yb/S36f5lfV5HzMnLnR79ayJLS7JC/dysx9IkftwaqKVsbyz1uhBQxn9qsmx1+XKGm
	 noUUfrToziqugQjUQFVWc6ndEnsgz6Fdzrnz0Eksh1ib9TGFJBz1nCqOav8zYHraaZikk
	 JcwEklt+qdNu7Ns3eBXFADfNOACGtEwZOiwLGiBdnOo9tRL1ImNM1/p5n+EJl1ludkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hDb8Fo6bxX3+ugnKjYPIxUahiiGiNK7o4/kT/82h2kA=;
	b=CR0vBbr5nL4vnMSup2zhH+zF4qL6eUW11qQAyE2ZaX0oeCL2eoOFs4p2BmWDc5haXWSO
	 WCdsXR3zbeYMhFIXM7JclU9x4Yj+HEp5z/MMJBLm91xewLMhQu0Itbis4GkSyb31Oxxb8
	 xHqIO+DM1VFeIarcVgLSpkVwQvOpEv2NbE7h6aaac0FsJLJ9xI1iEiuPT+pJ0AzLbs88W
	 GkH7gzMrhl16hPMbE0n0Kgxgny/tpQIj5kDmRnFsOIpOpcIkMgvw7r29OUHomFOzspYsQ
	 Ff81ghAFioe1y63W7huZxP/1XXHbTayrn+zYkBoBEljnM0+LLpmqfHrDhvV4bRTqipA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="v2ETV9y/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB18D606A31A;
	Mon, 21 Dec 2026 16:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v2ETV9y/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 587721F000D9;
	Mon, 21 Dec 2026 16:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869023;
	bh=hDb8Fo6bxX3+ugnKjYPIxUahiiGiNK7o4/kT/82h2kA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v2ETV9y/JEBhiIPA7tyqiGH8nddAEUud2bYJLC14SnAogRbRsIqnHEtPLWgb8Fmux
	 YrXruFkpa8pGJQ94GNN2Yu8S8NFcUcbOAP/LXEUqDUhuTgTYVOH6Ojh+46cweV2llU
	 N8mdRWcbiceuGAGd5hLRgQb8HJhFIg6xg9d8B9X0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 232/359] KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE
Date: Mon, 21 Dec 2026 16:52:12 +0100
Message-ID: <20261221155111.448201808@linuxfoundation.org>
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

commit fa5c453abf9f4c3c9a76d832b87d303c65defb67 upstream.

When dat_entry_walk() is called specifying the DAT_WALK_CONTINUE flag,
the page table walk continues past the specified level, towards ptes.

If TABLE_TYPE_REGION3 (pud) was specified together with
DAT_WALK_CONTINUE, but the segment table entry (pmd) is invalid or a
large entry, the current code will return a failure, instead of the pmd.

Fix by overriding walk_level with TABLE_TYPE_SEGMENT instead of
TABLE_TYPE_PAGE_TABLE. The code handling segment table entries (pmd)
will correctly handle the situation and continue to ptes if needed.

Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/dat.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -451,7 +451,7 @@ int dat_entry_walk(struct kvm_s390_mmu_c
 			return entry.tok.type == _DAT_TOKEN_PIC ? entry.tok.par : -EFAULT;
 		if (walk_level == TABLE_TYPE_REGION3 &&
 		    continue_anyway && !entry.pud.h.fc && !entry.h.i) {
-			walk_level = TABLE_TYPE_PAGE_TABLE;
+			walk_level = TABLE_TYPE_SEGMENT;
 			allocate = false;
 		}
 		if (walk_level == TABLE_TYPE_REGION3 || ((leaf || any) && entry.pud.h.fc))


