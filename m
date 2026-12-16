Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444615;
	b=q6rtcI6HqSiAdKFS38BYrpjSQ79nOyr/qufwYLOh6n0hRCJZkMjEPYciqT+zMV+XLwYP
	 yvIvlY0G4qWX41QeQO0uaK4Sl4irar854EdZ+6nAFkxQlEY0PAgnFMIYiQ+fo5uMN5YZb
	 JdV3Dj+YNsUen4TwaVc3NNgfjb2gFxTHg3NaZoyGQUvlxElwodIDvpFp5gssUfW/mgyAq
	 A/hwww0mKSkhPyVZY9glFDiNVgod2SjBqgJq7M2OalrsfTqOWI6y4FGZC1ykj+SVZU9HE
	 bOKXbQw/nxzVKmOpmV4oWeofv1WmzbPoYO3HSkZDRNmK5fYwqJvlV6pf+7JTfLWGezg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsHCdrdY+UrrXgUp60EWR/HqI/WDIkBvCzkHSNhbQlo=;
	b=BNzv+hec5a7iHoCA7FFCPs3tfp9u1CD6xQEBoDEbvlYDjTGJt4Pqh5SIwzVRsEyXZwSK
	 zG1NA9iW3DSKejDOjbgE/Z8me6/eyaJjxwSCT0J9df1iSBSojrSQx3GQxRZf+/5AAOJvV
	 d34IJbH/czdpr2NJIKxT+nWfit2hyNBc39VgGjDSmue/T0pn0fE6GfmUojzu1P0SzN2ZT
	 7z9ZKRLRvXvDn36xE4EXFH/kwoGBRE9X5y/oGZxQeLJ4rxoeDvTgXFK4oaMUn0B/G2ImZ
	 0Pr6IZ33hXgeZr+lwcwmloZr3f4mV8dE80FIh1AVB+4lQVvSWIghZEdZ8KAPmMLx33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJvwkCQI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33095606A33F;
	Wed, 16 Dec 2026 18:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJvwkCQI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80A651F00936;
	Wed, 16 Dec 2026 18:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444615;
	bh=IsHCdrdY+UrrXgUp60EWR/HqI/WDIkBvCzkHSNhbQlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WJvwkCQIsN5mQTVs4VQsibaL79KgUaN0sW9CHHpD5vuq0aHa4HnUJbGYt0v2dDmqE
	 0aVCamPx/RxR5R+xXf61j1MPV8xWxuS2EPsItMTkcVWMEEUNH88EJI9coDMAstpvnj
	 wspBQULjQxfJ1qkHteyerT5oZ8jFbzcPn6uhHbw0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <james.clark@linaro.org>,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Andi Kleen <ak@linux.intel.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 172/540] perf hist: Fix branch_info index for sample weight
Date: Wed, 16 Dec 2026 15:47:09 +0100
Message-ID: <20261216145250.916669072@linuxfoundation.org>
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

From: Gu Bin <gubin@cmss.chinamobile.com>

[ Upstream commit 0e263803702d7cdc182f3f9f81f721cdf7569664 ]

iter_add_next_branch_entry() is called once per branch and uses &bi[i]
for the hist entry, but reads the weight from bi->flags.cycles (i.e.
bi[0]) for every branch, so every entry is weighted with the first
branch's cycle count.  This is incorrect when the branch stack contains
more than one entry with different cycle counts, as the weight of each
hist entry fails to reflect the cycles of its own branch.

Use bi[i].flags.cycles, as the surrounding code already does.

Fixes: 0e332f033a8216fa ("perf tools: Add support for cycles, weight branch_info field")
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Gu Bin <gubin@cmss.chinamobile.com>
Cc: Andi Kleen <ak@linux.intel.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/util/hist.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/hist.c b/tools/perf/util/hist.c
index 2e7977a8ca559..550fabd05523a 100644
--- a/tools/perf/util/hist.c
+++ b/tools/perf/util/hist.c
@@ -952,7 +952,7 @@ iter_add_next_branch_entry(struct hist_entry_iter *iter, struct addr_location *a
 	 * and not events sampled. Thus we use a pseudo period of 1.
 	 */
 	sample->period = 1;
-	sample->weight = bi->flags.cycles ? bi->flags.cycles : 1;
+	sample->weight = bi[i].flags.cycles ? bi[i].flags.cycles : 1;
 
 	he = hists__add_entry(hists, al, iter->parent, &bi[i], NULL,
 			      sample, true);
-- 
2.53.0



