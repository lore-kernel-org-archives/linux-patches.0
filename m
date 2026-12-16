Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433684;
	b=YMsHRZ80ZziPYHUFVbQpI9jfz3pAHlK2dzFPvCLDYJhYUJOZ97QsLbj/SUkJwuqozjz0
	 pjMW41OhTZHpY9wIaDGcYLp05GtrVKolcaWNSZC8uv3rG9GYI/LRo1JmzIDqxzf5u91fB
	 5MUSmRDItVHdaC87jYy62APAh6WDZGN2mJMESGx4bLLdh/CDTrWAKkt2oG/GvEXSAJO4z
	 hvRcD6gnIU4UkyNTSP7ziq23m2I5iAUxKGCbNksNOf5oKMWd+kZr80O5HjfHCn8K0L+HD
	 bpjqI+vNqDVPk0mj53IE9A7KfTvfxRlXjEC716DNSyWKYs7lsrmdDwSNVo9Fq5Oq5hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zcciOhrEXlI1jjvZyvBsWCJBc3hum57ep3WnL7BMvcw=;
	b=O9aXeb+1wbQcmLV6yXZdr6BjXJ5Lf5GO3ghR87A7znk6H7xQvJvK7qVX1iZ0v6cL6ltp
	 Qq2+7Iq9bwmfsrltj2hY3aGXa5ZLWUe6mPcRRFI3nKV8yT/QXwE70TYj84FBUfTvFHDD1
	 2wtCvwaJl4ccGEAyQnl8uYaFwBHwq5O17gQ5d787PkjMFQeaAikwwyLkKbSpO++mDxVlP
	 WCTirQ4hsIjaCHwbx91O/MO0DZN32x3VAb5EXm8En/uGiuzDtiCsA6af5beXuC3ectQP3
	 JN+pf1vM19GtQVHPBCx5bl34ZQtnMbLUEi3ZVfGDx5XU1pyiLf8na2g1091+LRC4Vpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RrLtehQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB61606A324;
	Wed, 16 Dec 2026 15:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RrLtehQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39411F01562;
	Wed, 16 Dec 2026 15:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433684;
	bh=zcciOhrEXlI1jjvZyvBsWCJBc3hum57ep3WnL7BMvcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RrLtehQquKRhIWatFnhurnwZwaKk0zHYUOWSABuSMJsY+IH9lTEPGuoCMNHxfNGus
	 uurYCr541OAxvrh/5sGFmKLy3rodNkYdRV1mcO8pHZXmoB/bPYBSyLJ8fP+LX6bwB3
	 VUR75iSEKE1ZNMZZQCRQ6r1O04qann/bje+Z+KYs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alison Schofield <alison.schofield@intel.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Ben Cheatham <benjamin.cheatham@amd.com>,
	Li Ming <ming.li@zohomail.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0293/1124] cxl/region: Restore a targets position from its slot after sorting
Date: Wed, 16 Dec 2026 15:40:34 +0100
Message-ID: <20261216145349.780971613@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Davidlohr Bueso <dave@stgolabs.net>

[ Upstream commit 1731c729762b54e41965a822415dd35b91570b81 ]

Region auto-discovery records each arriving endpoint decoder in the
first free @targets slot and sets cxled->pos to that slot. Once every
member has arrived, cxl_region_sort_targets() calculates each one's
interleave position and sorts the array by it. The original version of
that function then restored cxled->pos from the member's slot in the
sorted array, so that follow-on code could rely on
p->targets[cxled->pos] naming the member, failed sort or not.

Commit 0cf36a85c140 ("cxl/region: Use cxl_calc_interleave_pos() for
auto-discovery") dropped that restore. cxled->pos now keeps whatever
cxl_calc_interleave_pos() returned, which on failure is a negative
errno. A member that could not be placed is left in a region it cannot
be detached from by position: deleting that region runs
__cxl_decoder_detach(), which finds pos < 0 and triggers:

  cxl region0: expected mem0:decoder3.0 at position -6
  WARNING: drivers/cxl/core/region.c:2314 at __cxl_decoder_detach+0x483/0x910

A decoder committed by firmware behind a switch whose own decoders
were not committed for the range is enough to get there

The same stale position is what commit cbda6a2c2bec ("cxl/region: Fix
out-of-bounds access in cxl_cancel_auto_attach()") had to work around
by walking the array instead of indexing it.

Restore cxled->pos from the member's slot after the sort.

Fixes: 0cf36a85c140 ("cxl/region: Use cxl_calc_interleave_pos() for auto-discovery")
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
Reviewed-by: Ben Cheatham <benjamin.cheatham@amd.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>
Link: https://patch.msgid.link/20261106233711.2654827-1-dave@stgolabs.net
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cxl/core/region.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/cxl/core/region.c b/drivers/cxl/core/region.c
index 9a5fd3da539d9..81436150e1f43 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -2044,6 +2044,14 @@ static int cxl_region_sort_targets(struct cxl_region *cxlr)
 	sort(p->targets, p->nr_targets, sizeof(p->targets[0]),
 	     cmp_interleave_pos, NULL);
 
+	/*
+	 * Restore cxled->pos from its ->targets[] slot so that follow-on
+	 * code paths can reliably do p->targets[cxled->pos] to
+	 * self-reference their entry, whether or not the sort succeeded.
+	 */
+	for (i = 0; i < p->nr_targets; i++)
+		p->targets[i]->pos = i;
+
 	dev_dbg(&cxlr->dev, "region sort %s\n", rc ? "failed" : "successful");
 	return rc;
 }
-- 
2.53.0



