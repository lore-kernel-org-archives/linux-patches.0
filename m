Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910438;
	b=KpWXyHyV3Ulq0IXM/RTLRaqtSvWRhC0zuzeWleU2bIhXAzZygIZQN8qe+CGuBUXMTM8J
	 QUcTeSLiDwiovRYUjM23FLYId5S8P4BW3O0obzefzOCDIYk1KigjvQk9P0nkF8SIZDVTY
	 QMXjGfW+wsVCt/4/P1QyTXqJeKMzmMfC3PoGCKrbmQ6NVSSsRhNj5IK4eX/jdGXIEhAWU
	 Ez8ldHzM/5AtXOecrEZ+6upy0M+jUNrajg4nZPHeheMj6bF8LDWNJthjNUdiXaLX/R/aJ
	 RZ/mkIKivq+gm+F4/uQeXhhQdwzO29R0SYK5X4OowvJlsuWbx2ti9UgbIxepZ1GxJDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E8ZOC+/0g9KnSSnLN15zH1jFv2aam7mScavd8/tClSg=;
	b=q6e2XQyw8BNUQaQKlaK2gkXWR3FHhFHTv1k2+guy5XhZgxoPqt2Nf7n7qbh1hqrTgr5m
	 Nyn5AbSDSs/w2qfR+lvQw3WYywzrjR+w2bjSAuweP4CB5k+ybu2ezSDTxQ6SPri33kFdf
	 VZStu8/Ln1UbkqBnhWqwvRgIAaT9wSUpguMHdkSOYW7Qr/fmONioSaGyvFY7h9FYsw4Gl
	 OSD+VRnrl4aEBxccy/qSqPVv/ye/nx3OG/sY2LqzxVSijgjSCX1DIItsde/9KVxZqgRFc
	 RHE/CsLa8ZUe+Bwf2CVQPXlhbZhfD3h89URkNFelJq/HfCoNJDT+2fPn6A3EeAF3ssA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gyQxaJOX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B37D606A31A;
	Thu, 10 Dec 2026 13:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gyQxaJOX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2CB41F0092B;
	Thu, 10 Dec 2026 13:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910438;
	bh=E8ZOC+/0g9KnSSnLN15zH1jFv2aam7mScavd8/tClSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gyQxaJOXsI/+9tWf6CUuj824IwU+++FoSkpyZpCdyBruU/SF4BGs/u5oFcwqSQawd
	 WS56w4vF0ggX9xCjx4+HYzEfko54ytomhqOE7+4xPhSYriYhLpnzWWowC6S4bi+HMN
	 i3GAGT+RFHaFacwtXk7796sSX6s95VpLj6LMLzpY=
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
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 112/509] mm/migrate_device: fix ksmd oops on a migrated KSM page
Date: Thu, 10 Dec 2026 14:34:19 +0100
Message-ID: <20261210134026.343739586@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit 0f41c57aae7fb679e77e8a36f22acc34bc097fe8 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/migrate_device.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1202,6 +1202,11 @@ static void __migrate_device_pages(unsig
 
 		if (folio_is_device_private(newfolio) ||
 		    folio_is_device_coherent(newfolio)) {
+			/* KSM does not scan or track device pages. */
+			if (folio_test_ksm(folio)) {
+				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				goto next;
+			}
 			if (mapping) {
 				/*
 				 * For now only support anonymous memory migrating to


