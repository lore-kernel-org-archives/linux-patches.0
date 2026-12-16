Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433189;
	b=AgNDo2jPIRaCu7SMHgfFYE6V8mttOfCgJNhg3EEr4kdNS7niGpXhvWMHDIS+phrHbBsc
	 m53dLyJSIq35Ruy6ILpYi6onsWaJMBN49O+PuXiKW/Wt4UcczIJU8hos4zaR6+y2qp+bY
	 BhrGGJf2IhuxZSOfLaEA9K9XPuaXvCwISsgEx/49rkpbPwrIZcpERG3jzS+MqLz0/M9FD
	 rwVRwDrbCFSvO98m1wXmRVsT1jq+7IxwudkkqDPjvH1GhaPbZAgapgH6UtMN6GykZiDmq
	 xJB7MuiyqwbVjSvpMSRRYO2PAw3gHKUeB9yGKvXUAwrQGTVPp7UUvB6i4Ya6fAiU0KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OcujyDbHFliV2iPcZMsp8eePv60n6tmE1FFhkgBeYqs=;
	b=YWM9I78QFhrNWbWuLe29os+COB/wzeMtATr7aTrqqqeVZuMcHnF79FyCDvvLeOQWH/L/
	 UKF7YampPPH7gqZmVHSnu64UmPJTZeD/XElWcw6Y0rX6ghX39VbudouEfV+oBM0eL9BfU
	 GykE47q5nBjZmyI1FxLlg3Rq7YIx3AZRHvGVn0EPnba0beeimJ47LBODfV8UGglfdGn4n
	 GEq44ZO9EygYQgOJ5oXVV2cXpLzyPKSfrHZvIPPLA/DaHzldlnzwamXxcJg289ZCaNKRq
	 QXlLmqTB0FEtPu1SHm2smCI57p6t8+j+2GKZ9wYTkDjckdzYo9mni+T4V/28trbzqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XOU+98x1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC22606A31D;
	Wed, 16 Dec 2026 14:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XOU+98x1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B4E1F00936;
	Wed, 16 Dec 2026 14:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433189;
	bh=OcujyDbHFliV2iPcZMsp8eePv60n6tmE1FFhkgBeYqs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XOU+98x1gMgp6CSvMHkj3e4u+1DJ0PoWzh5Z72wblhiLE4sEiO+5LIxw2diapWXZY
	 E6dChXXxoPEgpx/P7imVG5op7rDHEUQP26GhYlAXPtH1/+a5MqBSpqFPHxE5qKl8Nc
	 XMNL1s4Fp5uiByDLq4aKTt/869lQO8RictcZxm/c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artur Kowalski <arturkow2000@gmail.com>,
	Thierry Reding <treding@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0078/1124] soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file
Date: Wed, 16 Dec 2026 15:36:59 +0100
Message-ID: <20261216145344.596285707@linuxfoundation.org>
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

From: Artur Kowalski <arturkow2000@gmail.com>

[ Upstream commit c810a7d641c5daea788fd1e6e88cd9ca6d393006 ]

Commit b2a3e8200056 ("soc/tegra: pmc: Pass PMC context as debugfs data")
passes the PMC context as the debugfs file data, but powergate_show()
takes it from its second argument rather than from s->private.
Reading /sys/kernel/debug/powergate therefore crashes:

  Unable to handle kernel NULL pointer dereference at virtual address
  00000019 when read
  ...
  PC is at powergate_show+0x38/0xd4

Take the PMC context from s->private.

Fixes: b2a3e8200056 ("soc/tegra: pmc: Pass PMC context as debugfs data")
Signed-off-by: Artur Kowalski <arturkow2000@gmail.com>
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/tegra/pmc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/tegra/pmc.c b/drivers/soc/tegra/pmc.c
index ea4dfe1994bd5..56d47f0847ab7 100644
--- a/drivers/soc/tegra/pmc.c
+++ b/drivers/soc/tegra/pmc.c
@@ -1227,7 +1227,7 @@ static int tegra_pmc_grouper_power_off_handler(struct sys_off_data *data)
 
 static int powergate_show(struct seq_file *s, void *data)
 {
-	struct tegra_pmc *pmc = data;
+	struct tegra_pmc *pmc = s->private;
 	unsigned int i;
 	int status;
 
-- 
2.53.0



