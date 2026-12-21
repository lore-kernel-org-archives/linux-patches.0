Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869016;
	b=nBuSKxCaJSafnPhThdNo0rHTz08JtKq9rSr0koNQLAhTZQ6sCT8GeR+mNRfrTB+3NSSY
	 moF4KxTQsRay8BzkxfMoJk9Ih3k63lHVxLwkE3u0qc7hV7fTjALaqYenq0NVBMSb9dNyG
	 Mz+vy2hq6janQe2aZdj3CtgvuwX7er3A9wQg1ZbS2DLt0TcQIBs6Y1/+47u7ALSiiY3ba
	 iNzud/WhbVFSN4QmPeioAi7Qxhg2rHxXrgaJ0T12Mtm0+bdJEBLZJwx2NgAQFe5GwJHfO
	 9RrGGFFf4k2i7QMtEck03NNbKfmZMyaFu4n12EnYM0tx8AJrXlNqc9c5/LifQmkUhkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HD8Cs7eoej3NRnqahRLfVZ7U9pSPpCjWRPaXSQ4FneY=;
	b=BrZOPoa+RlGW01O79URbKzOH4mUX3Uq+fZlpl4JUtAHq9shi64Xf2c7Mt5MieTXiMBCp
	 mXJ2TBjpElMvHGU7RcadfFJIfiVyw22vzL2+UxXEmzZx5TXjgewPGTD9TL9/Avr79qwq6
	 4xRpBw+2QD//pHNjYJwNnp6Kc4SxreUaZ0YFJeJrc9+JSPOg5TYNpv9WpYAb2aJXQcv+K
	 NxwM62YL7a5cZsH3/WIFDMYk+nhLpCp0vmyHB5eCpdEnGMdkHwJbeeLuCLYSAEAjJiBfK
	 F+EZyULZ9dlAwzeySabv2Orl85hv9lgJMq/vyj7chwztesrBPTcqZA5Wyz4BT9NYtgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wWaK9zrq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687E8606A31A;
	Mon, 21 Dec 2026 16:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wWaK9zrq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAD6C1F000D9;
	Mon, 21 Dec 2026 16:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869016;
	bh=HD8Cs7eoej3NRnqahRLfVZ7U9pSPpCjWRPaXSQ4FneY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wWaK9zrqn/BNQsGYyRLGt/jZsuWnDvez63RwoE9+o8bSZFdApT0OURwa/Ve8Qa3zr
	 +7badHKzd/hfEiDnUGroKJoGowgkdFVDWu1CP8vzEbBS5LnLRpI3yltWQ6t9z+XrJf
	 OK/VljAhUG5CA2Y0y7E1NaiNBVQi/sAjMux6nvNs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 229/359] KVM: s390: Disallow 2G pages for guests up to 2G
Date: Mon, 21 Dec 2026 16:52:09 +0100
Message-ID: <20261221155111.378739927@linuxfoundation.org>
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

commit 1d0c17cddd8d32fb3b43da656385f54d87ba9074 upstream.

If a guest of size exactly 2G is being backed with a 2G page by
userspace, gmap will try to use a 2G page (large pud).
But due to the address space being <= 2G, a segment-type ASCE is used,
which means that there are no puds. This causes some checks to fail and
ultimately kill the VM.

Fix by disallowing 2G large pages for guests with a segment-type ASCE.

Fixes: 46756c086310 ("KVM: s390: Allow for 2G hugepages")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/gmap.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -658,7 +658,8 @@ static inline bool gmap_2g_allowed(struc
 	return test_bit(GMAP_FLAG_ALLOW_HPAGE_2G, &gmap->flags) &&
 	       !((f->gfn ^ f->pfn) & ~_REGION3_FR_MASK) &&
 	       slot->base_gfn <= ALIGN_DOWN(f->gfn, _PAGES_PER_REGION3) &&
-	       slot->base_gfn + slot->npages >= ALIGN(f->gfn + 1, _PAGES_PER_REGION3);
+	       slot->base_gfn + slot->npages >= ALIGN(f->gfn + 1, _PAGES_PER_REGION3) &&
+	       gmap->asce.dt > ASCE_TYPE_SEGMENT;
 }
 
 /**


