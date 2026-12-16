Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436007;
	b=GD/+nwhNL0XM/USQTn7za7t4o2+Wt9Gs8tpXgORDNFefePFDlBryk0ZYlopdBNaChEu9
	 LKo7SZYCxcYMBXmJalwROKouwgoJsUg2MFzJe5Ba5rB5xZf95IpZTn7gvHWUScSf3ejbQ
	 9JAaWW0/Lfvf2bt9TH8Vlo9SCREXh/dQM387oZqua9CKGVElIy6jy+7VxST1bWU+IBy2A
	 m8tVSVv364+zyIM4jgpie1czEZ6qbQudSo38hkVHDqzirTb+RhdVNXLpvfGMA9iLBK4Ky
	 i+OL61Yyfx2Ss24525ezR720yOy2XdNj5tCoL2Uttuox+yKpf89rEmdqGnOXEBxZTUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l/xLGVyr9Z+wA43UmP/IZZwmUY+j9sZ6TQJFnIs2l0s=;
	b=LqgtL5h8G4E/6Or2ZZCdrPHDvhVT9UhKuwsqb2pzzGbFZkAKDDDSuxb8y5b9cP1VqZKU
	 4Kahi43N3xsu45r0oF6D7qR9SljjLfOXtESHmGMtCDdlU1BmsHfAWHInzo8i2O7aPQWnm
	 5GiT3oXmU2gb0i4MBsYAiDP9GQ6p61Awg7rexn8cY2IF0aPbU20pnQgSSJ6dhVtUgVwnX
	 G6Y5gALO8tKpserSDREFptYNNo8n6cQ1kJ7FxX3ELQ4sqNquT+GzV/yOk77Rlyz4H28BB
	 uxFmJRa/IjOOFZ9NXRuVA1RQlCMYTOn0r0FT2HG4wVu9wCCu9pgr7UooN/JmZkHFmNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KqAVNTNL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F29606A320;
	Wed, 16 Dec 2026 15:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KqAVNTNL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54DE91F00936;
	Wed, 16 Dec 2026 15:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436006;
	bh=l/xLGVyr9Z+wA43UmP/IZZwmUY+j9sZ6TQJFnIs2l0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KqAVNTNLLSTytZsF64pYFNkCDFACYX4YS6uQeqlotH1uRDCILQQyzTJ5/PrrQD5lS
	 EYuhyP0+JO2rPiW25sCoM++ph8X9e7UZ5KxyaFf3Uu3QFO30oGd1+UB2P5O7MStTLV
	 adv8iP1NcyItY6ysoWRS5kB2SfU0/oxDYpIKtk8k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anand Moon <linux.amoon@gmail.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Alex Elder <elder@riscstar.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 0864/1124] i2c: spacemit: Avoid sleeping during bus reset in atomic context
Date: Wed, 16 Dec 2026 15:50:05 +0100
Message-ID: <20261216145404.482176789@linuxfoundation.org>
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

From: Anand Moon <linux.amoon@gmail.com>

commit e774ecc89d78033aec4934d8fc2c059155e78958 upstream.

The spacemit_i2c_conditionally_reset_bus() function uses usleep_range()
to wait after triggering a bus reset request. However, this function can
be invoked during atomic I2C transfers (such as power-off or restart
handlers running in atomic notifier chains), where sleeping is illegal.

Replace the sleep operation with the driver's internal helper,
spacemit_i2c_delay(), which conditionally uses udelay() when running in
an atomic context, avoiding "scheduling while atomic" bugs.

Fixes: 5dd75dac1b35 ("i2c: spacemit: introduce pio for k1")
Signed-off-by: Anand Moon <linux.amoon@gmail.com>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Alex Elder <elder@riscstar.com>
Cc: <stable@vger.kernel.org> # v7.1+
Reviewed-by: Alex Elder <elder@riscstar.com>
Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261118104935.1716-1-linux.amoon@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-k1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-k1.c b/drivers/i2c/busses/i2c-k1.c
index ff32876e24d3..f4b21d7efaaf 100644
--- a/drivers/i2c/busses/i2c-k1.c
+++ b/drivers/i2c/busses/i2c-k1.c
@@ -332,7 +332,7 @@ static void spacemit_i2c_conditionally_reset_bus(struct spacemit_i2c_dev *i2c)
 		writel(FIELD_PREP(SPACEMIT_RCR_FIELD_RST_CYC, 1),
 		       i2c->base + SPACEMIT_IRCR);
 		writel(SPACEMIT_CR_RSTREQ, i2c->base + SPACEMIT_ICR);
-		usleep_range(20, 30);
+		spacemit_i2c_delay(i2c, 20);
 	}
 
 	/* check sda again here */
-- 
2.56.1



