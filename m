Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869026;
	b=EET7hTmH51OPOffXlcoVZikIhizs8TtNokGC9GPcRkQyyU6DZznG5WEuP8I3Jq6Gr+uP
	 8gG9OxY9Eo3JC7h2nDyx34azJ9II1S5GKn/+AwxgCIxUV2eXhMWtKKrVrpANhhU7/0LOd
	 adkSl8JjTzmEZT9a7wY03s0P0hkSFKbVH414JkGZ3jqtmnSeRCOs8BYA5yMQwxvlP1cN3
	 5+qsF6z14WFgGN6H+j2hTpTWKQqhPbcrDB1QVSKAErlvfX4PqposbWobw//HR8Ed0pwhU
	 hYYSxkaJFjiLrHigS0klRvEaYqjbp5Df6Q1Z+q6aixygC98u8L83hXXyGQUhmRs/Ezg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cn24hEgMMdm/dzOOTSvL6AT8UXdGcPm5Z9klCjX9Iso=;
	b=Jkvm+BLNmWNN2bPiKaelpiQAIvwFu8lILDrZvjYuJ43NzSquK5YqdGhM8nZh4OAmdc5K
	 E5qr1lGKhK7v0E5CEz/VNtZUatu/cmMHDg5RkcnN+oPufSePDbmXo2SbQ3VkGMkXtHijr
	 S75hGs//U5/AQ0OYHC/nKJEqMmOoavoBn/9UG5vtyaB+jUOmdcAh5327mLjV7iaW6688R
	 qLhEcTpjzzq6IlNyQJMrUrVW/O+SJUiAweTRSBzrjZw23mhi+Un1tcv44dghg/iLPFqw5
	 ciNKRgtfbuQ1YquYu7OOCyEGjP+VPSb5q0FT3sxmFsN2Hq/5LjnwJx1d50niOxwuWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZL4NtkkE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EC7606A31A;
	Mon, 21 Dec 2026 16:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZL4NtkkE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C311F000D9;
	Mon, 21 Dec 2026 16:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869026;
	bh=Cn24hEgMMdm/dzOOTSvL6AT8UXdGcPm5Z9klCjX9Iso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZL4NtkkEtCRNsBi9WVZTPj9N2UNceRpYAicUeSPEUL+N1ckmZIRsAsVIhJrb3sjiB
	 DOnN9nOm+V9Xj/WPGS6wVS1iw2Cfly2SFyEqg704OB0LMtPgts9eqU2L2L5T36p2Ou
	 i5r3uKWyotPftab5gY04OkOBXc6TJ0LzszaSInyQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 233/359] KVM: s390: Fix dat_split_crste()
Date: Mon, 21 Dec 2026 16:52:13 +0100
Message-ID: <20261221155111.471338645@linuxfoundation.org>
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

commit 1e8d4225187a4798d0da90480329396df5b401a0 upstream.

A large region-3 entry (pud) might have stray bits where the segment
index is located, which is not a problem by itself, since hardware
ignores them.

The problem arises in dat_split_crste(), which assumes that there are
no stray bits. The stray bits were not cleared and could have ended up
overlapping the actual segment index of the split table.

Fix by clearing the segment index in dat_split_crste().

Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/dat.c |    1 +
 1 file changed, 1 insertion(+)

--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -328,6 +328,7 @@ static int dat_split_crste(struct kvm_s3
 		init = old;
 		init.h.tt--;
 		if (old.h.fc) {
+			init.val &= ~_SEGMENT_INDEX;
 			for (i = 0; i < _CRST_ENTRIES; i++)
 				table->crstes[i].val = init.val | i * HPAGE_SIZE;
 		} else {


