Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435906;
	b=rB3pzNATTxx8l6vSCjdrbEudUjk1wFKxSkL99Q600M5gGMv9isfyy49R2h932e0I4I3v
	 ihuJOpU9VmtfbpKsFIA7iUvakah/xBCSTdIsdwdFuzPHQB/66uxc/Mjes/ivz1x2ghzh4
	 iImK1A0LdhEb9tbiVzwUCr+Bv0opEwGwrZrBzcMfMC+p9Jvb1eckitzoghe0F2c3XYNvU
	 Ic9M+DwiojVzr2lgwq5s/k3tva9rC8+3A5QZEDzmLXG1JnXaLJTrYDyQI1a4HgYnNSQFy
	 DhoOJo6axDVJ9DzJjP/joeUzCq2OeAkO2QlSfw/HP5TTZm3kQ0TzLYoPotl9Y+vM5NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7xdl3r6bGf1x64bf8YfyXUTf6KlN2FG9QBDhX47ZkyE=;
	b=COX+56ai4VGiLrc/cixK8rFSmBvQRnYN6ituiAAKw0H6jr3X5da4/D4a/M/nUG4Fx5Wo
	 ykf3vpiVVVjT/mLP98aYRv8Uby1Nr1BpQbE/4f+jxUt2DeeMEe6SOB748c2uZ13cUuPdc
	 4WUwTs2OnisqcLhcld40gCeGATakLkEZx4D1uAhzFXhVAn2LUUhGP3yXTEmnOzmVVj62D
	 XmWaSoFq/fGcChdNABapY4xOSOJarlypYNKzfK5WArSefIGEb0y83vbza5YL87HNINMF+
	 n6zvayJUFX2fZv7Y1oQn1uMgIMSQkXcviAxaS34NAJwyLvnXNv41J5yrfwW8+t30nQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dPmz59HV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58B8606A329;
	Wed, 16 Dec 2026 15:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dPmz59HV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150D51F00936;
	Wed, 16 Dec 2026 15:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435906;
	bh=7xdl3r6bGf1x64bf8YfyXUTf6KlN2FG9QBDhX47ZkyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dPmz59HVcCG5GeXn3Ac1KfOVcBA/6fjWrbbUI5/sSUcYSinfWXolgHZCbkYO+s+o2
	 X2e8VJjxR3WE0PITu6++FS/6doz71vyeNHZgiaf+hMou9ZZG0F+vblzIplflT5Su7Q
	 /6+NAgFazRQTdQ9z0kugep+6gFs8W9D+hOEqnvMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cong Nguyen <congnt264@gmail.com>,
	Andi Shyti <andi.shyti@linux.intel.com>
Subject: [PATCH 7.3 0859/1124] i2c: omap: do not deselect the mux-state twice in remove()
Date: Wed, 16 Dec 2026 15:50:00 +0100
Message-ID: <20261216145404.359925685@linuxfoundation.org>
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

From: Cong Nguyen <congnt264@gmail.com>

commit 02f579047f0fa46e0a03548e76f3621fd8925592 upstream.

omap_i2c_probe() gets the mux-state with
devm_mux_state_get_optional_selected(). The helper selects the mux and
deselects it again when the device is released.

omap_i2c_remove() also calls mux_state_deselect(), so the mux is
deselected twice for one select. Drop the call from remove().

This issue was found by auditing the driver with an LLM coding assistant.

Fixes: 43c00f2bcff7 ("i2c: omap: switch to new generic helper for getting selected mux-state")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
Cc: <stable@vger.kernel.org> # v7.1+
Signed-off-by: Andi Shyti <andi.shyti@linux.intel.com>
Link: https://patch.msgid.link/20261124092202.3766910-1-congnt264@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-omap.c |    3 ---
 1 file changed, 3 deletions(-)

--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1520,9 +1520,6 @@ static void omap_i2c_remove(struct platf
 
 	i2c_del_adapter(&omap->adapter);
 
-	if (omap->mux_state)
-		mux_state_deselect(omap->mux_state);
-
 	ret = pm_runtime_get_sync(&pdev->dev);
 	if (ret < 0)
 		dev_err(omap->dev, "Failed to resume hardware, skip disable\n");


