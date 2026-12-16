Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438319;
	b=HSmfIWOtHNQIy6tGWf9COTn6UITV2dm7BIx5VeW/Yu7XNTFrqbbTzb/BI6om7Ekwhydi
	 N8gN8d7J6PYYai0akK1wG6Fx5V+t3yyDhm535uxGNamWyCLTvyj3Ud5eyrlxC6aY3h/1b
	 Cvv5C7tEb1xXMU21vsgijecZyfPHG6eXLzdvLK6R5YpXbzmxuwISF0qtmfUQ5kATvu0fp
	 RI1nFx1ELk8pVDGXcfhLtPx3YC6ypJqCXaz9IKtS7GTRhyytQoDZHQRjxhrBMCSbCBS9p
	 Zemj2xSeeTN7vutzrRb1JLvdGzhCRdARldx0nPi1dJHvKs8XiI3JbwgLvQtTaE18H3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gWJ+6YPl1WL1pngNaXBS2ZtHmCkp7eA6ZUzOi6yN7B4=;
	b=5XQ6BEqZN2cpiqM5xGmcUW3fg2tLclHAhBvsVGUm/ojwYQpRHSnPppK7zkx8ijL8ROiH
	 InQH1n1OdSdBzEI40JHcZFXz75otv4oqtg5dzBHN6vvAtqTLZgF4yDOzkL4roYpNnKrN4
	 cF4JmRRadcJPcJoUbkRbnaw8nMzc+9MgG2WhVFmqY8WGg9GF+hSIeQlZd/rn/pHdEn6QE
	 G95Kl38DcJO1QP9L7sfegSfVm4H7vGvOXk3M9LmI+JOS9htpXlk8PzCfFa9nSTcAnFZii
	 UT8kV2tvMGf8bp+RvTl11gU3+4a4G+bEBMJjHXUR6KG5xDiPjMLAgSA19pwMXyikrhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nqSSMzyQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84989606A320;
	Wed, 16 Dec 2026 16:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nqSSMzyQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95E651F00936;
	Wed, 16 Dec 2026 16:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438319;
	bh=gWJ+6YPl1WL1pngNaXBS2ZtHmCkp7eA6ZUzOi6yN7B4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nqSSMzyQGQYkZc8Yo3GPYqpoOOHTFYgNUaBvCYTXa9Zzrv5wYvzjEvfrq11OLa7UL
	 F5UoGgOUiKXb+o5qFmrCBL1SrTaNMzn5O3CpASB5aFbCTLL4aYtZPTZbVXdhv9STuA
	 4JVWArc1DoXMIPv8b4iIlkga7agQnDJJigqRt1lE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Triet Hoang <triet.hoang.dev@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>,
	Igor Paunovic <royalnet026@gmail.com>
Subject: [PATCH 6.18 299/986] accel/rocket: Check allocations before use
Date: Wed, 16 Dec 2026 15:42:38 +0100
Message-ID: <20261216145336.484961013@linuxfoundation.org>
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
index f0ea29586ea7f..31caec1a23a77 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -539,6 +539,9 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
 	unsigned int core;
 	int ret;
 
+	if (!scheds)
+		return -ENOMEM;
+
 	for (core = 0; core < rdev->num_cores; core++)
 		scheds[core] = &rdev->cores[core].sched;
 
@@ -547,9 +550,9 @@ int rocket_job_open(struct rocket_file_priv *rocket_priv)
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



