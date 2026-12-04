Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387628;
	b=YXP/9DXmonQrgjroFcE6YWqxmtPKzDTRNqwYa7/je80gDENPV//7agx35cpafjf7N0L+
	 rQIgI46IvWx1/JmbbQTCnKcKOgHZNrl6SetlKlZsZgoxGqMVIvYUSyHzNnwUwIObummFV
	 CjoNuXrEHqLsdsl267sqcqE7a44isF8dENnMhkAZxumfGGYPXSpeoFvq2r93LnaJxyLNu
	 fzkwyCxs3CnDq/Ubw9bKYUrA9qi4OHYYtnqLINmMt4vMJ0AwsbgqsZjpSGq3tqLj08yU+
	 uOWICoxwgkihht6HIUc15DwVzgXn5Ov5hGhnm/D+eFDqsnQBUw2dnjij3da9/dC/qHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gp+39TPH9E/nX9W4cXe2cTH0KVp0LGp/2ElRFjIrE1Y=;
	b=Ee7nodEhNSyouuVhJgPfntlCO7WPaj6pLJRFd+coBNyqHiIBNVgoyiwMnljWlytzh17C
	 CZUPzv1NR/DGLPLqhP939cd31sJDW0JohliZtEvnJ68g7D2L7BfqdrpX2KiwLGybQcfj7
	 v+LK47zCAZGouXoQTTZVLWDQJRP1xvxA1aCPJKtJBnLdIyepJznS9Y8zuZo0fl8VmJqhC
	 o7Qqk11zwSmL74rfE5TuDOlLO28nOQKNoGOYxmqgkg6cPXB2OK33S9rhgyPRNYZPbfn1j
	 ahkJhunYVFj7AgMDxfetmG+U3nCggnXPkgIrANRTmWnAOJFUOHT2JWHoQjLtIEC5K9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uQFeE5zW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EAF606A322;
	Fri,  4 Dec 2026 12:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uQFeE5zW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE5731F000C2;
	Fri,  4 Dec 2026 12:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387628;
	bh=Gp+39TPH9E/nX9W4cXe2cTH0KVp0LGp/2ElRFjIrE1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uQFeE5zWakfydAlAScee+xqs5k258uq7taOErOMPeksQHgqRl9yFxCn1CWL9i+Diq
	 jSeUyyImW69qd4Jyg369pQ9HC1A/8y53FNgxAQtV+jqIPg+x7MVaB8IrTUbs8P161H
	 y8O+qeiQ8iH/a5jXxy/Ml8wY0b7S2xRsZbc8xZuo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Brian Masney <bmasney@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0274/1059] clk: s2mps11: Propagate OF provider registration failures
Date: Fri,  4 Dec 2026 18:56:45 +0900
Message-ID: <20261204100651.368766182@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

[ Upstream commit 276741aac3b56ba50bef59715ba18ba3f0b953a2 ]

s2mps11_clk_probe() ignores of_clk_add_hw_provider() failures, stores
driver data and returns success even though DT consumers cannot acquire the
registered clocks.

Return the provider error through the existing lookup cleanup path. Skip
empty lookup slots while unwinding because S2MPS14 omits its CP clock.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: b228fad50c00 ("clk: s2mps11: Migrate to clk_hw based OF and registration APIs")
Assisted-by: LLM
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/clk/clk-s2mps11.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk-s2mps11.c b/drivers/clk/clk-s2mps11.c
index d89bd36529b45..5ba037fbc5480 100644
--- a/drivers/clk/clk-s2mps11.c
+++ b/drivers/clk/clk-s2mps11.c
@@ -188,8 +188,10 @@ static int s2mps11_clk_probe(struct platform_device *pdev)
 		clk_data->hws[i] = &s2mps11_clks[i].hw;
 	}
 
-	of_clk_add_hw_provider(s2mps11_clks->clk_np, of_clk_hw_onecell_get,
-			       clk_data);
+	ret = of_clk_add_hw_provider(s2mps11_clks->clk_np,
+				     of_clk_hw_onecell_get, clk_data);
+	if (ret)
+		goto err_reg;
 
 	platform_set_drvdata(pdev, s2mps11_clks);
 
@@ -197,8 +199,10 @@ static int s2mps11_clk_probe(struct platform_device *pdev)
 
 err_reg:
 	of_node_put(s2mps11_clks[0].clk_np);
-	while (--i >= 0)
-		clkdev_drop(s2mps11_clks[i].lookup);
+	while (--i >= 0) {
+		if (s2mps11_clks[i].lookup)
+			clkdev_drop(s2mps11_clks[i].lookup);
+	}
 
 	return ret;
 }
-- 
2.53.0



