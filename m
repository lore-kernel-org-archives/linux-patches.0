Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385977;
	b=DxddINsp1pqwHho5IVOZwvnHKXkqod0R1str6x4aRP/8CgZuBqJsIwocR0uehHSYXFCz
	 i4JQGUpNqwPf49Zw2UOc/4xWPCuIGeja1o02qCkrn1LxC7P8vEeiz6C4LHld5R47XcHyT
	 sdxhaB1HcRIZ0eqAlvpO3XIXWqd/nR1Sce4gDvQbCJ8Q9mDW2zMlW698aZ/R0TBqgaWNC
	 eysGS2YQ3Tn1ytkuzcg0T6OqrimszTm5HZaBUJPK5ZEkd35EktwTm8YnKaoeO60CNl9aF
	 GozYuSxCfoBeMm1JhTy/nx4f65kyRLbzAdD7k4Khf2DMGBx04/TK6Ph69t6dZUlXVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cj82UOFZTsKdpRRj3WtLNkj6uVnQDkBAAPKzQJg2MFA=;
	b=xCnoWkm0YKMgGMo0JH0Ifmdn9cc2xoCBUICvVZ6zKEDKzGxS2mdkx+WexnzQJE+GG3oi
	 tW4KPouFVBjeR3PjUBxwKqNT2VYjxiNjpwVv7IaxVvEKaYRpvNM7DgQPTXUDJIq4FTyaq
	 bfMO9fteYBB3B++7/7S4Der4g7pZkQYgE9xCnrce273LQdLWAezjld2LY0ME9bndiHf5N
	 Ze1gRopcPrAxker/bzqHiGXsaJRCVbm3nbfnOhyqfpX8RFNY+RJgMPqPBQkv9dTQZQJSn
	 391UG7gw1T1seUXNG5gprjb1xa3rqooJHjOHXFOOVz0mQEnwdIc6X/di0ja/1EvW5JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="tD/wbtLU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EF8606A32D;
	Fri,  4 Dec 2026 12:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tD/wbtLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67F71F000CE;
	Fri,  4 Dec 2026 12:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385977;
	bh=Cj82UOFZTsKdpRRj3WtLNkj6uVnQDkBAAPKzQJg2MFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tD/wbtLUepHrhK6Ob2LhAdObWHdqPr7ANC9Rqe0+fxuoXBdlbH1qqc7jCWFyp7eu3
	 ofsHgH//nMjovN7bFBnFKfsOMXTpSKm1cuUFZs1Uo1jEDlLtNs+TD1g8XQpCbvaDr1
	 G/+FE+ZpaNzwfclidxSt5LwQA/KtqeolzfItQS+E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0774/1167] hwmon: (nct6775) Handle dual use registers
Date: Fri,  4 Dec 2026 19:03:21 +0900
Message-ID: <20261204100722.273013423@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Anton Lundin <glance@ac2.se>

[ Upstream commit ca1abdd1a9b9ce51713a18c8905bf10579533c3b ]

The REG_TARGET register has different meaning, depending on if pwm is in
thermal_cruise or speed_cruise.

This means we can't assume it's always word sized, so we need to handle
it differently depending on which mode we're in.

The code already does this, but the register was configured as word
sized for the speed_cruise mode, which would do the wrong thing in
thermal_cruise mode.

Fixes: 6c009501ff20 ("hwmon: (nct6775) Add support for NCT6102D/6106D")
Fixes: 29c7cb485b32 ("hwmon: (nct6775) Integrate new model nct6116")
Fixes: 437b3c2a4bdc ("hwmon: (nct6775) Add support for NCT6126D")
Cc: stable@vger.kernel.org
Signed-off-by: Anton Lundin <glance@ac2.se>
Link: https://patch.msgid.link/20261109082511.851377-2-glance@ac2.se
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index 6d28cf101f5f1..3afc76762856c 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -1152,14 +1152,12 @@ bool nct6775_reg_is_word_sized(struct nct6775_data *data, u16 reg)
 	case nct6106:
 		return reg == 0x20 || reg == 0x22 || reg == 0x24 ||
 		  (reg >= 0x59 && reg < 0x69 && (reg & 1)) ||
-		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4 ||
-		  reg == 0x111 || reg == 0x121 || reg == 0x131;
+		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4;
 	case nct6116:
 		return reg == 0x20 || reg == 0x22 || reg == 0x24 ||
 		  reg == 0x26 || reg == 0x28 || reg == 0x59 || reg == 0x5b ||
 		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4 || reg == 0xe6 ||
-		  reg == 0xe8 || reg == 0x111 || reg == 0x121 || reg == 0x131 ||
-		  reg == 0x191 || reg == 0x1a1;
+		  reg == 0xe8;
 	case nct6775:
 		return (((reg & 0xff00) == 0x100 ||
 		    (reg & 0xff00) == 0x200) &&
-- 
2.53.0



