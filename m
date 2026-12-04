Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381676;
	b=WjnAbryGetEKQd6a8ehvHQ4dRSdiTTU+8ICwLmDzRTSyiuULN17Ow3HMZLAqqVtd/dEp
	 rF7fIr2IB3CdesE3T8kAIDhmINWjMTeEaX/8s9IWxc17awcXLkuuh6RRClAO/UzuQdkX2
	 WQwnN61b9aVJva1Zgd2spCPFYD7gigaePnJTjjVuZ2Fl8J3QWTuirKIIMJR/ozXcmRS9y
	 s1UOKN5xTwhrJCp6SOeSEOrQHSIp1XEnRxouCVNgxq1fTX0z8p4M2Ygbcr553hVZLBrZP
	 6BYF1FVElE9H6aPE3spLzePA2F8YU7Bo0196p8ZIdmhbIVP62+vqpzieA0l7mD2+WqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FNjFavhke+WUOQZkka2AMYa+p78Gl/+8Hn7L4d+R2Nc=;
	b=QojAbPQ3uyQUVt+grGJvsvsfu6Glq6cYYTzOKrWCQmAHssSuMBnRfBsKkQjdpg8C28qO
	 2nJ50+becE9cnpldV1PSxXZRwyea4rMSyCjxXDQdEmP47tHj3msgpk1HS/pG6OvXOalcW
	 oY2YgJI2ztFXnTnRLReUmj+IDHK6oyrlNLwiSDSu8CPWeLOCYwzfSDjYX1BPZuQryP1gF
	 WXr/Q1yTsn3SE2/6CHuTXCiZF8PJMj0J7xt0f2nEJb9sMAu2NeaSuaRT8MzHOZ69p/f2r
	 I1p47qX44q1yi9Eup08oGN8qijMOyvh9b/gb1IL8m+9nddFw7MVKDUABmZEfZ5BFbZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uf5IZc5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6D0606A33C;
	Fri,  4 Dec 2026 10:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uf5IZc5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4121F00897;
	Fri,  4 Dec 2026 10:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381676;
	bh=FNjFavhke+WUOQZkka2AMYa+p78Gl/+8Hn7L4d+R2Nc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uf5IZc5gPbge7tkc/nkG9IgUIYUH8FzERB1bxWf4UK/B3nVkCIXkbPRq6wOAeW31K
	 7FXJUfLghJshTiuN0kkRG1ZlzpHPCkkLqrC1hBOWA/eBNtKD0rI98TvyIa/j71Kgfe
	 Zu2VbQfkLF9U7sfs1eVTb/F88GyT19jCFeCeAXkw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Selby Mashiki <mashikiselby@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 125/703] memory: tegra: fix device_node leak in tegra186_mc_probe_device()
Date: Fri,  4 Dec 2026 19:00:24 +0900
Message-ID: <20261204100631.125347830@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Selby Mashiki <mashikiselby@gmail.com>

[ Upstream commit 21250426a8469d3bc43c2f0c69ed5497ee9ff7d4 ]

tegra186_mc_probe_device() iterates over the "interconnects" phandles
using of_parse_phandle_with_args(), which increments the reference count
of args.np on each successful call, but never drops the reference with
of_node_put(args.np).

Call of_node_put(args.np) at the end of each loop iteration.

Fixes: fe3b082a6eb8 ("memory: tegra: Add SID override programming for MC clients")
Signed-off-by: Selby Mashiki <mashikiselby@gmail.com>
Link: https://patch.msgid.link/20261025190322.449324-1-mashikiselby@gmail.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/memory/tegra/tegra186.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/memory/tegra/tegra186.c b/drivers/memory/tegra/tegra186.c
index aee11457bf8e0..f8849e827978f 100644
--- a/drivers/memory/tegra/tegra186.c
+++ b/drivers/memory/tegra/tegra186.c
@@ -147,6 +147,7 @@ static int tegra186_mc_probe_device(struct tegra_mc *mc, struct device *dev)
 			}
 		}
 
+		of_node_put(args.np);
 		index++;
 	}
 #endif
-- 
2.53.0



