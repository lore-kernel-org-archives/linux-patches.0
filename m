Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438089;
	b=hGRLO8xwnst8Xl6cp8bBbUb7+fDeRphVyf2KPtyp5ORFS2zDqlQM/quin+ENIj0Ml1Mf
	 +v8DzURKOI55ITxgZKC4hDHyKqRR4pGXcy8+kDrVZ5MJ4skArphhnEQNVD9H19oneF6yP
	 x5hl8wCFHBq0qWh8ptfsJEYV7XUVtrE9vKV4BsHzVBAlMcY+gojzCez63Ob5L0WtTZlu2
	 D6jIM3Bxp1LRuQ+JgHrKq5po6qk+NQz5FCAbyT6/cWD05IbSWTf4fKhQzzgJmtAkTx+FA
	 6fTNAIS32PymHUL0ocfKsHoYN7QmayXyEvyvlZFJZwDRZhfxgcl9ngEInMu30cShhRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H0FUPATL8SkDQhKFC2k1b5Fx9gu/ryowAIty8vvk/8s=;
	b=MXffLheSCyPnmvHqZtyIBs8H58XWCdCWPkWnUWbKWw8Uozm7W+vNpMqDQUAA3vE+k5il
	 IEkUUfhOhwfXcNwcZs6Ky1C9OQzLOM2HuROisjAjWqbojKLJRniCs7mMQ4HRi/m9TiHvP
	 l/gamZBHCFPGKEJuMTCnlhsl9hllSkjunh+KL2Oiatp7Owsn+dqALb/ZAOYDLOmp7AVf1
	 Gz5u+3x44rCsQfRf4V1xHs86tsj6XePXGCCfAryOh/ByplCBAL46hY7ikg+woikX+NZD/
	 QFOCMdbQhe9VVrmlXss9GmgRDV/zugucOFcutNOJEZTOGpauYjKMPal0EUK3FoFCMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B5FjjyrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA36606A31D;
	Wed, 16 Dec 2026 16:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B5FjjyrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C114E1F00936;
	Wed, 16 Dec 2026 16:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438089;
	bh=H0FUPATL8SkDQhKFC2k1b5Fx9gu/ryowAIty8vvk/8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B5FjjyrNsxj6NNlJeZwIStESNYnzVrt5ems6JunbOOltdLgC8XDXubvaolLOd90Rd
	 q8bjRJkXywPWV1b1QBAJphDU3Xif0dMQV+0/lIgKFI5CTkhHUM61g7RNjEm2PJl5uF
	 5V6nHAldsYLQ8eIaVmvXEqmgBFWPCPvKMUhucC4M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <james.clark@linaro.org>,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Andi Kleen <ak@linux.intel.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 217/986] perf hist: Fix branch_info index for sample weight
Date: Wed, 16 Dec 2026 15:41:16 +0100
Message-ID: <20261216145334.664487759@linuxfoundation.org>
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
index bd894054021b6..4c5e4f574d2a8 100644
--- a/tools/perf/util/hist.c
+++ b/tools/perf/util/hist.c
@@ -1050,7 +1050,7 @@ iter_add_next_branch_entry(struct hist_entry_iter *iter, struct addr_location *a
 	 * and not events sampled. Thus we use a pseudo period of 1.
 	 */
 	sample->period = 1;
-	sample->weight = bi->flags.cycles ? bi->flags.cycles : 1;
+	sample->weight = bi[i].flags.cycles ? bi[i].flags.cycles : 1;
 
 	he = hists__add_entry(hists, al, iter->parent, &bi[i], NULL, NULL,
 			      sample, true);
-- 
2.53.0



