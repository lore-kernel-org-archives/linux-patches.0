Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442856;
	b=M6YnBp1+ynVjb6Fw5T1zAZbNGBVmGKBjkKkLQ54mQrKWRvnH/Bd+kp7y3VhugClgh07/
	 d57CRIwzY9p9WcNzTaDZZVxaMmO//K0cI+pB33ZCkpPC0FiRhK59/ziWohXP8VKOGl4Mu
	 box8gjKyQDpEyX6TdIXJ/m4f8RT9d48t9wQohwS+AJxmfp8U3o8y3hUTEszT2h3Bz2z2X
	 pGgGFyh7TXHvCGQEFOi84apxoH2UKsvXQFupSJaZ9DYcZ7KyeOlRJSsPwroYFsQETF2I8
	 GjWpDSWySi6ZXaAJ1NkRwKjE8EjrFaQq2Ff361peviYU+wKdiy0kJTK/t+36z1Rm8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wb1TS4mlPJqEKO04F+3IJdVX88WlLCgRh6MnUG23rYM=;
	b=Zex9OCuSOkEySaXa9z6yaeIOH7R4HMXYEJfxpFlKxBYKxGFf/ur93kmhmGJ5OlwvbuVm
	 X9YhHm0CNFxpZup9KgqWTXVRNJvE6FSm/Bmq6n5+mZrOJTGY7TuZfV+10pLqrtVs0aie5
	 BIDipFzXxSnJGoxyM/arCWBNMnEQEhLzztJyXB+5YIjYrmbu5qH4Cr7W+ep2hoa7FaVal
	 GeFCQ9UH6Jfm4QOHTi0kxylk06csiTmOU28uZmGfQH9TtxCu0BJidnFUaGJj6wU5nQZ4Y
	 +kBWi6GVLybgtn2vNoX9Yos/R3ICpQRoEzOZxzcMH93azYUyjOljGOkT5EgR2RsLBTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ajogbrW2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FCF606A32D;
	Wed, 16 Dec 2026 17:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ajogbrW2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39E941F0156C;
	Wed, 16 Dec 2026 17:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442856;
	bh=wb1TS4mlPJqEKO04F+3IJdVX88WlLCgRh6MnUG23rYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ajogbrW2nUKt5sXhYHJuIJWkyYkQzPGhPgu5QafJcwKLQjkJ6TpQKS6XtXDORs6cW
	 EMBLaDDSmotv4CRPsrC5Iu/IlMMtfEW0+IpBSBqQPwDriWsnmkrFoeYxTI5HgAxRl1
	 aAPUH4VrwJjoffzmEFFrxjP1duSMvwQ5obHXCMB8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <james.clark@linaro.org>,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Andi Kleen <ak@linux.intel.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 185/631] perf hist: Fix branch_info index for sample weight
Date: Wed, 16 Dec 2026 15:46:01 +0100
Message-ID: <20261216145259.064361141@linuxfoundation.org>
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
index aa450cc2648aa..6170cf94ca52b 100644
--- a/tools/perf/util/hist.c
+++ b/tools/perf/util/hist.c
@@ -963,7 +963,7 @@ iter_add_next_branch_entry(struct hist_entry_iter *iter, struct addr_location *a
 	 * and not events sampled. Thus we use a pseudo period of 1.
 	 */
 	sample->period = 1;
-	sample->weight = bi->flags.cycles ? bi->flags.cycles : 1;
+	sample->weight = bi[i].flags.cycles ? bi[i].flags.cycles : 1;
 
 	he = hists__add_entry(hists, al, iter->parent, &bi[i], NULL, NULL,
 			      sample, true);
-- 
2.53.0



