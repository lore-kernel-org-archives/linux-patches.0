Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910430;
	b=Qbw6T9BCpiQ87u+bkCKlaCmVxitZpKHHH7TQAZTqtgo0QBQEAxe3/E9u9BPseKdYqgwv
	 J0EdiFLlHz65vxyiysRQDgg52vtQd1QTZeJGIMTL/jDQa3msem1+upPoe2DrmoZV86zG+
	 OPQfkiUvq1Lp/sm1BjVnFyASQG5z5y6+3Avpk3Rqxy5MrJdh8eNuw7YgSggVUOdQqMwFa
	 3m+frzfJPpk7/6yWxOzYNsZpnEX6j5zF/3VZvUSuyoY1rh0ZuZOQvEdPdCrGv5JPdhwvB
	 S0/XEwTtXOhP9uOZgkk7JuDUn2QOBlXAgT8FU60FAYhAMIYNSv7m9oigA2Wmho2tkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j+T57K5yn9KgZ/FdN30ycBqpaq9Ma7MnMIFh01CLG4k=;
	b=PSSsps8NFkTkElORaRgK6eY0LwQk73cpVg0LYByyGOql2zMc6Q4JYGMIiPVf8G+wTnjJ
	 pldT4jMtB4YdtFvBz+B01ayKJJ/MPnEuk22uIUMgk7lgB6hoUiR0KbBERldUe5rnh24+n
	 dgz283Op8zxVkS0hy8pKWVtnYGB6mXBY/phbRt6HCVQx8LjIyeS87GTMmtLwk+aVlBFPK
	 jSnn/c5OtNAupVBYSpDZSWYF62rHbivKNtBf3VuPEfaEheMJPLlEKztSeKpZKIsnbyORw
	 I/grocxFDqYhiNgyP7QbyJeuQgsR/m0tqvfl/r4h7O9bm19a1J7zAjfKb5GsnsF218A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZsD6QUcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119A4606A31A;
	Thu, 10 Dec 2026 13:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZsD6QUcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559F81F0092B;
	Thu, 10 Dec 2026 13:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910429;
	bh=j+T57K5yn9KgZ/FdN30ycBqpaq9Ma7MnMIFh01CLG4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZsD6QUcg1ZA/hDR9mA86aIIiJyTtnF2z/K1jtnDhfVfLGkO7+68gznBtMMDJ74d3I
	 GFDe0BodkKRdtaSYJcwkGJp6SMX/ScEfCrxI8BvX9vBgHI0RW77lfmjPdY06sMDOB3
	 yEUVsjw6ss6ReenDYJCdnU2ftLeS0ULTmOxjB9kM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Balbir Singh <balbirs@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 109/509] mm/migrate_device: allocate THP deferred split heads
Date: Thu, 10 Dec 2026 14:34:16 +0100
Message-ID: <20261210134026.263878048@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit e983389736f21f3818dc060a986582f13454442e upstream.

A THP that device migration maps into an empty PMD can end up on the wrong
deferred split list when it is later queued for a deferred split.

This occurs if the memcg has no heads yet (resulting in a warning if
CONFIG_DEBUG_VM is set), where deferred_split_folio() will then queue the
folio on the parent's list.

Once a later THP fault in the same memcg allocates the heads,
__folio_unqueue_deferred_split() and the split path resolve folio_memcg()
to the memcg's own, now existing, list and take its lock.  They then
list_del_init() a folio that is linked on the parent's list, racing with
anything holding the parent's lock, and both lists' nr_items counts go
wrong.

Resolve the issue by calling folio_memcg_alloc_deferred() after the charge
in migrate_vma_insert_huge_pmd_page() and falling back like a failed charge
if that fails, as __do_huge_pmd_anonymous_page() does.

This was originally discovered by code inspection.

Fixes: fafaeceb89a5 ("mm: switch deferred split shrinker to list_lru")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
[ ljs: tweak commit message, remove unnecessary comment ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-4-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/migrate_device.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -831,6 +831,13 @@ static int migrate_vma_insert_huge_pmd_p
 		goto abort;
 	}
 
+	if (folio_memcg_alloc_deferred(folio)) {
+		count_vm_event(THP_FAULT_FALLBACK);
+		count_mthp_stat(HPAGE_PMD_ORDER, MTHP_STAT_ANON_FAULT_FALLBACK);
+		ret = -ENOMEM;
+		goto abort;
+	}
+
 	__folio_mark_uptodate(folio);
 
 	pgtable = pte_alloc_one(vma->vm_mm);


