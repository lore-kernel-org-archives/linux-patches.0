Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444156;
	b=vNUfjAn2DCePRe8Xk3Lmi2VSoN3HyIoXa5h+j23+2IiVRjiZyPCC/X+u1WRxiIHpWqkt
	 n4RPx/fC3/OusXZgrGTYzzpn1DpFh/oHlgtDEj4NMkGGdZvCbaW9R1MhWyTCcRpFUx67d
	 1cgBLs9nGk62YkmlVWq6MM+ysDEoJZIfJrr1x8doV9D0AwWrAzSCB0Nha8iDBrzmg0p5X
	 Jqy9/7bC0MsXYDYYN7iTCORnXmrY7N2nL3qt6CF0q/SrBZyx5VfEL6CJ2x8/0wl7ZS59c
	 opq85U+n7xIfTyOhsyDgJhJVxFLikirj/83V97DNutmHGVfM+Opy91AxF4H7290dYrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RGKcJLOU3mk2x8K/Aol5b/hWmC5Ay+fbKuTL2xdOxzk=;
	b=KuGBDwzUMGmmgbFiiRTbkMWi8nNXTZTQlQU3cTAgqzVwOSB6/CZ9wVrqzcxwEUyIy9HC
	 wbllMzu9g1mLMjyIBQ6a3zFLJ0hNN+lIKqRRn+GLs5Bg1qfBSehYtSH9lAXOs/yR9pmzM
	 YCbDKh9XaB0GrJb3mBWBk7KtlQNDEQppM2TfCfb4Jd2aTeipDbMqCoJt769Us+t3o7Tm0
	 KvwMxM839qOXL6BN4k37XsvBbXiRc5wFQ5RXu2WouyeuqvMD5t8v/DfgrbCyMux+Q9/DD
	 VACKfZUCZ2TD4CRX5Mv83LxeQvlAi5aLOR3erRhjERIezi4b5wfIgtPA2x5m3qbRWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wHfY/ZKH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C77606A320;
	Wed, 16 Dec 2026 18:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wHfY/ZKH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89EB71F00936;
	Wed, 16 Dec 2026 18:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444156;
	bh=RGKcJLOU3mk2x8K/Aol5b/hWmC5Ay+fbKuTL2xdOxzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wHfY/ZKHMm/8qmTj0FVb7yAug7L1aLzwECLRwlEOJ9xIqzcVupkc99gWe1mxRb+cd
	 hCcvCc1ecNnqDbG5OpK1l2YR7of6H14jGqzVCQb5oWIux8Yutq9J4r+whv2ym7xRF6
	 MtqAaFz+sYitAIhz6xmQml9N7hLzGmhr+5/mOT6I=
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
Subject: [PATCH 6.1 013/540] mm/migrate_device: fix ksmd oops on a migrated KSM page
Date: Wed, 16 Dec 2026 15:44:30 +0100
Message-ID: <20261216145246.581929671@linuxfoundation.org>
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
[ sashal: Adapted the KSM check to the per-page loop by replacing folio_test_ksm(folio) with PageKsm(page) and goto next with continue. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/migrate_device.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index 37c817399fdff..bc06dd861eb19 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -753,6 +753,11 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 
 		if (is_device_private_page(newpage) ||
 		    is_device_coherent_page(newpage)) {
+			/* KSM does not scan or track device pages. */
+			if (PageKsm(page)) {
+				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				continue;
+			}
 			/*
 			 * For now only support anonymous memory migrating to
 			 * device private or coherent memory.
-- 
2.53.0



