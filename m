Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385343;
	b=dWE2ZMq2RhICTs0t7bKsBePMvLiREar8vVhM82HfvaGftn0AM520YO/JSStJgiQFzbfH
	 BuZmGdJkJfwaSTAHwbN4uiOGqozptIfsHQizJmhRZDBtaUGB6ZCJD9loeiAYlplntVMAs
	 N4y/EwfnxIUn8639QRPX/IjXQOoO/h3LGwOzS7V5KHUDeJITUKQ0houGgNRAKoY4Qt9D4
	 s0XpYHsRezxeoA3zUhVM04iWU6I9+2HaOs45T7ecOFSULd63LNyX9MV3H7uttcaYZPJ+i
	 0IkL41biYfb02M7e02XRrYgZ/o69xr50zvOUU0DoapXBl6owFkcP8EPO9YEX09wLuLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U3YcyuNk1nz+l/cifnJvtYwP3EyC81VbzEaUKUphCUg=;
	b=fgv3SiLzN2iZxxeGcvr96WPWqWK4k9fd8JW4ZDlTVi7VFhXhuXTyAKrg9Qc8kIxj2OCA
	 v7MDdlnN77TU+6C+fqmLnmZNllCyk5JDMh/mkt/lBEj+ul4LwWpQtZLckrG/g+NxoFf7f
	 dlOJqV+MZLbuxaNjm/BltHnOdv/6RDS56v9EcgV6IFUAR/RU9QnvNmF1/D9REvDJwOcJV
	 GkNRRmNHbH0BYA/DVoVseo5W65tWhfNcVPcE4MszoyMmcDBZ+ErV6BvrAqS2yTPgIrfE3
	 mcI33wbLq1Q/SVfIOmiPlWD8tncJF5CqqY76wadz7BuMOBVbrWvVco8/pjAEKTbkjIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vVDwrNoS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00577606A332;
	Fri,  4 Dec 2026 11:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vVDwrNoS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A251F000CE;
	Fri,  4 Dec 2026 11:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385342;
	bh=U3YcyuNk1nz+l/cifnJvtYwP3EyC81VbzEaUKUphCUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vVDwrNoSeVfNxWmzkA1mHWOY6DEopUnzltXOUfw6R7dktjPMEDn5mgNT/gRqozoQa
	 iBh9Ke659Z18AWCI84iyLYM2o6u4TGmZ1KOzJM+PFMstvVjVYqxCe4cgg5pvhzpS8H
	 auV8R1hVYLAYEvG7KRpv7qfqfTYkCWSOIzcCoRzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Subject: [PATCH 6.6 0500/1167] mm/mmzone: read the zoneref slot once in zonelist_zone()
Date: Fri,  4 Dec 2026 18:58:47 +0900
Message-ID: <20261204100715.088645170@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Gregory Price (Meta) <gourry@gourry.net>

commit 9c52ebe9c89d41c56fcb5d94efe9e539414175a9 upstream.

Memory hotplug rebuilds zonelists in place while allocations walk them,
so a zoneref slot can change between two loads of it.

zonelist_zone() loads the slot with a plain access.  The compiler may
load it again later instead of keeping the zone it already read, so a
caller can check one zone and then use another, or the NULL terminator.

Use READ_ONCE().  Callers that take a zone from a slot and keep using
it, such as get_page_from_freelist() with ac->preferred_zoneref, need
that single load.

Fixes: 11cd8638c37f ("mm, page_alloc: remove stop_machine from build_all_zonelists")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
Link: https://patch.msgid.link/20261101021340.2251928-6-gourry@gourry.net
Acked-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/mmzone.h |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1593,7 +1593,8 @@ extern struct zone *next_zone(struct zon
 
 static inline struct zone *zonelist_zone(struct zoneref *zoneref)
 {
-	return zoneref->zone;
+	/* Memory hotplug rewrites zonelists in place. */
+	return READ_ONCE(zoneref->zone);
 }
 
 static inline int zonelist_zone_idx(struct zoneref *zoneref)


