Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433507;
	b=SREVISE9rfRZLnSa5K+ryomUJCqjV3P49FxJYROom5LPlcrpnybo6tIHa+pBNaRB61JG
	 Md8+qhuLh7CrnQs62lvpz9vlLUx84JnC9Gd4J5PyNSL5fGWrqptOmbCuKuspX+Vxsqnh9
	 JtPJYsLAuI83jp+eFJ1xytlP4+4jnZz+3YjBDPcagw4KiPJqzQPymnanZpHV6Z0VXq6AM
	 8tAwhzS/9vWOXehyzA8JlFuUiwtHu/O2fzSp2tT7TGWMTEFOp4nxc+UXhU/Hg2ccVKEJW
	 c8pTURedSq7A3WUa/Tp/j1sT6cHdSMwdVKKpl9gv4lK2DcJhU5EWY2JEtNti7eSxBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EJVQGRyGd4PN8U22hjrRvz54dp+SOqDKgwCHcA6tExA=;
	b=V4xZ9/gZTDiCB8cVtlnaZdZd/KOkkfgQUWcW+NU+F04/XieBNDFaXr6/EAlRa8fp1dJS
	 lbt1Qa0kuQif9WQPYwetztQyFG72+MTdNdHWPn9hGPSp9d03mZ30CIHAlP+qkt5aYg1UX
	 BscbLD0loSCiWF5jQjAdxyugOam3lbPlBjJesM3Yj34u1oJ/xiE/+IT3vg+yhMBpCkNcf
	 FNXDTrbiHwwAKA0iPftK9K/NDZhCa+2oWj55iy9vh6JA1ivaF0koPNl63FDAMxzMJBjy6
	 VNa2AdFrTcW09G0jnuFhyC9S+D0foALKS6QeLPj/iRXq5nHjbr/GWcl6ilWrxBVcrdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UrkrJGLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6494B606A336;
	Wed, 16 Dec 2026 15:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UrkrJGLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2DC31F01566;
	Wed, 16 Dec 2026 15:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433507;
	bh=EJVQGRyGd4PN8U22hjrRvz54dp+SOqDKgwCHcA6tExA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UrkrJGLUZhmgTPn7N7dQ4QEuTKYLkXel2snoF0jowks8QP/qthvx4f+OuboEMCECr
	 I8OSn5FnGEI0NU2eE38fy7A36FJnAoBKN1JziFBQXBNQt9uYAd7JwLWqxphkDZ4Vdh
	 MjKcucBUv1goac6QAK1JY9mP3fRdSNqd6+/bVNl4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <james.clark@linaro.org>,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Andi Kleen <ak@linux.intel.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0228/1124] perf hist: Fix branch_info index for sample weight
Date: Wed, 16 Dec 2026 15:39:29 +0100
Message-ID: <20261216145348.216424510@linuxfoundation.org>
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
index 443694926f1a6..555e99e78a162 100644
--- a/tools/perf/util/hist.c
+++ b/tools/perf/util/hist.c
@@ -1053,7 +1053,7 @@ iter_add_next_branch_entry(struct hist_entry_iter *iter, struct addr_location *a
 	 * and not events sampled. Thus we use a pseudo period of 1.
 	 */
 	sample->period = 1;
-	sample->weight = bi->flags.cycles ? bi->flags.cycles : 1;
+	sample->weight = bi[i].flags.cycles ? bi[i].flags.cycles : 1;
 
 	he = hists__add_entry(hists, al, iter->parent, &bi[i], NULL, NULL,
 			      sample, true);
-- 
2.53.0



