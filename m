Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433752;
	b=CZn4ImRDHdd+SJsslTzsFf/Obirk8ZM8VDrmRl76kG+drMhuG4eRJolpIgGmTzPXFquz
	 n45f7yIe4OBhyIbdZYp7vsVhJYI/E3B9Ax000spIusRQO75nqtD+qoEVHMFwP8DwhBDSY
	 q44yvWN8ngnlb+kE2uF7rNRoxyUiflWJJ+utxzCs/KC2pyOfGd9Rcmh2N4yeHa0z8Cxwz
	 05aCbsDcDCNfcVkHZoc+lk+aFGNVLbJYHuGATYp1NeriWuUSz58tie5A62NjJ7sjiCTCE
	 PZbXToz15o8CUSIDP493xBkTkxaLxbY7aVrSfpiD1YpB9jCfqYd6sU2k+u/Nxz955fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433752;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+/59nAkNDMDO/QW30A/VGbNQ1kdZjRjt/mqBCkS7t0=;
	b=ZcXjbQ9N2ToXoxPfupvQWeavyAGjXd6ggeGtxE61GXYQorON08zatbCdDyl7xp7OsiiZ
	 3Izk5CBF416mHdlyxeznrorFWhr/CLiFC3U2kKE+swwrkduwTZb4UHTppclVl+bD7gh/j
	 QaRrSTSQQKnbV9yZ0BCECHq49/WgQLO7G+wjNgG4mbxivJddo9GqzK3460iZlbObbd+eV
	 KgaJMrUFGDnaqEwHWgJruqd4JlWA3CzNSduo0GalfugGk2p/3q6TeT2U7377jGuQA2hOD
	 dIngakLAzY/n2QWVo/poUPVE2ySUQuJQ55oyho+nRQHhTaqan2AmqFj3pTuzPjRG2AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OAbZ4JJu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3962F606A321;
	Wed, 16 Dec 2026 15:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OAbZ4JJu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0871F01562;
	Wed, 16 Dec 2026 15:09:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433751;
	bh=D+/59nAkNDMDO/QW30A/VGbNQ1kdZjRjt/mqBCkS7t0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OAbZ4JJuX4dJnKW2oEAQLv30QAIPPeQdpbpoK+pS+kyIrtU4ioGZebUlvN/LQqPQX
	 JM1mqTx3YDohrj/DSqU3EB7BOnKpYyq0IIWznhBFNuUPFsiyycVIGVkjw8uwwR0Ocu
	 +6LIVQWE7tRwEzDFQ5xgvnK2HtGCPuppyhVcw79U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Triet Hoang <triet.hoang.dev@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>,
	Igor Paunovic <royalnet026@gmail.com>
Subject: [PATCH 7.3 0315/1124] accel/rocket: Check allocations before use
Date: Wed, 16 Dec 2026 15:40:56 +0100
Message-ID: <20261216145350.340391086@linuxfoundation.org>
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

From: Triet Hoang <triet.hoang.dev@gmail.com>

[ Upstream commit d341ef030f3ceb8bf25e462b23c0b4addc5d7380 ]

Check the result of kmalloc_objs() in rocket_job_open() before using
the allocated buffer.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Triet Hoang <triet.hoang.dev@gmail.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # RK3588, functional, no fault injection
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
[tomeu: Rebased and fixed commit message prefix]
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20260818041505.1579320-1-triet.hoang.dev@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 46b5f02826704..796e988c5dbd3 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -538,6 +538,9 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
 	unsigned int core;
 	int ret;
 
+	if (!scheds)
+		return -ENOMEM;
+
 	for (core = 0; core < rdev->num_cores; core++)
 		scheds[core] = &rdev->cores[core].sched;
 
@@ -546,9 +549,9 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
 				    scheds,
 				    rdev->num_cores, NULL);
 	if (WARN_ON(ret))
-		return ret;
+		kfree(scheds);
 
-	return 0;
+	return ret;
 }
 
 void rocket_job_close(struct rocket_file_priv *rocket_priv)
-- 
2.53.0



