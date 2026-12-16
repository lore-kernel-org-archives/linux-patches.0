Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442444;
	b=TtoCgoDsN42G/O058XDuE8exyWQOSnEem3wRO/35ip92KC+uBYd/+WTGoYkDu8h1V/0x
	 ChzjFj96qzrAdQKrvgo/FttggT5N65kpkrqrFsRacoPzaeJS2gFN5tHdDCfeF9wAPD0Yr
	 FUbltJXOpoyCF5x/YL0RXzA67s7f/zNs7Q0CPH36lF8rHaOc1YJf+KtPF4kJ9e0a4N5ir
	 LLrrLEjkSFWuaWKScD+VetgqDAygGvAWBvioT6Gl6CYDDtuNd0TKR4AjRT/jsp1XsSSYq
	 NsfL5+KJM+LlZ0mC/L5q+Dx4llGTVsEOKCRhFuloXcYX3S8mwGPXHU++2N96gOXYsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=to0yPzreNcgvJ7+HepqLzITx0pguFuJEfuZXBDIPe+8=;
	b=ygsUrN58SP48B+/BMafPMyBiXkYQ4F09pIubVpGZl6e9y4thusGJ8GvmeP57uORl627w
	 QmFIdd3SdrNMQxoNT+TBPo+pwjK5K4lVmjJaDx65yED7Qvm7Kd5L18lrauucjN4UAStmO
	 oDQkdlCx/xKDLy05RqvUwOblcmwfQ1MzZDi1k1wt/ZUeZAOt+heWv1WQh1z70kYVBtcMB
	 i5O3bN+jtlQaQJiLxfZtFfPuwbZmuYk6M2n4vawF614CbMpJzM/n+JidTRkdh0C8vIj3d
	 Jne+sQUeRLFVFZbS6yaDrA2q47jvsJtdiOwknhucpOxHeZ7ER0UC5IOUiM09vVGUnPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVQBPgD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2C0606A324;
	Wed, 16 Dec 2026 17:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVQBPgD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721E61F01566;
	Wed, 16 Dec 2026 17:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442444;
	bh=to0yPzreNcgvJ7+HepqLzITx0pguFuJEfuZXBDIPe+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bVQBPgD4Up8WiMJdscMaAqFlWKGml4aHkzn0CgyASyID3Bw/Cj1l3WN9rkyjYTwKX
	 hV7tXWbA+r3X8+ak+Iv+OCqJBa9Zz8SL/AHZczjrTwijOZvJvqdfOzXBJU4dIRWHfI
	 mxv+c3wRwnqv9dP3WucYJhUgbMFURsTcze8c5Yyc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Balbir Singh <balbirs@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 011/631] mm/migrate_device: fix ksmd oops on a migrated KSM page
Date: Wed, 16 Dec 2026 15:43:07 +0100
Message-ID: <20261216145254.154050633@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 0f41c57aae7fb679e77e8a36f22acc34bc097fe8 ]

After a KSM page is migrated to device private memory, ksmd can oops,
and KSM then stops until reboot. A process that maps the page can also
loop in page faults when it next accesses the page.

The problem arises because KSM doesn't know not to try to look at device
private memory that does not exist in the direct map.

In addition, ksmd skips all device pages when it scans, so it drops its
rmap of a KSM page which was migrated to device private or device
coherent memory.

Disallow migrating a KSM page to either by explicitly testing for this
in __migrate_device_pages().

Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ ljs: tweak commit message, comment, also refuse device coherent ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-8-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Replaced folio_test_ksm(folio) with PageKsm(page) and goto next with continue. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/migrate_device.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 93c289d9c5b18..697846165cd31 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -731,6 +731,11 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 
 		if (is_device_private_page(newpage) ||
 		    is_device_coherent_page(newpage)) {
+			/* KSM does not scan or track device pages. */
+			if (PageKsm(page)) {
+				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				continue;
+			}
 			if (mapping) {
 				struct folio *folio;
 
-- 
2.53.0



