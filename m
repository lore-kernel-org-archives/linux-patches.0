Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915530;
	b=efX9/0b4RmUIzNscC9Dp1RK0biidTc2DRnViiBpni9uqcfISH4AyLVLIMweyN6qgdqbq
	 i1fEoUXAqSaXBAGt1D4TVsrmon4Yg57cvLsbxulXXsLpKxH9lCi9H8zYzEGLxgjBZU7z3
	 1EKm5Woc55z2IWn56YrT9giywz/xRrIsVzaORrcbqzXjS0gOw7Z8w6GYQnbnuvt3GOnmK
	 SNthEePlWGQC9x0oeZ9f1rQmQ417qiXb9aOsUJB2Ly+k0ZIjHKGZKg/5lT+gogX8lbzDg
	 nvhiP8zOuhgAntUyCBvfMOlJ1THX4Y+6vFfAM+ynPxqY3j7oU2znfimnNq73PbTDlUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IyucM6sbwCLD317AszreAg0dM2pA4abta0OfNtjU7kI=;
	b=dGVrXHxyFEJr87n4obhlBYo4wdUkEco7gJ4I7/4J/BsmWdI7RGdWcF/Up2JnX04hgxiI
	 GN6/Fgw4An/q3wE4PIUyJaIWztprLP3qOog6vxZHH7Nlt2ooMNGzYDpnZOblC9oJ60yxu
	 x+UF7fSeLAYHfzSC1vfrkahP3CULpnHYVzBK6qjlXX+vKpnb+C9GQDdRYWtFJaChQn/kZ
	 9XdXGY0aTKNoOqbO4P/TR5ctsfDFR7Z5panSoeQ3Pw4KrP3qaak4QLkr4CIf3fNgdfi30
	 MAKP8fnrHbOwOEwtBSR0W4rYrjV9FYBDG3ryo5zzlb04+4/vIXLjT16DiYCIslwXA4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v4B0FiF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3146606A31D;
	Thu, 10 Dec 2026 15:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v4B0FiF1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305381F0092B;
	Thu, 10 Dec 2026 15:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915530;
	bh=IyucM6sbwCLD317AszreAg0dM2pA4abta0OfNtjU7kI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v4B0FiF1tlAL3Sjog9I0OPqcSWaNXk9uBmysXYA5rjhxD7/w4f+WEtOt2Sy9lhO2Y
	 XBH//CJTtovDaFzFriOym0qkoMW/x9oqU6BRO0CMbsyMfRB1S+xI8aOeosudwHMs5L
	 sRShKQM/ThkYDIDuwTh5Wx8Wp4KtJeZXXI9yF0NY=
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
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 059/502] mm/khugepaged: dont map folios that are not uptodate in MADV_COLLAPSE
Date: Thu, 10 Dec 2026 14:33:27 +0100
Message-ID: <20261210134024.732966554@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

[ Upstream commit 043a2260b96ffc13121a1dd65282e67eb2e1d8a8 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/khugepaged.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index a870ed3d6b98d..e2b7819ce36ed 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1518,6 +1518,12 @@ int collapse_pte_mapped_thp(struct mm_struct *mm, unsigned long addr,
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
-- 
2.53.0



