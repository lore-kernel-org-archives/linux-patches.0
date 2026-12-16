Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444456;
	b=3uXImbi+mKUy26A2auMi8t25ZNn5jOcdhZCf/L+ozj59rLfQzi+JZOk8E5ZL9jrYY8l1
	 bU13puXzQ6HBb3KJkEoQKWIzcXfR94vbpqk4mH0Mqfr7e6sub9yRKLvN/igixA2gx7kr1
	 ac5W3je8Ugm5l6tS8NgGSvZKD163gZB/OHIPg/De7mAtCY/7R+649k5hE2IoiG2FyNevG
	 3RhQ2mBy+PpeNNpiz/P3a7wbgFdYYoKP6hF1o53atdSdYGNC2cikle0pAk6l/t+1NffvV
	 YvW2SBnXEtWRq6zmvDoi3C6UvzlrvgRU2kwDvcOi2P0bmI9x1PZ/GTS5oulPbsxCfpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uCBrb6q3ZbHf8c/mKnZOyKw2sknMgcduVb+Vmljtz+A=;
	b=rivAOQxLxE33uLNsxv9WF9tim83vp/ZowIrMyGK3W3vETLaB2ZpfmFjFVV6ZMMQXT/5s
	 JnFzEnSDZ9lNTpDdQ7tVjsuYMOFdT9zzRlotL4z6cJfds6NYq/1A/BSeIuGqPVGLW0DI1
	 f9hB+I2S+Aqa7lEprmpel4cDTklQ1lGW5e+vrSW9TiRanWm8KwB7ZftmdxgHil77Kiq1h
	 4gKqyIG/bAGxziZ+D5mxZpYW9HoUeeMSqd6ws1tVMKxcb2bDgSjckwFmwNZOt7VYgKjHA
	 lemfCHFZiKjgONEVuR5crTEi17pdchH+VmsWda+svYNoW1zWSWWkV67B1lLv44MNsbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Xk/Gj1JD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A56606A68B;
	Wed, 16 Dec 2026 18:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xk/Gj1JD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD3891F00936;
	Wed, 16 Dec 2026 18:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444456;
	bh=uCBrb6q3ZbHf8c/mKnZOyKw2sknMgcduVb+Vmljtz+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xk/Gj1JDU2lyT8+dcNlsWiF4SWP6c4UtuWH/wXiWy9mY3OT3iN4Qeupar7ctvuP6M
	 VRiYK2e+jXB8OWjvfu0pnJapzq8eEmJd5JKokAm9sMFBpdyu8SVdmHHO/aNrjqXEJA
	 w0n+YF1c+P8GKGS/4n2IOI+Gb7EkuggSy5MnK/Rg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 114/540] i2c: sh_mobile: Disable runtime PM on probe failure
Date: Wed, 16 Dec 2026 15:46:11 +0100
Message-ID: <20261216145249.184451751@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

[ Upstream commit e8cd356c55387d0713f613c906e535fe7fcdda5e ]

sh_mobile_i2c_probe() calls pm_runtime_enable() before the hardware
setup and before i2c_add_numbered_adapter(). Both can fail, for example
the setup returns -EINVAL when the timing can't be met. These error paths
return without pm_runtime_disable(). This leaves runtime PM enabled
after the failed probe. If the device is probed again,
pm_runtime_enable() warns that it is unbalanced.

Call pm_runtime_disable() on both error paths, as remove() does.

Found with a static analysis tool and checked by hand.

Fixes: f1a3b994f9df ("i2c: Runtime PM for SuperH Mobile I2C")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/i2c/busses/i2c-sh_mobile.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 29330ee64c9c0..54e59a58fc761 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -920,8 +920,10 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	}
 
 	pm_runtime_put_sync(&dev->dev);
-	if (ret)
+	if (ret) {
+		pm_runtime_disable(&dev->dev);
 		return ret;
+	}
 
 	/* Init DMA */
 	sg_init_table(&pd->sg, 1);
@@ -948,6 +950,7 @@ static int sh_mobile_i2c_probe(struct platform_device *dev)
 	ret = i2c_add_numbered_adapter(adap);
 	if (ret < 0) {
 		sh_mobile_i2c_release_dma(pd);
+		pm_runtime_disable(&dev->dev);
 		return ret;
 	}
 
-- 
2.53.0



