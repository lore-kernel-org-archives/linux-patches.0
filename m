Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382513;
	b=oEtOiAa/neyXiOQ0p58TuWrCxWXork4wPq0fDffS8wa+6IOxLOfiMGS1er7sQuBbTzz6
	 MWxbzTd+zjIhCylSsHdokAslJ4zOy1Ecn/9orv/N+2w/bothIu5l7n2a9my6jbUxO0cZz
	 WaZAsoFlszQsguokoPnlIv8I1DUj2blAdfNY+b8VvKlUWUKkwedKXVpnN9ChXbmziEial
	 E4Hgh2OCoIFydbPuFNZ37k5eDXROEnf+KcLhDBAf4VI/qCbYkqGklTYLlb/IHHHAD/wYU
	 wmtH4te+80Vi2iJX6qAyCTdDgkiwb0vVTLT0lDnTEV3L2GOSZ3GBPVYQPvJI42NxLTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2k9zvGZeracWdC/uSEK2o/Bq18m9K5GtnNwJ3fBsG+8=;
	b=z60S7dPkdlspjRFYyEulfQOvC3UtwN5624XsVz2H0eqtvLjOZxeC+BbpXWBxJWFta+zq
	 wB5igHa0ovBc/hP1/7VHvBzV6Z1COMV9KnxlgiVsoCUW1U4FQ/VZiYjj7gweHZFazZswo
	 mShLqAZoYEt2MSGLbBmhf0TSRn7mjFTokmUeM6KBFcsc0a0WbG4m+z4XFXLbjFbI2v1TY
	 pL2TZe7TfYuWRszu0JZ/BdkXSjvVDSlwuBA52p8aNsyznyT7N6Riei9Jy9JNkysegyddf
	 LrJx+BvKoFQERjpbcLV3tbGv7ZDb68eu8Bl7ysn0WTiHl59XsadxD8gDvGEFiBKg+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sWh/6YmO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7E3606A33D;
	Fri,  4 Dec 2026 11:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sWh/6YmO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77D9E1F00931;
	Fri,  4 Dec 2026 11:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382513;
	bh=2k9zvGZeracWdC/uSEK2o/Bq18m9K5GtnNwJ3fBsG+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sWh/6YmOk6m9Z9/jsCu+NXnOWwHjLOuP1Oj+LGA5ySf+ZGOBZuoOLgIrIkwfSXMyG
	 iEWoymXaP4wUo/NpMriwi2jWfaEswzU+84VjVMve+q1dP22R2xQrFIDH5XUx19Xq2V
	 UNkzq/gsdgseHd8BMNtclcuugsZJrvxi8ZhZsaIg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Zi Yan <ziy@nvidia.com>,
	Zach OKeefe <zokeefe@google.com>,
	SJ Park <sj@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 6.18 486/703] mm/khugepaged: dont map folios that are not uptodate in MADV_COLLAPSE
Date: Fri,  4 Dec 2026 19:06:25 +0900
Message-ID: <20261204100640.731318653@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

commit 043a2260b96ffc13121a1dd65282e67eb2e1d8a8 upstream.

madvise(MADV_COLLAPSE) can map PMD-sized pagecache folios that are not
uptodate. For example, shmem fallocate() can put such folios into the
page cache.

collapse_file() already refuses to proceed with folios that are not
uptodate. Let's just do the same in try_collapse_pte_mapped_thp() and skip
such folios, leaving handling to the page faults.

Note that collapse_file() effectively clears shmem folios through
shmem_get_folio(); let's keep this fix simple and simply let the page
fault path deal with that.

Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Acked-by: Hugh Dickins <hughd@google.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Zach O'Keefe <zokeefe@google.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Link: https://patch.msgid.link/20261105-set_huge_pmd_uptodate-v1-1-a78d8a1b7117@kernel.org
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/khugepaged.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1545,6 +1545,12 @@ int collapse_pte_mapped_thp(struct mm_st
 		goto drop_folio;
 	}
 
+	/* Leave any uninitialized folios to the page fault path. */
+	if (!folio_test_uptodate(folio)) {
+		result = SCAN_FAIL;
+		goto drop_folio;
+	}
+
 	result = find_pmd_or_thp_or_none(mm, haddr, &pmd);
 	switch (result) {
 	case SCAN_SUCCEED:


