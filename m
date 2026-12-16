Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442932;
	b=yudwgtue/rGQ/HvZ73D392QEOE0v6djlClDUM/aRiz8iKcNIp36jD3JXpJk5OWsaJAkE
	 cAVfJi5BJxaHH2zzJTPCxlAWTYalV1tcl9xVmXetccNVRVtQsZAzqyFZ6bn5ZQ4sq7Rd4
	 AI6cjqJaGwXCSyrSYExv51yH4JslGt/neuxKQyOVlhPMu5chDyYv1uYL6YxqJISRA/7KS
	 +4pZTzfjFYpqT8lO2iefO/2zpxv7AcfuKij/4IcoSnBtvRiYK6Qf+iRqNjU1SWuuu4aG2
	 WWu7bltuJN/c6LrNpQoT73jsPzk/EkBwQ3jEA2ygtmJM/SspKiWWslaJSu1Uz0y/eIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EjVCWsINeVerFV+/6LoSvz4fwnmMyP75UHFWg6A/Z04=;
	b=f/CSio/8sxGHro1kKTfe+cBy9LHhDgw0rujaJlSAIcKDp8B7JMFjK4va6wCJ3vuCFP1N
	 JYzGB7XyAL3AoWPaiP17/HcD3MCS4hTPzrOHQrZvg8SLfNxKYrmF6vz5eO4xjl0qByE56
	 w6t7eJOHWTLZY/ckZ8BpWuoJFIgGYtAbB0GIso5W/3D2g9C34hEDE9fDYzBI/LihXvZEJ
	 c0dz/r44UU8gYKGxUfF9pHzqHROEIpIOAuFJoIKqQZA5RjRxa0+Eqyfuyv1FXD8JpAsEs
	 johAYUmNZJaYV262DbItj3Ie5Q5d2HsUaZ0+37Kv1H8IB0Uk2clkjvbUTFay20+vERw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g8DaCcLQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63483606A320;
	Wed, 16 Dec 2026 17:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g8DaCcLQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0FF1F00936;
	Wed, 16 Dec 2026 17:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442932;
	bh=EjVCWsINeVerFV+/6LoSvz4fwnmMyP75UHFWg6A/Z04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g8DaCcLQAwZTTqXYaqx6DzzWGjjwS/A5AX170ODVSjMv1Jg60QN/KoqcbVVfRzh8r
	 fVYKD8G/hbKGTQWg+VqjeZ0yf3DfrYC3EtoAslIyM/Hk1yyp8tDGmGxwfh60Rya76Q
	 KSJkgFx1z8T0+tTzDID8xqmyJSKlkk20e0Xn/dTc=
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
Subject: [PATCH 6.6 213/631] cxl/region: Restore a targets position from its slot after sorting
Date: Wed, 16 Dec 2026 15:46:29 +0100
Message-ID: <20261216145259.787882238@linuxfoundation.org>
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
index f93e5f03d60db..6effaf26bac6a 100644
--- a/drivers/cxl/core/region.c
+++ b/drivers/cxl/core/region.c
@@ -1755,6 +1755,14 @@ static int cxl_region_sort_targets(struct cxl_region *cxlr)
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



