Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551295;
	b=YTImVX4id/8nNVkMKPxbrxk+JhRV6Ie1MBPGGa/SwD0WMMAwNJczrf3fsATJhfSxtLtk
	 wSDTAi/WtDiRBJiUYtlx5dZORrHh6EBo55uKBOBLVLWsdnXXx/rQXzl4iMGRURa5tSyWH
	 +3nGfIdeHX8le2KFfC+RZ9C6GPUQn/sFXxZtRQsQho1XRa04UYcBIx6qYhtKsugLQE/AB
	 n9cJ8qQBK3tNTGjIsswrA3G18pnbfFcLDutYweX8yIY7hLmL8EOIhjbs/Hg60Yu7SR7Cv
	 CxuTBcBVoAOsiRxlsxnPA3GUt5m53hdcwdkwtFDjYodNl8CM+WgGOn8V9JjQuytPsHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551295;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BuwePiY14X4XnssYwuEo0+JI0KJwcLqeHtk9jlagQ+8=;
	b=o04cCQvIo/cZsb9u2vuwl+DzqfnwQCPAQRYgvEZuxGH8zDJj25o42j08BxY+2kCdMjSl
	 1M67FHdcY+WDvcKFTzPmGOvxZTvxIB/cwnKp6ltFlXfyKCC+BlqMq79o0imJ3s1cqJhCn
	 oUVbD01mxwFssPJdGlt9PF4qVp/2Y52dKisK6zHSgHtaCE5U/jgu1mDziLekPkf0jX486
	 PKGUAhl21UDf5pvwXS7LV5EK/jAAm4IXJYm7USxjE4CH9j+2N0wS/xg6hUsybLoJ2Cu/Q
	 XRGoR8Gcr/ZIvldPLV7XvXkMu/6QRkrSlXInPmY+o6h1W0L1rzzEdiWcxfmV3hWmzuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mUwYSB2i;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A41606A336;
	Thu, 17 Dec 2026 23:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A41606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mUwYSB2i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=BuwePiY14X4XnssYwuEo0+JI0KJwcLqeHtk9jlagQ+8=; b=mUwYSB2idHZ0teHblxlzKK/S9f
	1LI98SqFecGDd48wkl/xp009og45nA1RrkyKnLFe5U1Wokf3EeNr9dvYTtv2Qc4wF1/2hFo4fHw+y
	AMlgGnDpzE61zVz/L8dfx7srIxEwedv7BnpSuJD71k6VYEBn2qUBotIj9nFszWlq7rmZZ6PTHmE9p
	XAnDqW2dTzV8Jh88suUOE/W+DxBimPABF9fes8ZVdtj1T9GohPDjQk1+LSPUCntR2GAC+Ba8jnmEH
	KY57ipMk3T8XKbFdxq/MteenONbuFYT+PO7o1d27DaLFLoKpXIHlV+KhVV4EFujslG0C9/reoVT+b
	Z39Rqoww==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLCh-00000000m6H-2qVA;
	Thu, 17 Dec 2026 23:48:07 +0000
From: Randy Dunlap <rdunlap@infradead.org>
To: patches@lists.linux.dev
Cc: Randy Dunlap <rdunlap@infradead.org>,
	kernel test robot <lkp@intel.com>,
	Scott Mayhew <smayhew@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH] nfs/blocklayout: pnfs_unregister_blocklayout should not be __exit
Date: Thu, 17 Dec 2026 15:48:06 -0800
Message-ID: <20261217234806.1576515-1-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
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

Don't mark pnfs_unregister_blocklayout() in __exit text section since
it can be called from __init section code (nfs4blocklayout_init()).
This prevents build warnings:

WARNING: modpost: vmlinux: section mismatch in reference: nfs4blocklayout_init+0x3e (section: .init.text) -> pnfs_unregister_blocklayout (section: .exit.text)
`.exit.text' referenced in section `.init.literal' of fs/nfs/blocklayout/blocklayout.o: defined in discarded section `.exit.text' of fs/nfs/blocklayout/blocklayout.o
`.exit.text' referenced in section `.init.text' of fs/nfs/blocklayout/blocklayout.o: defined in discarded section `.exit.text' of fs/nfs/blocklayout/blocklayout.o

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261207171941.O8nx8vgR-lkp@intel.com/ # partial
Fixes: 65a83a613c46 ("nfs: split up block layout and SCSI layout support")
Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
---
P.S.: The stub functions pnfs_{un,}register_{scsi,block}layout could
be inline static...

Cc: Scott Mayhew <smayhew@redhat.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna.schumaker@hammerspace.com>
Cc: Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>
Cc: linux-nfs@vger.kernel.org

 fs/nfs/blocklayout/blocklayout.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- linux-next-20261216.orig/fs/nfs/blocklayout/blocklayout.c
+++ linux-next-20261216/fs/nfs/blocklayout/blocklayout.c
@@ -1005,7 +1005,7 @@ static int __init pnfs_register_blocklay
 	return 0;
 }
 
-static void __exit pnfs_unregister_blocklayout(void)
+static void pnfs_unregister_blocklayout(void)
 {
 	pnfs_unregister_layoutdriver(&blocklayout_type);
 	bl_cleanup_pipefs();
@@ -1018,7 +1018,7 @@ static int __init pnfs_register_blocklay
 	return 0;
 }
 
-static void __exit pnfs_unregister_blocklayout(void)
+static void pnfs_unregister_blocklayout(void)
 {
 }
 #endif /* CONFIG_PNFS_BLOCK_LAYOUT */
