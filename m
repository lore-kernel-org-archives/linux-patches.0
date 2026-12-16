Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438252;
	b=XbgzeBG3hRPW0uDkUjGH6NqlGnfAOJ5WlEgee/4MTPxGM8kUzchJrJHOaIg/FwXmkxpS
	 CHXoitfsovEJxnWzxHGHpO+nfPSEq2rAYFwpGv0daHuN//wcZ4rcsDfMI7eidLHOA4ND/
	 CaIwxuvxuxNtdf2Lpp6rrHcFaFCPpIdKjp0mUtVngzdLj4+loybPjUtCID2yInqkEBl6A
	 VT8jbhmMZFmhvEzEhxsAdM0PrvJNpc30XqRr/XvrAQJPoZoZic2O//Mmx7i2WbzHizPFw
	 JXS7l4mw4bciZ1ANCftwVuYm3u1R/4M2I7VEwMfYMN+7OwqEba0+I9VlS945/MlkDYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ajosR3wRD2pSNDPkmzPiWEcOmuvZeRjlTGEuWvi/TjM=;
	b=DDI03pfrbhzC7tt76+c9L/RGoMyaPjk4TUslMXTanaY9t6pMg++YP2dp4tgC0nY7+FWy
	 O8sqMdRc5efeeEm6U8iGHQOBaho4BP63+Z0mu1JJwWvt+BGC3yCvUTG4px01T+VdtftKV
	 fzzbCZ139FgRG0eqpJrSiMYioRDuXTh9ukxSMYeGkOEUEayC4zHGaPL5O3MyByvsHSTxa
	 Y7jZQq27rE0EIDk7cgyo/azwOqYSs03GXpcUX4/Jkt9/Zb1QBitdXou479eGvoRk1Pxv1
	 4Bv9+8ubE7YgA10v4qVnWW9fluiPEP3FI9XZc+Sg5RX5YFuHPdXo97i08ojsBAcjfEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vlpn1J4o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4855B606A31D;
	Wed, 16 Dec 2026 16:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vlpn1J4o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C771F01569;
	Wed, 16 Dec 2026 16:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438252;
	bh=ajosR3wRD2pSNDPkmzPiWEcOmuvZeRjlTGEuWvi/TjM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vlpn1J4o6aNbMaMyylWJemosMNC1fiBaueXNLaGVJcvDe6qG1BROnMx6GR4/YcD+n
	 fy+EERGGGanb94JgOh3OL88LUzOi6raQiy7FYrVDn/qDxGJCEEgFiPjXoqOU4UsIcM
	 FHWgahSDcHvVY/mKWTnSkVhJOVXr/tDT5mSXmAVQ=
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
Subject: [PATCH 6.18 277/986] cxl/region: Restore a targets position from its slot after sorting
Date: Wed, 16 Dec 2026 15:42:16 +0100
Message-ID: <20261216145335.995099561@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 7df6139f83ef2..e185ed5e1f804 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -1920,6 +1920,14 @@ static int cxl_region_sort_targets(struct cxl_region *cxlr)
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



