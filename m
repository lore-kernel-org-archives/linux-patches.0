Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916910;
	b=Snx7HopW5go2dvA6rWl/L6NhmCiDIvJH+bdLzMzbCNcVb5ku7WgIMNXbmV+2VyXdb6AA
	 3BC3OjcraXI7EVZZW6Opse9Om53waKjVSHUMve5h5FNefXNW/psbHSGjPIPF7fDkZY+Rs
	 tEyhbMJPogGnLPwhRPIiRFqmOgrPGOmTHdTjXF8NqQXja3ATjq3wEChhhVzwh+xybexHy
	 IOn8FM02bFG1ZrWMiPvEx6b+ZMsKLbnhZRdjlrN7Maam9D92I3AbWQNCQNLARxMC0HnAg
	 89cGVLf3+7a6cDbnwoXIkQFwS/Id0V4ScdzdfU9jgenKSJuRd7MDsaQTQGtZi1zd2AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j1DS5j3J+C09Ca/+WGOaMa0qUNqPNW1y9SEJRAWsqMY=;
	b=T4oy3WI41Suwj8rj8fMo5c/C9gcEgpwxKHuB96DBjbkV5Pvo2AgpVO+OIRy/EMKvLE9z
	 DT92wv34hQuwFzhicdjrnPJyPdByT8mq70GsjZWyzIZrOFWCVCWjNM1HM4PvAkGr1gkW3
	 ntqW+/7LXC1EFjHneFcPUK5i9boAD/lNAbGFthGxwUlbxK9MYeMZm04b9QbBhqe5NiNlC
	 OpGlzpN8KoazTCR+MbKcj8y9PxG1EycF2IUfQnmm0kqLjuZ85lwkBc+P9Xbb7lwsh7j6N
	 Y/KXP+swG964rWxBG7tKHETTR6LcmLyQDjAlKp1FGYUKQ9osy8WnAG+z0bHy+lesm4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WnujkL3Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9C2606A685;
	Thu, 10 Dec 2026 15:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WnujkL3Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119E21F00ADD;
	Thu, 10 Dec 2026 15:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916910;
	bh=j1DS5j3J+C09Ca/+WGOaMa0qUNqPNW1y9SEJRAWsqMY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WnujkL3YuiK17J/QQpWy8CwdFO5Yf4S998XdHC0NwVgeNR2WsLB36UxDD7d6JNBOb
	 qgVSL1yDmWydS6Vi88G/usvesO50rISKobaPf1iudaqWDnmkLZQIt7O+v8awEHHctn
	 0a6UUUqYWDBdmpc0XVRFRKd8VkoMET6efS4zm7CU=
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
Subject: [PATCH 6.1 043/443] mm/khugepaged: dont map folios that are not uptodate in MADV_COLLAPSE
Date: Thu, 10 Dec 2026 14:34:06 +0100
Message-ID: <20261210134020.963462048@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: added the PageUptodate(hpage) check to the older page-based collapse_pte_mapped_thp(), jumping to drop_hpage, instead of folio_test_uptodate(folio) and drop_folio. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/khugepaged.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 81a5665377ced..69421c9d72d26 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1507,6 +1507,12 @@ int collapse_pte_mapped_thp(struct mm_struct *mm, unsigned long addr,
 		goto drop_hpage;
 	}
 
+	/* Leave any uninitialized folios to the page fault path. */
+	if (!PageUptodate(hpage)) {
+		result = SCAN_FAIL;
+		goto drop_hpage;
+	}
+
 	switch (result) {
 	case SCAN_SUCCEED:
 		break;
-- 
2.53.0



