Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440291;
	b=Pb6rjhhEQinac65Qt5tKEY0xonHt+1+MdZW0YKmOHfTtZG9Pxy1ckW0xefeu33hPM/I+
	 lRCI1hbIW+gSzk4BdIhZos1JIDrnYwLOUkUA3F3WbOIO5EuGwFYfsfO7FnHk0khqcaXPz
	 mlOOE9gMWRf3y5Uj/8GYHNb69K3KFgyv2F+ZemGcD20Nl6IH9sY1JFnnuNT+xHpa4njjt
	 +g6TmQ4m9b2AFhid+YtU1vyTEGx8r3zTtJPc34tNJDLNSSbhBAoBxpTuYAns1UeEqTDRY
	 OCif6BId7g0sLoP/p0w0udTLcSrpw7KnGMdZY6EN78/e9M4LyqsLdoRAYXR2TPPnDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=So6dgEkvVw+A6RgcplXXJRX8x5eJuiazuzwpgEage7o=;
	b=GSTuM6wmv0U0udIBUhQ006C32RCRHxxavkFXa1OlZqYSKjBnsGPb4MI6M5uSyUCa5LTU
	 qgVU2WicIoMLXyYnn70QpFIEHQOAk3Nb8DbyljBZFWsi6D/5g/t+ElkeXxJSvS4tms5vs
	 0DwfvnA2gSskF9moICmj4iULts8jC5gV9rx6dUUNIC/weEP+U31mB+9YpzhZNJjNsNSMQ
	 XYnrGkf/WHj9gh/GCdnF+DzAYDN6SuOtXGS4IIQenPfGFEfPaSdVBpnQ39/Q00fXSDhDe
	 ZJ6CSaGpAJmz8o0MgFZYZ1Oebz/XDsgRWXRKbTUhjLXYckpAi+RKEOSMKdJ8ncc7NQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="vqtKgF/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A01606A320;
	Wed, 16 Dec 2026 16:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vqtKgF/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58B481F00936;
	Wed, 16 Dec 2026 16:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440290;
	bh=So6dgEkvVw+A6RgcplXXJRX8x5eJuiazuzwpgEage7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vqtKgF/nfcxxCaiJcekjt2uiUuwFXHHJud/8vBVk7lEMFBD3L4yxM8EnhthDcsr6r
	 0cmr4/wb/yZ4CL6EeBEEOYa7IDt71+Prk9+MaJ5Als/XW05JxRbXQUHrukWB+U+oGq
	 FIAF2otJT2Ob/9KiW5ZvbLtfYHn/6pD7yA5n2g9U=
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
Subject: [PATCH 6.12 009/747] mm/migrate_device: fix ksmd oops on a migrated KSM page
Date: Wed, 16 Dec 2026 15:41:19 +0100
Message-ID: <20261216145305.771612894@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced goto next with continue because the loop advances one page per iteration. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/migrate_device.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index ab47aa593a8a3..47c8d0b79534b 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -736,6 +736,11 @@ static void __migrate_device_pages(unsigned long *src_pfns,
 
 		if (folio_is_device_private(newfolio) ||
 		    folio_is_device_coherent(newfolio)) {
+			/* KSM does not scan or track device pages. */
+			if (folio_test_ksm(folio)) {
+				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
+				continue;
+			}
 			if (mapping) {
 				/*
 				 * For now only support anonymous memory migrating to
-- 
2.53.0



