Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440901;
	b=pPO6IH3qzK5B1trfaLVE5OceRCbULR+aTiQXWG+cbPf+KsB6daIRf8wVvgf6SnDA375E
	 dlHRI+B1kxJ/7Z117Z1TQNA1YiPndXYITZxk3skKXWi8npPnmUkJ8Npn7rNVPc93KpY2j
	 D4EDxjWDNGzKhjz4B4gS1Kc0QKwYe8aDOdd1BzGYp7hNJnGpvECl9UAv621jgc/WL2Cf1
	 6H4VjoIZA5lZ61qpedJXXbd/3cqkwTLhWVH6K4s9Npotth1/xe+C/BN4WXzuvF+cy6DKF
	 ApNhyA8aYdIaqUtSSnr3Znd4lHXnR94+wiYzJX7/ZU2EtVDgL88+i37mdfr+mPs+HUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=igsPtWgxFwUNRKZUjZzllmE8tdazb3sYmNbvwqRK0VQ=;
	b=fqv+n3ybDaeGdoWO/dAWP0BVGyGSU3CYwGPXN2WnmjX9bm+LNUrQ29OH8FHp+nIKpbAP
	 lajNsxRyDJbRhwdxlJztI8G9N+CcXM+fABu9fj0xJYXg5yGARvd1dh4sPszpibXy+89f4
	 61aarEIEd7DpKp41J2zSckkjb5P1eRHpWyxFo9Ty0ir0BJpIFRMmIGQnpuOuO3C3Sr0+t
	 Ora099CdrZ9wAh/yAmgA0eF34zBxAmn0Mi6YxjCt3JZZ2Y6qm3PNZLmjXEKiPLm7X2L6C
	 fk9jtNjwVES+lShxMtAxhrZV0Mdq4fi/TC3U/5M5Erny8BKOsyTxkTtUcEzOcXCkYqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T3WX7Vo8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691AD606A324;
	Wed, 16 Dec 2026 17:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T3WX7Vo8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE941F00936;
	Wed, 16 Dec 2026 17:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440901;
	bh=igsPtWgxFwUNRKZUjZzllmE8tdazb3sYmNbvwqRK0VQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T3WX7Vo81Da0OmfZXKh0LEmY7OMhd6UqWOpXlNZvmnmYCibdcU5tuc9cmmSykk4Vd
	 L320BN7Nuw5k0E02nacdIOrfO0YgArPza9GuL67N9NG99sonF++zAuJz6Dc9RymGMk
	 D/qPluLR1vkg0wleJ8C61/Phk8hyB6qOjk6T0p+4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <james.clark@linaro.org>,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Andi Kleen <ak@linux.intel.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 234/747] perf hist: Fix branch_info index for sample weight
Date: Wed, 16 Dec 2026 15:45:04 +0100
Message-ID: <20261216145312.150382641@linuxfoundation.org>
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
index 694faf405e11c..e6c201479e369 100644
--- a/tools/perf/util/hist.c
+++ b/tools/perf/util/hist.c
@@ -960,7 +960,7 @@ iter_add_next_branch_entry(struct hist_entry_iter *iter, struct addr_location *a
 	 * and not events sampled. Thus we use a pseudo period of 1.
 	 */
 	sample->period = 1;
-	sample->weight = bi->flags.cycles ? bi->flags.cycles : 1;
+	sample->weight = bi[i].flags.cycles ? bi[i].flags.cycles : 1;
 
 	he = hists__add_entry(hists, al, iter->parent, &bi[i], NULL, NULL,
 			      sample, true);
-- 
2.53.0



